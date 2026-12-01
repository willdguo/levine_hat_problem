"""Solve a restricted local-hull master and price all omitted local physical laws."""
import argparse
from fractions import Fraction as F
import json
import time
import numpy as np
from scipy.optimize import linprog
import local_lp as local


def exact_upper(k,rr,sz,val,data,yfloat,den):
    pen=np.zeros(len(rr),dtype=object);pay=0;prices=[]
    for d in data:
        y=[round(-float(v)*den) for v in yfloat[d['r0']:d['r0']+len(d['lr'])]]
        obj=np.asarray(y,dtype=object)
        pen+=d['P'].T@obj
        # Keep physical-price checking fast unless intermediate bounds risk int64.
        if max(map(abs,y),default=0)*2**(2*k)<2**60:
            pay+=int((d['C'].T@np.array(y,dtype=np.int64)).max())
        else:pay+=int((d['C'].T@obj).max())
        prices.append(y)
    return max(F(int(v))-F(int(z),den*int(s)) for v,z,s in zip(val,pen,sz))+F(pay,den*2**(2*k)),prices


def solve(k):
    start=time.monotonic();rr,sz,val,data,A,b,obj=local.build_lp(k)
    rng=np.random.default_rng(418903)
    pools=[]
    for d in data:
        c=d['C'];ind=np.zeros(len(d['lr']),dtype=np.int32)
        np.add.at(ind,d['li'],2**(local.words(k)==0).sum(axis=1))
        hit=np.flatnonzero((c==ind[:,None]).all(axis=0));assert len(hit)==1
        pools.append(set(map(int,rng.choice(c.shape[1],min(18,c.shape[1]),replace=False)))|{int(hit[0])})
    best=None;den=10**9;t=F(16,5)
    for it in range(150):
        idx=[*range(len(rr))]
        for d,pool in zip(data,pools):idx.extend(d['c0']+i for i in sorted(pool))
        ix=np.asarray(idx,dtype=int);mat=A[:,ix]
        res=linprog(obj[ix],A_eq=mat,b_eq=b,bounds=(0,None),method='highs-ds',
                    options={'threads':1,'primal_feasibility_tolerance':1e-9,'dual_feasibility_tolerance':1e-9})
        assert res.success,res.message
        y=res.eqlin.marginals
        lower=-res.fun
        bound,prices=exact_upper(k,rr,sz,val,data,y,den)
        if best is None or bound<best[0]:
            best=bound,prices
            (local.HERE/f'cg{k}-dual.json').write_text(json.dumps(dict(k=k,ties=False,upper=str(bound),price_denominator=den,local_dual_prices=prices),separators=(',',':'))+'\n')
        local.log('iter',it,'cols',len(idx),'lower',lower,'best upper',float(best[0]),'secs',round(time.monotonic()-start,1))
        if best[0]<=t or lower>=3.2005 or float(best[0])-lower<2e-8:
            x=np.zeros(len(obj));x[ix]=res.x
            np.savez_compressed(local.HERE/f'lp{k}.npz',x=x,dual=y)
            break
        count=0
        for d,pool in zip(data,pools):
            c=d['C'];ly=-y[d['r0']:d['r0']+len(d['lr'])]
            costs=c.T@ly/2**(2*k)
            candidates=np.flatnonzero(costs>1e-9)
            if len(candidates)>18:
                rank=np.argpartition(-costs[candidates],12)[:12]
                others=rng.choice(candidates,6,replace=False)
                candidates=np.r_[candidates[rank],others]
            prev=len(pool);pool.update(map(int,candidates));count+=len(pool)-prev
        if not count:raise RuntimeError('Numerical master terminated with positive global residual.')
    else:raise RuntimeError('Iteration limit reached.')


if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('k',type=int);solve(a.parse_args().k)
