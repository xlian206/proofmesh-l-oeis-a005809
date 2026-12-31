"""fast_search.py -- numba-accelerated exact search for q-smooth m with
q^3 | C(3m,m) - 3, for primes q >= 29.

Exact ingredients (all exact integer arithmetic, no heuristics):
  * Kummer: v_q(C(3m,m)) = 0 iff adding m + 2m in base q has no carry; the
    carry state c in {0,1} of the doubling 2m follows a 2-state automaton
    (kummer_digits.py / P_BRIEF.md).  q | C(3m,m) => q^3 does not divide
    C(3m,m)-3, and q-smooth m automatically has q \nmid m.
  * Residue filter: precompute allowed low-s-digit residues A mod M=q^s and
    kmap[r] = {k : r*2^k mod M in A}; only k in kmap[u mod M] can yield a
    no-carry m = u*2^k (u = odd part).
  * Granville 3-window formula: since there are no carries, e_0 = 0 and
    C(3m,m) = prod_j (N_j!)_q / ((K_j!)_q (R_j!)_q)  (mod q^3),
    where K_j is the 3-digit window of m at j, R_j = (2*K_j + c_j) mod q^3
    is the window of 2m, N_j = K_j + R_j is the window of 3m, and
    (x!)_q = prod_{1<=i<=x, q\nmid i} i.  Checked against modbin.py and
    granville.py on all previously known hits.

Modes (which primes enter the smooth part m):
  full : m is q-smooth                  (primes 2,3,5,...,<q)
  tf   : 3-free q-smooth                (primes 2,5,7,...,<q)   [3 \nmid m]
  otf  : odd 3-free q-smooth            (primes 5,7,...,<q)
All numbers <= q^L with q^L < 2^64 (uint64 arithmetic); for larger ranges see
big_search.py (128-bit variant).
"""
import sys, os, json, time, argparse, math
import numpy as np
from numba import njit
from concurrent.futures import ThreadPoolExecutor

HERE = os.path.dirname(os.path.abspath(__file__))


def primes_below(q):
    out = []
    for p in range(2, q):
        if all(p % d for d in range(2, int(p ** 0.5) + 1)):
            out.append(p)
    return out


def digit_intervals(q):
    return {
        0: [(0, (q - 1) // 3, 0), ((q + 1) // 2, (2 * q - 1) // 3, 1)],
        1: [(0, (q - 2) // 3, 0), (q // 2, (2 * q - 2) // 3, 1)],
    }


def build_allowed(q, s):
    """All length-s base-q digit prefixes with d0>=1 accepted from state 0."""
    tr = digit_intervals(q)
    M = q ** s
    cur = [(0, 0)]
    pk = 1
    for pos in range(s):
        nxt = []
        for r, c in cur:
            for lo, hi, ns in tr[c]:
                if pos == 0:
                    lo = max(lo, 1)
                base = r + lo * pk
                for d in range(lo, hi + 1):
                    nxt.append((base + (d - lo) * pk, ns))
        cur = nxt
        pk *= q
    A = np.array(sorted(r for r, c in cur), dtype=np.int64)
    state_after = np.full(M, 2, dtype=np.int8)
    for r, c in cur:
        state_after[r] = c
    return A, state_after, M


def build_kmap(A, M, Kmax):
    """Compact table: for each residue r mod M, list of k in [0,Kmax] with
    r*2^k mod M in A (A = allowed residues)."""
    A = np.asarray(A, dtype=np.int64)
    K = Kmax + 1
    if Kmax == 0:
        mask = np.zeros(M, dtype=np.int64)
        mask[A] = 1
        off = np.zeros(M + 1, dtype=np.int64)
        off[1:] = np.cumsum(mask)
        ks = np.zeros(len(A), dtype=np.int16)
        return off, ks
    inv2 = pow(2, -1, M)
    fac = 1
    parts = []
    for k in range(K):
        idx = (A * fac) % M
        parts.append(idx * K + k)
        fac = (fac * inv2) % M
    allc = np.concatenate(parts)
    allc.sort()
    idx = allc // K
    ks = (allc % K).astype(np.int16)
    counts = np.bincount(idx, minlength=M)
    off = np.zeros(M + 1, dtype=np.int64)
    off[1:] = np.cumsum(counts)
    return off, ks


@njit(cache=True)
def modinv_nb(a, m):
    b = m
    x0 = 1
    x1 = 0
    while b != 0:
        qq = a // b
        a, b = b, a - qq * b
        x0, x1 = x1, x0 - qq * x1
    return x0 % m


@njit(cache=True)
def build_f_invf(q, pk):
    """f[x] = prod_{1<=i<=x, q\nmid i} i mod pk;  invf[x] = f[x]^{-1} mod pk."""
    f = np.empty(pk, dtype=np.int64)
    acc = 1
    f[0] = 1
    for i in range(1, pk):
        if i % q != 0:
            acc = (acc * i) % pk
        f[i] = acc
    pref = np.empty(pk, dtype=np.int64)
    a = 1
    for i in range(pk):
        pref[i] = a
        a = (a * f[i]) % pk
    inv_all = modinv_nb(a, pk)
    invf = np.empty(pk, dtype=np.int64)
    for i in range(pk - 1, -1, -1):
        invf[i] = (inv_all * pref[i]) % pk
        inv_all = (inv_all * f[i]) % pk
    return f, invf


@njit(nogil=True, cache=True)
def search_dfs(ps, idx, u, r, q, M, off, ks, pow2mod, state_after, nexts,
               X, xdiv, f, invf, pk, bufd, bufc, counts, hits, nhits):
    nps = len(ps)
    if idx == nps:
        # NB: u % 3 (int literal) casts u to int64 in numba and misclassifies
        # u > 2^63; keep the modulus in uint64.
        u3free = (u % np.uint64(3) != 0)
        start = off[r]
        end = off[r + 1]
        uq = np.uint64(q)
        uM = np.uint64(M)
        q64 = np.int64(q)
        q2 = q64 * q64
        for j in range(start, end):
            k = np.int64(ks[j])
            if u > xdiv[k]:
                continue
            m = u << np.uint64(k)
            if m == 1:
                counts[4] += 1
                continue
            r2 = (r * pow2mod[k]) % M
            c = state_after[r2]
            t = m // uM
            while t != 0:
                t, dd = divmod(t, uq)
                c = nexts[c * q64 + np.int64(dd)]
                if c < 0:
                    break
            if c < 0:
                continue
            # candidate: m is q-smooth, q \nmid m, v_q(C(3m,m)) = 0
            counts[0] += 1
            if k == 0:
                counts[1] += 1
            if u3free:
                counts[2] += 1
                if k == 0:
                    counts[3] += 1
            # extract base-q digits of m
            t = m
            nd = 0
            while t != 0:
                t, dd = divmod(t, uq)
                bufd[nd] = np.int64(dd)
                nd += 1
            # carries of doubling + automaton verification
            cc = 0
            ok = True
            for i in range(nd):
                di = bufd[i]
                s2 = 2 * di + cc
                e = s2 % q64
                if di + e >= q64:
                    ok = False
                    break
                bufc[i] = cc
                cc = 1 if s2 >= q64 else 0
            if not ok:
                continue
            # Granville 3-window product
            prod = 1
            for jj in range(nd):
                K = bufd[jj]
                if jj + 1 < nd:
                    K += bufd[jj + 1] * q64
                if jj + 2 < nd:
                    K += bufd[jj + 2] * q2
                R = (2 * K + bufc[jj]) % pk
                N = K + R
                prod = (prod * f[N]) % pk
                prod = (prod * invf[K]) % pk
                prod = (prod * invf[R]) % pk
            if prod == 3:
                h = nhits[0]
                if h < hits.shape[0]:
                    hits[h, 0] = m
                    hits[h, 1] = 1 if k == 0 else 0
                    hits[h, 2] = 1 if u3free else 0
                    nhits[0] = h + 1
        return
    p = ps[idx]
    while True:
        search_dfs(ps, idx + 1, u, r, q, M, off, ks, pow2mod, state_after,
                   nexts, X, xdiv, f, invf, pk, bufd, bufc, counts, hits, nhits)
        if u > X // np.uint64(p):
            break
        u = u * np.uint64(p)
        r = (r * p) % M


def run_search(q, L, mode="full", procs=12, verbose=True, cap=4096):
    """Return dict with counts, hits, timings, stats."""
    t_all = time.time()
    X = q ** L
    assert X < 2 ** 64, "use big_search for q^L >= 2^64"
    ps_all = primes_below(q)
    if mode == "full":
        ps = [p for p in ps_all if p != 2]
    elif mode == "tf":
        ps = [p for p in ps_all if p not in (2, 3)]
    elif mode == "otf":
        ps = [p for p in ps_all if p not in (2, 3)]
    else:
        raise ValueError(mode)
    has2 = mode in ("full", "tf")
    ps = sorted(ps, reverse=True)  # large primes first, 3/5 last
    if mode == "otf":
        Kmax = 0
    else:
        Kmax = X.bit_length() - 1
    s = 1
    while q ** (s + 1) <= 1200000:
        s += 1
    M = q ** s
    t0 = time.time()
    A, state_after, M = build_allowed(q, s)
    off, ks = build_kmap(A, M, Kmax)
    xdiv = np.array([X >> k for k in range(Kmax + 1)], dtype=np.uint64)
    pow2mod = np.array([pow(2, k, M) for k in range(Kmax + 1)], dtype=np.int64)
    pk = q ** 3
    t_tab = time.time() - t0
    t0 = time.time()
    f, invf = build_f_invf(q, pk)
    t_f = time.time() - t0
    # nexts flat: [c*q + d] -> next state or -1
    tr = digit_intervals(q)
    nexts = np.full(2 * q, -1, dtype=np.int8)
    for c in (0, 1):
        for lo, hi, ns in tr[c]:
            for d in range(lo, hi + 1):
                nexts[c * q + d] = ns
    psn = np.array(ps, dtype=np.int64)
    # task split: exponent of ps[0] (largest prime)
    pmax = ps[0]
    emax = 0
    pe = 1
    while pe * pmax <= X:
        pe *= pmax
        emax += 1
    tasks = []
    pe = 1
    for e in range(emax + 1):
        tasks.append((pe, pe % M))
        pe *= pmax
    # warm up JIT on a trivial task (find first valid k=0? simply call with X small)
    bufd = np.empty(128, dtype=np.int64)
    bufc = np.empty(128, dtype=np.int64)
    zero_counts = np.zeros(5, dtype=np.int64)
    zero_hits = np.zeros((2, 3), dtype=np.uint64)
    zero_n = np.zeros(1, dtype=np.int64)
    if len(ps) == 1:
        # single prime: DFS directly at idx=1
        pass
    search_dfs(psn, 1, np.uint64(1), 1, q, M, off, ks, pow2mod,
               state_after, nexts, np.uint64(1), np.array([1], dtype=np.uint64),
               f, invf, pk, bufd, bufc, zero_counts, zero_hits, zero_n)

    def work(task):
        u0, r0 = task
        cnt = np.zeros(5, dtype=np.int64)
        hh = np.zeros((cap, 3), dtype=np.uint64)
        nn = np.zeros(1, dtype=np.int64)
        bd = np.empty(128, dtype=np.int64)
        bc = np.empty(128, dtype=np.int64)
        search_dfs(psn, 1, np.uint64(u0), np.int64(r0), q, M, off, ks, pow2mod,
                   state_after, nexts, np.uint64(X), xdiv, f, invf, pk,
                   bd, bc, cnt, hh, nn)
        return cnt, hh, nn[0]

    t0 = time.time()
    tot_cnt = np.zeros(5, dtype=np.int64)
    all_hits = []
    if procs <= 1:
        results = [work(t) for t in tasks]
    else:
        with ThreadPoolExecutor(max_workers=procs) as ex:
            results = list(ex.map(work, tasks))
    for cnt, hh, nn in results:
        tot_cnt += cnt
        for i in range(nn):
            all_hits.append((int(hh[i, 0]), int(hh[i, 1]), int(hh[i, 2])))
    t_search = time.time() - t0
    all_hits.sort()
    out = dict(q=q, L=L, mode=mode, has2=has2, s=s, M=M, Kmax=Kmax,
               procs=procs, pk=pk,
               X=str(X), tasks=len(tasks),
               candidates=int(tot_cnt[0]), cand_odd=int(tot_cnt[1]),
               cand_3free=int(tot_cnt[2]), cand_odd3free=int(tot_cnt[3]),
               trivial_m1=int(tot_cnt[4]),
               n_hits=len(all_hits),
               hits=[m for m, o, t in all_hits],
               hit_flags=[(m, o, t) for m, o, t in all_hits],
               t_table=round(t_tab, 3), t_f=round(t_f, 3),
               t_search=round(t_search, 3),
               t_total=round(time.time() - t_all, 3))
    if verbose:
        print(json.dumps({k: out[k] for k in
                          ("q", "L", "mode", "candidates", "cand_odd", "cand_3free",
                           "cand_odd3free", "n_hits", "hits", "t_search", "t_total")}),
              flush=True)
    return out


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--q", type=int, required=True)
    ap.add_argument("--L", type=int, required=True)
    ap.add_argument("--mode", default="full", choices=["full", "tf", "otf"])
    ap.add_argument("--procs", type=int, default=12)
    ap.add_argument("--out", default=None)
    args = ap.parse_args()
    out = run_search(args.q, args.L, args.mode, args.procs)
    if args.out:
        os.makedirs(os.path.dirname(args.out) or ".", exist_ok=True)
        with open(args.out, "w") as fh:
            json.dump(out, fh, ensure_ascii=False)
