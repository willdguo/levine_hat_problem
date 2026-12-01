"""Recompute the complete two-template 16/5 cycle implication using only integer witnesses."""
from fractions import Fraction as F
from hashlib import sha256
from itertools import combinations
from pathlib import Path
import json
import numpy as np
from orbit_price import dual
from anchor_geometry import check
import joint_charts as jc

def run():
    root=Path(__file__).resolve().parent
    pricing=[json.loads((root/n).read_bytes()) for n in ('sharp-anchor-prices.json','sharp-max-anchor-prices.json','impossible-anchors.json')]
    feasible={};impossible={}
    for stage,records in enumerate(pricing):
        for z in records:
            j=z['chart'];a=z['anchor'];assert all(type(x) is int and 0<=x<2**32 for x in z['weights'])
            if stage==2:
                assert check(j,a,z)==z;impossible[j,a]=True
            else:
                assert dual(j,a,F(2,5),proof=z,max_anchor=(stage==1))==z
                feasible[j,a]=F(z['max_ray'])
    tested={(j,a) for j in (0,1) for a in range(1,16)}
    assert set(feasible)|set(impossible)==tested
    for j,a in tested:
        _,labels,_,normals,edges=jc.C[j]
        merged=a in {x^y for x,y in combinations(labels,2)}
        heads={k for v,edge in enumerate(edges,1) if not jc.dot(v,a) for k in edge}
        if (j,a) not in impossible:
            assert len(heads)==(4 if merged else 5)
            if merged:assert a in (1,9,10,12,14)
    jc.run(verify=True)
    files=['SHARP_THEOREM.tex','orbit.py','paired.py','orbit_price.py','weighted.py','anchor_geometry.py','joint_charts.py','verify_complete.py','sharp-anchor-prices.json','sharp-max-anchor-prices.json','impossible-anchors.json']
    files+=[str(f.relative_to(root)) for f in sorted((root/'joint-certificates').glob('*.json.gz'))]
    result=dict(pin=jc.PIN,L='16/5',implication='if every B>16/5 extension belongs to the two cycle templates then w<=2/5',local_price_records=sum(len(s) for s in pricing[:2]),infeasible_records=len(impossible),template_normal_cases=len(tested),joint_cases=400,files={n:sha256((root/n).read_bytes()).hexdigest() for n in files},standalone_full_game=False)
    dst=root/'verified-complete.json';dst.write_text(json.dumps(result,indent=2)+'\n');print(sha256(dst.read_bytes()).hexdigest())
if __name__=='__main__':run()
