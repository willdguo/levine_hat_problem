"""Inspect all-four-arrow constraints strengthened by one or more fixed five-position cuts."""
from fractions import Fraction as F
import json
import numpy as np
from scipy.optimize import linprog
from scipy.sparse import csr_matrix
import local_lp as m
import check_certificate as v


def run():
    rr,sz,c,data,A,b,obj=m.build_lp(4)
    five=json.loads((m.HERE/'five_prices.json').read_bytes())
    sep=json.loads((m.HERE/'five_separations.json').read_bytes())
    ny=five['price_denominator'];extras=[];caps=[]
    for (S,stab,codes),y,info in zip(v.local_subsets(5),five['local_dual_prices'],sep):
        assert list(S)==info['subset']
        yc=np.array(y)[np.array(codes)]
        _,ids,_=m.word_orbits()
        values=yc[(m.words(8)[:,S]+1)@m.weights(5)]
        totals=np.bincount(ids,weights=values,minlength=len(rr)).astype(np.int64)
        extras.append(np.r_[totals/sz/ny,np.zeros(A.shape[1]-len(rr))]);caps.append(float(F(info['physical_max'])))
    for subset in ([1],[0,1],[1,2],[1,3],[1,4]):
        Ab=csr_matrix(np.asarray([extras[i] for i in subset])); ub=np.array([caps[i] for i in subset])
        res=linprog(obj,A_eq=A,b_eq=b,A_ub=Ab,b_ub=ub,bounds=(0,None),method='highs-ds',options={'threads':1})
        assert res.success
        print(subset,-res.fun,'five-cut multipliers',-res.ineqlin.marginals,flush=True)
        if -res.fun<F(16,5):
            np.savez_compressed(m.HERE/'selective.npz',local_dual=res.eqlin.marginals,extra_dual=res.ineqlin.marginals,subset=subset)
            break


if __name__=='__main__':run()
