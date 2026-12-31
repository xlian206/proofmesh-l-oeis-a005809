import time, json
from collections import Counter, defaultdict
from binom2 import Binom2

def noadj(n): return (n & (n>>1))==0
Nmax=2_000_000
t=time.time()
B=Binom2(3*Nmax,64)
print("precomp",time.time()-t,flush=True)
t=time.time()
cands=[]
stats=Counter()
by_a=defaultdict(Counter)
by_v2=Counter()
allnoadj=0
for n in range(2,Nmax+1,2):
    if not noadj(n): continue
    allnoadj+=1
    a=0; x=n
    while x%2==0: x//=2; a+=1
    m=x
    v2,vC=B.v2_C_minus_3(n,64)
    stats[v2]+=1
    by_a[a][v2]+=1
    if v2>=3*a:
        cands.append((n,a,m,v2))
print("scan time",time.time()-t,"noadj even count",allnoadj)
print("v2 distribution (noadj even):",sorted(stats.items()))
print("by a:")
for a in sorted(by_a):
    print(" a=",a," count",sum(by_a[a].values())," v2dist",sorted(by_a[a].items()))
print("num 2-adic pass:",len(cands))
print("first 40 cands:",cands[:40])
print("by a pass:",Counter(c[1] for c in cands))
json.dump(cands,open("cands_2e6.json","w"))
