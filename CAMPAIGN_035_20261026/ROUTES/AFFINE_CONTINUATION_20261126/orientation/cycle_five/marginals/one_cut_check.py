"""Prove a mixed dual bound using all quartet marginals and one quintuple test."""
from fractions import Fraction as F
from itertools import product
import json
from pathlib import Path
import sys
import check_certificate as check

HERE=Path(__file__).resolve().parent


def bound(cert):
    tables=[];payment=F(0)
    for k,rows in ((4,cert["quartet_prices"]),(5,cert["quintuple_prices"])):
        representatives=check.local_subsets(k)
        group=[]
        for j,prices,den in rows:
            S,_,indices=representatives[j]
            assert isinstance(den,int) and den>0 and len(prices)==1+max(indices)
            assert all(isinstance(v,int) for v in prices)
            table=[prices[i] for i in indices]
            group.append((S,table,den));tables.append((S,table,den))
        if not group:continue
        caps=[None]*len(group);scale=2**(2*k)
        for seq in check.partitions(k,False):
            codes=check.physical_codes(seq,k);factor=scale//len(codes)
            for j,(_,cost,_) in enumerate(group):
                v=sum(map(cost.__getitem__,codes))*factor
                if caps[j] is None or v>caps[j]:caps[j]=v
        payment+=sum(F(v,scale*den) for v,(_,_,den) in zip(caps,group))
    seen=set();maximum=None
    for b in product((-1,0,1),repeat=8):
        if b in seen:continue
        orbit={check.act(b,p,s) for p,s in check.GROUP};seen|=orbit
        y=sum(F(sum(cost[check.encode(tuple(w[i] for i in S))] for w in orbit),den*len(orbit)) for S,cost,den in tables)
        v=check.score(b)-y
        maximum=v if maximum is None else max(maximum,v)
    assert len(seen)==3**8
    return maximum+payment


if __name__=="__main__":
    if not __debug__:raise RuntimeError("Use Python assertions")
    f=Path(sys.argv[1]) if len(sys.argv)>1 else HERE/"one_cut.json"
    z=json.loads(f.read_bytes());v=bound(z)
    assert v==F(z["upper"])<F(16,5)
    print("All quartet marginals plus one quintuple test (and its symmetries):",v,flush=True)
