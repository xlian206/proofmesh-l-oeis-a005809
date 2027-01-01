"""modbin.py -- pure-Python binomial coefficients modulo prime powers / arbitrary moduli.

Core algorithms
---------------
* binom_mod_prime_power(n, k, p, q): C(n,k) mod p^q.
  - Table method (Granville / p-adic factorial unit part), O(p^q + log_p n) per query,
    used when p^q <= TABLE_LIMIT.
  - Direct product method, O(k) modular multiplications with p-factors stripped,
    used otherwise (safe for any modulus size; Python big ints).
* binom_mod(n, k, m): factor m, CRT over prime powers.
* factorize(n): trial-division / wheel factorization (adequate for n <= 10^7).
* is_prime(n): deterministic Miller-Rabin for n < 2^64.
* CRT helper.

All arithmetic is exact integer arithmetic; no third-party dependency.
"""

from math import gcd

# q=137 needs 137^3 = 2,571,353; raise so the table method covers it.
TABLE_LIMIT = 4_000_000

# ---------------------------------------------------------------------------
# basic number theory helpers
# ---------------------------------------------------------------------------

def v_p_factorial(n, p):
    """v_p(n!) = sum_{i>=1} floor(n/p^i)."""
    s = 0
    while n:
        n //= p
        s += n
    return s


def v_p_int(n, p):
    """v_p(n) for n != 0; returns +inf (uses None) for n == 0."""
    if n == 0:
        return None
    v = 0
    while n % p == 0:
        n //= p
        v += 1
    return v


def _sieve_primes(limit):
    if limit < 2:
        return []
    sieve = bytearray(b"\x01") * (limit + 1)
    sieve[0:2] = b"\x00\x00"
    for i in range(2, int(limit ** 0.5) + 1):
        if sieve[i]:
            sieve[i * i:limit + 1:i] = b"\x00" * (((limit - i * i) // i) + 1)
    return [i for i in range(2, limit + 1) if sieve[i]]


_SMALL_PRIMES = _sieve_primes(1000)


def factorize(n):
    """Return dict {prime: exponent} for positive integer n."""
    if n <= 0:
        raise ValueError("factorize expects a positive integer")
    f = {}
    for p in _SMALL_PRIMES:
        if p * p > n:
            break
        if n % p == 0:
            e = 0
            while n % p == 0:
                n //= p
                e += 1
            f[p] = e
    if n > 1:
        # remaining part has no prime factor <= 997; it may be composite of
        # two large primes (for our range n <= 10^12 this only matters if n
        # is huge).  Use Pollard rho to be safe.
        for p, e in _factor_large(n).items():
            f[p] = f.get(p, 0) + e
    return f


def _is_probable_prime(n):
    if n < 2:
        return False
    for p in (2, 3, 5, 7, 11, 13, 17, 19, 23, 29, 31, 37):
        if n % p == 0:
            return n == p
    d = n - 1
    s = 0
    while d % 2 == 0:
        d //= 2
        s += 1
    # deterministic for n < 2^64
    for a in (2, 325, 9375, 28178, 450775, 9780504, 1795265022):
        if a % n == 0:
            continue
        x = pow(a, d, n)
        if x == 1 or x == n - 1:
            continue
        for _ in range(s - 1):
            x = x * x % n
            if x == n - 1:
                break
        else:
            return False
    return True


def is_prime(n):
    """Deterministic Miller-Rabin for n < 2^64 (and strong probable prime beyond)."""
    if n < 2:
        return False
    for p in _SMALL_PRIMES:
        if p * p > n:
            return True
        if n % p == 0:
            return False
    return _is_probable_prime(n)


def _pollard_rho(n):
    if n % 2 == 0:
        return 2
    if n % 3 == 0:
        return 3
    c = 1
    while True:
        x = 2
        y = 2
        d = 1
        while d == 1:
            x = (x * x + c) % n
            y = (y * y + c) % n
            y = (y * y + c) % n
            d = gcd(abs(x - y), n)
        if d != n:
            return d
        c += 1


def _factor_large(n):
    """Recursive Pollard-rho factorization of n (no small prime factors)."""
    out = {}
    stack = [n]
    while stack:
        m = stack.pop()
        if m == 1:
            continue
        if _is_probable_prime(m):
            out[m] = out.get(m, 0) + 1
            continue
        d = _pollard_rho(m)
        stack.append(d)
        stack.append(m // d)
    return out


def crt(residues, moduli):
    """Chinese remainder theorem: return x mod prod(moduli), moduli pairwise coprime."""
    x = 0
    M = 1
    for r, m in zip(residues, moduli):
        # solve x + M*t = r (mod m)
        t = ((r - x) % m) * pow(M % m, -1, m) % m
        x += M * t
        M *= m
        x %= M
    return x


# ---------------------------------------------------------------------------
# binomial mod p^q
# ---------------------------------------------------------------------------

_TABLE_CACHE = {}


def _unit_fact_table(p, q):
    """Return (f, pk) with f[i] = prod_{1<=j<=i, p not| j} j (mod pk), i=0..pk."""
    key = (p, q)
    tab = _TABLE_CACHE.get(key)
    if tab is not None:
        return tab
    pk = p ** q
    from array import array
    f = array("Q", [0]) * (pk + 1)
    acc = 1
    f[0] = 1
    for i in range(1, pk + 1):
        if i % p:
            acc = (acc * i) % pk
        f[i] = acc
    _TABLE_CACHE[key] = (f, pk)
    return f, pk


def _binom_mod_pp_table(n, k, p, q):
    if k < 0 or k > n:
        return 0
    pk = p ** q
    f, _ = _unit_fact_table(p, q)
    fpk = f[pk]

    def g(x):
        # x! with all factors p removed, modulo pk
        res = 1
        while x > 0:
            res = res * pow(fpk, x // pk, pk) % pk
            res = res * f[x % pk] % pk
            x //= p
        return res

    e = v_p_factorial(n, p) - v_p_factorial(k, p) - v_p_factorial(n - k, p)
    if e >= q:
        return 0
    gn = g(n)
    gk = g(k)
    gnk = g(n - k)
    res = gn * pow(gk, -1, pk) % pk
    res = res * pow(gnk, -1, pk) % pk
    res = res * pow(p, e, pk) % pk
    return res


def _binom_mod_pp_direct(n, k, p, q):
    """Direct product C(n,k) = prod_{i=1}^k (n-k+i)/i mod p^q, O(k) big-int ops."""
    if k < 0 or k > n:
        return 0
    k = min(k, n - k)
    if k == 0:
        return 1 % (p ** q)
    pk = p ** q
    num = 1
    den = 1
    e = 0
    base = n - k
    for i in range(1, k + 1):
        a = base + i
        b = i
        while a % p == 0:
            a //= p
            e += 1
        while b % p == 0:
            b //= p
            e -= 1
        num = (num * (a % pk)) % pk
        den = (den * (b % pk)) % pk
    if e >= q:
        return 0
    return num * pow(den, -1, pk) % pk * pow(p, e, pk) % pk


def binom_mod_prime_power(n, k, p, q, force_method=None):
    """C(n,k) mod p^q.  force_method in {None, 'table', 'direct'}."""
    if k < 0 or k > n:
        return 0
    pk = p ** q
    if force_method == "table" or (force_method is None and pk <= TABLE_LIMIT):
        return _binom_mod_pp_table(n, k, p, q)
    return _binom_mod_pp_direct(n, k, p, q)


def binom_mod(n, k, m):
    """C(n,k) mod m for arbitrary positive modulus m (pure Python)."""
    if m == 1:
        return 0
    if k < 0 or k > n:
        return 0
    fac = factorize(m)
    residues = []
    moduli = []
    for p, e in fac.items():
        q = e
        residues.append(binom_mod_prime_power(n, k, p, q))
        moduli.append(p ** q)
    return crt(residues, moduli) if len(moduli) > 1 else residues[0] % m


# ---------------------------------------------------------------------------
# A(n) = C(3n, n)
# ---------------------------------------------------------------------------

def A_mod_prime_power(n, p, e, force_method=None):
    """C(3n, n) mod p^(3e)."""
    return binom_mod_prime_power(3 * n, n, p, 3 * e, force_method=force_method)


def A_mod(n, m=None):
    """C(3n,n) mod m (m defaults to n^3)."""
    if m is None:
        m = n ** 3
    return binom_mod(3 * n, n, m)


def A_exact(n):
    from math import comb
    return comb(3 * n, n)


def check_exact(n):
    """Exact test n^3 | C(3n,n) - 3 (use for small n only)."""
    return (A_exact(n) - 3) % (n ** 3) == 0


# ---------------------------------------------------------------------------
# fast search helpers (used by search scripts)
# ---------------------------------------------------------------------------

def spf_sieve(N):
    """Smallest-prime-factor array for 0..N."""
    from array import array
    spf = array("I", [0]) * (N + 1)
    for i in range(2, N + 1):
        if spf[i] == 0:
            spf[i] = i
            if i * i <= N:
                for j in range(i * i, N + 1, i):
                    if spf[j] == 0:
                        spf[j] = i
    return spf


def factor_with_spf(n, spf):
    fac = []
    while n > 1:
        p = spf[n]
        e = 0
        while n % p == 0:
            n //= p
            e += 1
        fac.append((p, e))
    return fac


def carries_in_double(m, p):
    """Number of carries when adding m + 2m in base p (== v_p(C(3m,m)))."""
    # Kummer: v_p(C(3m,m)) = (s_p(m)+s_p(2m)-s_p(3m))/(p-1)
    def s(x):
        t = 0
        while x:
            t += x % p
            x //= p
        return t
    return (s(m) + s(2 * m) - s(3 * m)) // (p - 1)


def no_carry_double(m, p):
    """True iff m + 2m has no carries in base p, i.e. p does not divide C(3m,m)."""
    # Perform base-p addition m + 2m; O(log_p m)
    carry = 0
    a = m
    b = 2 * m
    while a or b:
        d = a % p + b % p + carry
        if d >= p:
            return False
        carry = 0
        a //= p
        b //= p
    return carry == 0


def lucas_binom_mod_p(n, k, p):
    """C(n,k) mod p via Lucas (p prime)."""
    res = 1
    while n or k:
        ni = n % p
        ki = k % p
        if ki > ni:
            return 0
        # small binomial
        res = res * _small_binom_mod(ni, ki, p) % p
        n //= p
        k //= p
    return res


def _small_binom_mod(n, k, p):
    k = min(k, n - k)
    num = 1
    den = 1
    for i in range(1, k + 1):
        num = num * (n - k + i) % p
        den = den * i % p
    return num * pow(den, -1, p) % p


if __name__ == "__main__":
    # tiny self-test
    from math import comb
    for n in range(0, 60):
        for k in range(0, n + 1):
            for p, q in [(2, 1), (2, 2), (3, 1), (3, 2), (5, 1), (5, 2), (7, 1)]:
                assert binom_mod_prime_power(n, k, p, q, force_method="table") == comb(n, k) % p ** q
                assert binom_mod_prime_power(n, k, p, q, force_method="direct") == comb(n, k) % p ** q
    print("self-test OK")
