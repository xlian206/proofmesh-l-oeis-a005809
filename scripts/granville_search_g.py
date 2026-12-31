import time
from scan_g import Scanner, vp

def search(p,Mmax,K=8):
    sc=Scanner(p,K)
    hist={}
    hi=[]
    t0=time.time()
    for m in range(1,Mmax+1):
        sc.step()
        if m%p==0: continue
        C=sc.A()*sc.R()%sc.M
        d=(C-3)%sc.M
        if d==0:
            g=K  # at least K
        else:
            g=vp(d,p)
        hist[g]=hist.get(g,0)+1
        if g>=4: hi.append((m,g))
        if g>=6: print("FOUND g>=6",p,m)
    print(f"p={p} M={Mmax} time={time.time()-t0:.1f} hist={dict(sorted(hist.items()))}")
    print("  g>=4 list:",hi[:40], "count",len(hi))
    return hist,hi

if __name__=='__main__':
    for p,M in [(5,30000),(7,12000),(11,6000),(13,5000)]:
        search(p,M,8)
