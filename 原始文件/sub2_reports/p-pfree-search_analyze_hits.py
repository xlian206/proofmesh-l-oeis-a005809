"""analyze_hits.py -- for every hit m (q^3 | C(3m,m)-3), compute:
  * factorization of m (all primes < q), odd?, 3-free?
  * independent re-verification of C(3m,m) mod q^3 with modbin (table p-adic method)
  * 2-adic status and 3-adic status of n = q*m:
      a2 = v2(n), v2(C(3n,n)-3) (mod 2^20), pass2 = v2 >= 3*a2
      a3 = v3(n), v3(C(3n,n)-3) (mod 3^10), pass3 = v3 >= 3*a3
  * full local check at every prime power r^a || n:
      necessary (and for a=1 exact) condition C(3M,M) == 3 mod r^3, M=n/r^a
      (from Jacobsthal/Meštrović lifting C(3r^aM,r^aM) == C(3M,M) mod r^3).
"""
import sys, os, json, glob, math
HERE = os.path.dirname(os.path.abspath(__file__))
MODBIN_DIR = os.path.normpath(os.path.join(HERE, "..", "..", "sub", "comp-search"))
sys.path.insert(0, MODBIN_DIR)
import modbin


def primes_upto(n):
    out = []
    for p in range(2, n + 1):
        if all(p % d for d in range(2, int(p ** 0.5) + 1)):
            out.append(p)
    return out


def factor_qsmooth(m, q):
    """Factor m (assumed q-smooth) and verify; return dict p->e."""
    fac = {}
    rem = m
    for p in primes_upto(q - 1):
        e = 0
        while rem % p == 0:
            rem //= p
            e += 1
        if e:
            fac[p] = e
    assert rem == 1, "not q-smooth: leftover %d" % rem
    return fac


def vp_of_C_minus_3(n, p, K):
    """Return (v, c) where c = C(3n,n) mod p^K, v = v_p(C-3) if < K else K."""
    pk = p ** K
    c = modbin.binom_mod_prime_power(3 * n, n, p, K)
    diff = (c - 3) % pk
    if diff == 0:
        return K, c
    v = 0
    while diff % p == 0:
        diff //= p
        v += 1
    return v, c


def analyze_hit(q, m):
    fac = factor_qsmooth(m, q)
    n = q * m
    a2 = fac.get(2, 0)
    a3 = fac.get(3, 0)
    is_odd = (a2 == 0)
    three_free = (a3 == 0)
    # re-verify q^3 | C(3m,m)-3 via independent modbin table method
    r3 = modbin.binom_mod_prime_power(3 * m, m, q, 3)
    # 2-adic status of n
    K2 = 20
    if is_odd:
        v2, c2 = vp_of_C_minus_3(n, 2, K2)
        pass2 = True
        v2_note = "a2=0 (vacuous); v2(C-3)=%s" % (v2 if v2 < K2 else ">=%d" % K2)
    else:
        v2, c2 = vp_of_C_minus_3(n, 2, K2)
        pass2 = (v2 >= 3 * a2)
        v2_note = "a2=%d; v2(C-3)=%s; need >=%d -> %s" % (
            a2, v2 if v2 < K2 else ">=%d" % K2, 3 * a2, "PASS" if pass2 else "FAIL")
    # 3-adic status of n
    K3 = 10
    if three_free:
        v3, c3 = vp_of_C_minus_3(n, 3, K3)
        pass3 = True
        v3_note = "a3=0 (vacuous); v3(C-3)=%s" % (v3 if v3 < K3 else ">=%d" % K3)
    else:
        v3, c3 = vp_of_C_minus_3(n, 3, K3)
        pass3 = (v3 >= 3 * a3)
        v3_note = "a3=%d; v3(C-3)=%s; need >=%d -> %s" % (
            a3, v3 if v3 < K3 else ">=%d" % K3, 3 * a3, "PASS" if pass3 else "FAIL")
    # full local check at every prime power r^a || n
    nfac = dict(fac)
    nfac[q] = nfac.get(q, 0) + 1
    local = []
    fails = []
    for r in sorted(nfac):
        a = nfac[r]
        M = n // (r ** a)
        if r == 2:
            # r=2 lifting is NOT C(3M,M) mod 8 == 3: for n=2^a M (M odd),
            # C(3n,n) == 5*C(3M,M) (mod 8), so the correct condition is
            # v_2(C(3n,n)-3) >= 3a.  Use the exact valuation computed above.
            ok = bool(pass2)
            rec = dict(prime=r, exp=a, v_r_C_minus_3=(v2 if v2 < K2 else ">=%d" % K2),
                       pass_necessary=ok, pass_exact=ok,
                       note="r=2 exact valuation; lift is C(3n,n)==5*C(3N,N) mod 8")
            if not ok:
                fails.append(r)
            local.append(rec)
            continue
        if r == 3:
            # Jacobsthal C(3M,M)==3 mod r^3 is not valid for r=3; use exact v_3.
            ok = bool(pass3)
            rec = dict(prime=r, exp=a, v_r_C_minus_3=(v3 if v3 < K3 else ">=%d" % K3),
                       pass_necessary=ok, pass_exact=ok,
                       note="r=3 exact valuation (no Jacobsthal mod 27 reduction)")
            if not ok:
                fails.append(r)
            local.append(rec)
            continue
        mod = r ** 3
        c = modbin.binom_mod_prime_power(3 * M, M, r, 3)
        ok = (c == 3)
        rec = dict(prime=r, exp=a, C3M_M_mod_r3=c, pass_necessary=bool(ok))
        if not ok:
            fails.append(r)
        elif a >= 2:
            if r ** (3 * a) <= 2300000:
                # exact check of C(3n,n) mod r^{3a}
                ce = modbin.binom_mod_prime_power(3 * n, n, r, 3 * a)
                rec["C3n_n_mod_r3a"] = ce
                rec["pass_exact"] = bool(ce == 3)
                if ce != 3:
                    fails.append(r)
            else:
                rec["pass_exact"] = None
                rec["note"] = "r^(3a)=%d exceeds table limit; necessary condition passes" % (r ** (3 * a))
        else:
            rec["pass_exact"] = True
        local.append(rec)
    verdict = "COUNTEREXAMPLE(LOCAL-ALL-PASS?)" if not fails else "fails at r=%s" % fails[0]
    return dict(q=q, m=str(m), n=str(n), factorization=fac,
                is_odd=is_odd, three_free=three_free,
                odd_and_three_free=bool(is_odd and three_free),
                verify_C_mod_q3_modbin=r3,
                verify_ok=bool(r3 == 3),
                two_adic=v2_note, pass2=bool(pass2),
                three_adic=v3_note, pass3=bool(pass3),
                local_checks=local, failing_primes=fails, verdict=verdict)


def main():
    files = []
    for pat in sys.argv[1:]:
        files.extend(sorted(glob.glob(pat)))
    allres = []
    for f in files:
        d = json.load(open(f))
        if "hits" not in d:
            continue
        q = d.get("q")
        if q is None:
            continue
        for m in d["hits"]:
            m = int(m)
            res = analyze_hit(q, m)
            res["source"] = os.path.basename(f)
            allres.append(res)
            print(json.dumps(res, ensure_ascii=False), flush=True)
    out = os.path.join(HERE, "results", "hit_analysis.json")
    with open(out, "w") as fh:
        json.dump(allres, fh, ensure_ascii=False, indent=1)
    print("wrote", out, "n=", len(allres))


if __name__ == "__main__":
    main()
