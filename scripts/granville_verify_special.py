import math
from sympy import bernoulli
from granville import comb_mod_granville
from scan_g import Scanner, vp

def U(n,p,M):
    r=1
    for i in range(1,n+1):
        if i%p: r=r*i%M
    return r

# 1. Granville theorem sanity
for p in [2,3,5,7]:
    for q in [1,2,3]:
        for n in range(0,35):
            for k in range(0,n+1):
                assert comb_mod_granville(n,k,p,q)==math.comb(n,k)%(p**q)
print("[1] Granville theorem verified for p in {2,3,5,7}, q<=3, n<35")

# 2. exact product identity C(3p^e m,p^e m)=C(3m,m)*prod R(p^r m)  (R rational, product integer)
#    and congruence C(3p^e m,p^e m) == C(3 p m,p m) mod p^6 for e>=2
for p in [3,5,7]:
    for e in [2,3]:
        for m in range(1,8):
            if m%p==0: continue
            for K in [3*p**e, 2*p]:
                pass
            N=p**e*m
            lhs=math.comb(3*N,N)
            # ratio check via U's modulo p^K is rational; test exact identity at rational level
            A=math.comb(3*m,m)
            from fractions import Fraction
            R=Fraction(1)
            for r in range(1,e+1):
                Nr=p**r*m
                R*=Fraction(U(3*Nr,p,p**20), U(Nr,p,p**20)*U(2*Nr,p,p**20))
            # instead verify ratio exactly using Fraction of U (small)
            UU=lambda x: math.prod(i for i in range(1,x+1) if i%p)
            R=Fraction(1)
            for r in range(1,e+1):
                Nr=p**r*m
                R*=Fraction(UU(3*Nr), UU(Nr)*UU(2*Nr))
            assert A*R==lhs, (p,e,m)
            # congruence mod p^6 for e>=2: compare with e=1 value C(3pm,pm)
            assert (math.comb(3*N,N)-math.comb(3*p*m,p*m))%(p**6)==0,(p,e,m)
print("[2] identity C(3p^e m,p^e m)=C(3m,m)*prod R(p^r m) and congruence C(3p^e m) == C(3pm) mod p^6 verified for p=3,5,7, e=2,3, m<8")

# 3. R(pm) mod p^4 = 1 - 2 B_{p-3} p^3 m^3
for p in [5,7,11,13]:
    B=bernoulli(p-3); Bm=int(B.p*pow(B.q,-1,p)%p)
    for m in [1,2,3,5]:
        if m%p==0: continue
        M=p**4
        R=U(3*p*m,p,M)*pow(U(p*m,p,M)*U(2*p*m,p,M),-1,M)%M
        assert R==(1-2*Bm*p**3*m**3)%M,(p,m)
print("[3] R(pm) == 1 - 2*B_{p-3}*p^3*m^3 (mod p^4) verified p=5,7,11,13")

# 4. p=3 theorem: v3(C(9m,3m)-3)=1 for 3∤m, m>1; v3=4 for m=1
for m in range(1,150):
    if m%3==0: continue
    n=3*m
    v=vp(math.comb(3*n,n)-3,3)
    if m==1: assert v==4,(m,v)
    else: assert v==1,(m,v)
print("[4] p=3: v3(C(9m,3m)-3)=1 for 3∤m, 1<m<150 (m=1 gives 4)")

# 5. p=3, e>=2 congruence and valuation
for e in [2,3]:
    for m in range(1,12):
        if m%3==0: continue
        N=3**e*m
        assert (math.comb(3*N,N)-math.comb(9*m,3*m))%(3**6)==0,(e,m)
        v=vp(math.comb(3*N,N)-3,3)
        if m==1: assert v==4,(e,m,v)
        else: assert v==1,(e,m,v)
print("[5] p=3, e=2,3: C(3*3^e m,3^e m)==C(9m,3m) mod 3^6; v3(C-3)=4 (m=1) or 1 (m>1)")

# 6. Wolstenholme prime 16843, m=1
p=16843
sc=Scanner(p,8); sc.step()
C=sc.A()*sc.R()%sc.M
d=(C-3)%sc.M
print("[6] p=16843: v_p(C(3p,p)-3) =", vp(d,p) if d else ">=8")
