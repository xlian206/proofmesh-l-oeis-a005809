import math, time
from collections import Counter

def s2(x): return bin(x).count('1')
def vp_fact(n): # v2(n!)
    s=0
    while n:
        n//=2; s+=n
    return s

class Binom2:
    def __init__(self, Nmax, K=64):
        # precompute prefix product of odd numbers <= i mod 2^K up to Nmax
        self.M=1<<K
        pref=[1]*(Nmax+1)
        cur=1
        for i in range(1,Nmax+1):
            if i&1:
                cur=(cur*i)%self.M
            pref[i]=cur
        self.pref=pref
    def odd_fact(self,n):
        # product of odd parts of 1..n mod 2^K
        M=self.M; pref=self.pref; r=1
        while n>0:
            r=(r*pref[n])%M
            n//=2
        return r
    def v2_binom(self,n,k):
        return vp_fact(n)-vp_fact(k)-vp_fact(n-k)
    def binom_mod(self,n,k,K):
        # returns C(n,k) mod 2^K (K<=64)
        M=1<<K
        v=self.v2_binom(n,k)
        if v>=K: return 0, v
        # odd part modulo 2^K
        g=self.odd_fact(n)*pow(self.odd_fact(k),-1,self.M)%self.M*pow(self.odd_fact(n-k),-1,self.M)%self.M
        val=(g<<v)%M
        return val, v
    def v2_C_minus_3(self,n,K=64):
        # n even, noadj assumed? general: compute C(3n,n) mod 2^K and v2(C-3)
        M=1<<K
        val,v=self.binom_mod(3*n,n,K)
        d=(val-3)%M
        if d==0: return K, v  # >=K
        return (d & -d).bit_length()-1, v

if __name__=='__main__':
    # verify against math.comb small
    N=1000
    B=Binom2(3*N,64)
    ok=True
    for n in range(1,N+1):
        val,v=B.binom_mod(3*n,n,64)
        exact=math.comb(3*n,n)
        if val!=exact%(1<<64) or v!=B.v2_binom(3*n,n):
            print("MISMATCH",n,val,exact%(1<<64),v,B.v2_binom(3*n,n)); ok=False; break
        # v2(C-3)
        if exact!=3:
            vv=(exact-3 & -(exact-3)).bit_length()-1
            vv2,v2b=B.v2_C_minus_3(n,64)
            if vv!=vv2:
                print("VMISMATCH",n,vv,vv2); ok=False; break
    print("verify ok",ok)
