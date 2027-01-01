"""Independent p-adic binomial coefficients modulo p^e.

Algorithm (standard, no Granville carry formula):
  n! = p^{v_p(n!)} * n!_p,  where n!_p = prod_{i=1..n} i / p^{v_p(i)}.
  n!_p = prod_{j>=0} U(floor(n/p^j)),  U(N) = prod_{1<=i<=N, p\nmid i} i.
  U(N) = U(p^e)^{floor(N/p^e)} * U(N mod p^e)  (product of nonmultiples is
  periodic mod p^e with period p^e).
  C(n,k) = p^v * n!_p / (k!_p * (n-k)!_p)  (mod p^e),  v = v_p(C(n,k)).
  If v >= e the result is 0 mod p^e.

All prefix products U(x) mod p^e for a batch of binomial coefficients are
computed by a single numba scan over 1..p^e, recording values at the required
arguments.  No modular inverses are taken of numbers divisible by p.

Validated against math.comb in test_padic_binom().
"""
import numpy as np
from numba import njit


@njit(cache=True)
def _scan_prefix(pes, p, qs):
    """qs: sorted int64 array of values in [0, pes] (unique).
    Returns array of prod_{1<=i<=q, p\xc5\x82i} i mod pes for each q."""
    res = np.empty(len(qs), dtype=np.int64)
    nq = len(qs)
    idx = 0
    prod = 1 % pes
    while idx < nq and qs[idx] == 0:
        res[idx] = prod
        idx += 1
    for i in range(1, pes + 1):
        if i % p != 0:
            prod = (prod * i) % pes
        while idx < nq and qs[idx] == i:
            res[idx] = prod
            idx += 1
    return res


class PadicEngine:
    """Compute C(n,k) mod p^e for many pairs at once."""

    def __init__(self, p, e):
        self.p = int(p)
        self.e = int(e)
        self.pes = self.p ** self.e
        assert self.pes <= 600_000_000, "table too large for pure scan"

    def binom_many(self, nk_pairs):
        """nk_pairs: list of (n,k) Python ints with n>=k>=0.
        Returns list of (residue, v_exact)."""
        p = self.p
        pes = self.pes
        e = self.e
        # gather queries
        qset = {0, pes}
        meta = []
        for n, k in nk_pairs:
            r = n - k
            ns, ks, rs = [], [], []
            for arr, x in ((ns, n), (ks, k), (rs, r)):
                y = x
                while y > 0:
                    qset.add(y % pes)
                    arr.append(y)
                    y //= p
            meta.append((ns, ks, rs))
        qs = np.array(sorted(qset), dtype=np.int64)
        pref = _scan_prefix(pes, p, qs)
        # map query value -> index via searchsorted
        def u_of(N):
            # N Python int
            idx = int(np.searchsorted(qs, N % pes))
            val = int(pref[idx])
            block_exp = N // pes
            if block_exp:
                block = int(pref[int(np.searchsorted(qs, pes))])
                val = (val * pow(block, block_exp, pes)) % pes
            return val

        def vp_fact(x):
            s = 0
            while x:
                x //= p
                s += x
            return s

        out = []
        for (n, k), (ns, ks, rs) in zip(nk_pairs, meta):
            v = vp_fact(n) - vp_fact(k) - vp_fact(n - k)
            if v >= e:
                out.append((0, v))
                continue
            un = 1
            for y in ns:
                un = (un * u_of(y)) % pes
            uk = 1
            for y in ks:
                uk = (uk * u_of(y)) % pes
            ur = 1
            for y in rs:
                ur = (ur * u_of(y)) % pes
            den = (uk * ur) % pes
            unit = (un * pow(den, -1, pes)) % pes
            out.append(((unit * pow(p, v, pes)) % pes, v))
        return out


def binom_mod(n, k, p, e):
    """Convenience single computation."""
    return PadicEngine(p, e).binom_many([(n, k)])[0][0]


if __name__ == "__main__":
    import math, random
    random.seed(12345)
    print("testing padic_binom against math.comb ...")
    tests = []
    for p in [2, 3, 5, 7, 11, 19, 31, 59, 149]:
        for e in [1, 2, 3, 4]:
            if p ** e > 600_000_000:
                continue
            eng = PadicEngine(p, e)
            pairs = []
            for _ in range(12):
                n = random.randint(0, 4000)
                k = random.randint(0, n)
                pairs.append((n, k))
            # add boundary / structured cases
            pairs += [(0, 0), (1, 0), (1, 1), (p ** 3, p ** 2), (3 * p ** 2, p ** 2)]
            got = eng.binom_many(pairs)
            for (n, k), (r, v) in zip(pairs, got):
                want = math.comb(n, k) % (p ** e)
                assert r == want, (p, e, n, k, r, want, v)
                # exact v check (compare with math.comb only for small n)
                if n <= 4000:
                    c = math.comb(n, k)
                    vv = 0
                    while c % p == 0:
                        c //= p
                        vv += 1
                    assert v == vv, (p, e, n, k, v, vv)
            print(f"  p={p:3d} e={e}: {len(pairs)} pairs OK")
    print("ALL OK")
