#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""Reproduce the counterexamples to Proposition P (q=19) and P' (q=31).

Proposition P: q>=5 prime, q nmid m, m>1, m q-smooth, q^3 | C(3m,m)-3.
It is FALSE.  The 3-free variant P' (additionally 3 nmid m) is also FALSE.

Run:  python p_counterexamples.py
Dependencies: modbin.py (same directory).
"""
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
for _p in (HERE, os.path.join(HERE, "sub", "comp-search")):
    if _p not in sys.path:
        sys.path.insert(0, _p)
from modbin import binom_mod_prime_power


def base_digits(m, q):
    d = []
    while m:
        d.append(m % q)
        m //= q
    return d


def kummer_no_carry(m, q):
    """True iff v_q(C(3m,m)) == 0 (adding m + 2m has no carry in base q)."""
    c = 0
    for d in base_digits(m, q):
        t = 2 * d + c
        e = t % q
        c = t // q
        if d + e >= q:
            return False
    return True


def factor(m, primes):
    out = []
    x = m
    for p in primes:
        e = 0
        while x % p == 0:
            x //= p
            e += 1
        if e:
            out.append(f"{p}^{e}")
    assert x == 1, ("leftover", x)
    return " * ".join(out)


def check(q, m, primes, label):
    print(f"=== {label}: q={q}, m={m}")
    print("  factorization:", factor(m, primes))
    print("  q | m:", m % q == 0, "| q-smooth:", all(p < q for p in primes if m % p == 0))
    print(f"  base-{q} digits (least first):", base_digits(m, q))
    print("  Kummer no-carry (v_q(C)=0):", kummer_no_carry(m, q))
    c3 = binom_mod_prime_power(3 * m, m, q, 3)
    c4 = binom_mod_prime_power(3 * m, m, q, 4)
    q3 = q ** 3
    print(f"  C(3m,m) mod q^3 = {c3}  (target 3)")
    print(f"  C(3m,m) mod q^4 = {c4} = 3 + {(c4 - 3) // q3 if c4 >= 3 else '?'} * q^3")
    print("  v_q(C(3m,m)-3) = 3:", c3 == 3 and c4 != 3)


def main():
    check(19, 2681754075, [3, 5, 7, 11, 13], "P counterexample 1")
    check(19, 1473154452000000, [2, 3, 5, 7, 11], "P counterexample 2")
    check(31, 819760912156590080, [2, 5, 17, 19, 23], "P' counterexample (3-free)")
    # n = 31m fails at prime 2
    m = 819760912156590080
    n = 31 * m
    c2 = binom_mod_prime_power(3 * n, n, 2, 10)
    print("=== upgrade check for n=31m =", n)
    print("  C(3n,n) mod 2^10 =", c2, "=> C-3 odd, v_2(C-3)=0 < 3*v_2(n)=57")
    # n = 19 m1 fails at prime 3
    m1 = 2681754075
    n1 = 19 * m1
    c3 = binom_mod_prime_power(3 * n1, n1, 3, 6)
    v = 0
    x = c3 - 3
    while x % 3 == 0 and x != 0:
        x //= 3
        v += 1
    print("=== upgrade check for n=19*m1 =", n1)
    print("  C(3n,n) mod 3^6 =", c3, "=> v_3(C-3) =", v, "< 3*v_3(n)=21")


if __name__ == "__main__":
    main()
