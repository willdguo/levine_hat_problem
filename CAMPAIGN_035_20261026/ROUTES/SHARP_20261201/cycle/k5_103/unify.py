"""Try using the original compatible cycle chart's shared cell split for the 103/32 chart."""
from multi_joint import *
from scipy.sparse import csr_matrix
from scipy.optimize import linprog
from itertools import permutations
def solve(a,basecells):
    sc,v,t,A,B,labels,cell=tape.data(a,0,basecells);n=len(v)
    lo=np.zeros(n);hi=np.ones(n)*2
    for _ in range(32):
        m=(lo+hi)/2;z=sc[None,:,:]/32+m[:,None,None]*v;away=m[:,None]*t
        f=np.maximum.reduce((np.ptp(z,axis=2),np.max(np.abs(z),axis=2)+away+1/16,2*away+1/16)).mean(axis=1)/2
        good=f<=.4;lo=np.where(good,m,lo);hi=np.where(good,hi,m)
    if min(lo)==0:return None
    sol=linprog(B/160,A_ub=-csr_matrix(A),b_ub=-1/lo,bounds=(0,None),method='highs',options={'threads':1})
    if not sol.success or sol.fun>1-1e-7:return sol.fun if sol.success else None
    w=list(map(int,np.rint(sol.x*2**24)));k,u=tape.certify(a,0,w,basecells);assert u<=F(2,5)
    return dict(kind=k,upper=str(u),weights=w,choice=0,cells=[basecells[x] for x in tape.xs if min(x)!=max(x)])
def run():
    for a in (1,6):
        b=base_wit(2,a);xs=np.array(tape.xs);rec=json.loads(gzip.decompress((HERE/'joint-certs'/f'a{a}.json.gz').read_bytes()));o=next(v['other'] for v in rec if v['status']=='overlap')
        _,newl,newc,_=description(2,a);oldorder,oldl,oldc,_=description(o['chart'],o['anchor'])
        xsnew=xs[:,list(b['ren'])]
        xsold=xs[:,list(o['ren'])][:,oldorder]*(1-2*o['eps'])
        oldkeys=[jc.restrict(r,o['bs'])^o['shift'] for r in oldl]
        nk=[jc.restrict(r,b['bs']) for r in newl];dup=next(v for v in nk if nk.count(v)>1)
        pair={i for i,v in enumerate(nk) if v==dup};po={i for i,v in enumerate(oldkeys) if v==dup}
        for perm in permutations(range(5)):
            if {perm[j] for j in po}!=pair:continue
            cx={tuple(x):perm[oldc[tuple(y)]] for x,y in zip(xsnew,xsold) if tuple(y)in oldc}
            h=solve(a,cx);print(a,perm,'proved' if isinstance(h,dict) else h,flush=True)
            if isinstance(h,dict):
                (HERE/f'cross-a{a}.json').write_text(json.dumps(h,separators=(',',':'))+'\n');break
if __name__=='__main__':run()
