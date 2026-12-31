#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Enumerate all roots of F(m)=C(3m,m)/3 == 1 (mod q^3) in 1..q^5.

Used in the L-oeis-a005809 investigation (2026-12-31).
Requires: Python 3.11+, sympy (for factorint in the printout only).

Observation: F(m) mod q^3 is NOT periodic in m: F(1)=1 while
F(1+q^e) == 3 (mod q^3) for every e>=3 (checked numerically for q=5,7,11).
The roots listed here are only the complete list in the finite range
1<=m<=q^5; every nontrivial root in this range contains a prime factor > q,
but this does NOT imply Proposition P.  Proposition P is false: q=19 has
19-smooth roots m=2681754075 and 1473154452000000.
"""
from sympy import factorint


def roots_mod_q3(q: int):
    P = q ** 5
    mod = q ** 3
    N = 3 * P + 5
    vf = [0] * (N + 1)
    uf = [1] * (N + 1)
    v = 0
    u = 1
    for k in range(1, N + 1):
        x = k
        while x % q == 0:
            x //= q
            v += 1
        u = (u * (x % mod)) % mod
        vf[k] = v
        uf[k] = u

    def Fm(m: int) -> int:
        # F(m) = C(3m-1, m-1)
        n = 3 * m - 1
        k = m - 1
        vv = vf[n] - vf[k] - vf[n - k]
        if vv >= 3:
            return 0
        return (pow(q, vv, mod) * uf[n] % mod * pow(uf[k], -1, mod)
                % mod * pow(uf[n - k], -1, mod)) % mod

    vals = [None] * (P + 1)
    for m in range(1, P + 1):
        vals[m] = Fm(m)
    roots = [m for m in range(1, P + 1) if vals[m] == 1]
    period_q4 = all(vals[m] == vals[m + q ** 4]
                    for m in range(1, q ** 4 + 1) if m + q ** 4 <= P)
    return roots, period_q4


def main():
    for q in (5, 7, 11):
        roots, period_q4 = roots_mod_q3(q)
        print(f"=== q={q}: period q^4 holds? {period_q4}; roots in 1..q^5: {roots}")
        for m in roots:
            if m == 1 or m == q ** 5:
                continue
            fac = factorint(m)
            smooth = max(fac) <= q
            if m % q == 0:
                tag = "  (divisible by q; trivial lift of a smaller root)"
            elif smooth:
                tag = "  <-- q-SMOOTH, q does not divide m (would refute Proposition P)"
            else:
                tag = ""
            print(f"  m={m:<7} = {dict(fac)}  P+(m)={max(fac)}" + tag)


if __name__ == "__main__":
    main()
