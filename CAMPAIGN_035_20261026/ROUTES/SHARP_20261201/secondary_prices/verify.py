"""Verify exact full/lifted frequency witnesses using only integer arithmetic and pinned records."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from itertools import product
from pathlib import Path
import hashlib
import json
import subprocess
import sys

HERE=Path(__file__).resolve().parent
sys.path.insert(0,str(HERE.parent/"catalogue"))
import verify_boundary as V
ANCHORS=set(range(1,16))-{7,8,15}
HIGH=set(range(1,16))-{3,5,6}

@lru_cache(None)
def layouts(record):
    edges,n=V.physical(record)
    m=Counter(tuple(sorted(e)) for e in edges)
    visits=Counter()
    tri=sorted({v for j,e in enumerate(edges,1) if j in HIGH for v in e})
    assert len(tri)==3 and all(m[tuple(sorted(edges[i-1]))]==4 for i in HIGH)
    for x in product((-1,1),repeat=n):
        cuts=tuple((x[i]-x[j])//2 for i,j in edges)
        a,b,c=(x[i] for i in tri)
        target=0 if a>c else 7 if b>a else 8 if c>b else None
        if target is not None:
            eligible=[r for r,row in enumerate(V.CHARS) if all(cuts[j-1]*row[j-1]>=0 for j in HIGH)]
            assert eligible==[target]
        else:
            assert all(cuts[j-1]==0 for j in HIGH)
        visits[cuts,target]+=1
    return visits

def verify_chart(record,entries,ceiling,weight,goal):
    visits=layouts(record)
    assert {e["anchor"] for e in entries}==ANCHORS and len(entries)==12
    hist=Counter()
    for e in entries:
        a,norms,D=e["anchor"],e["normals"],e["full_bonus"]
        assert type(D)==int and D>0 and (D*weight).denominator==1
        assert sum(norms)>0 and len(norms)==15 and all(type(k)==int and k>=0 for k in norms)
        assert F(sum(norms),D)==F(e["slope"])<=goal
        coefficients=[sum(u for u,E in zip(norms,V.EXTERIORS) if j in E) for j in range(15)]
        walsh=[[c*w for c,w in zip(k,coefficients)] for k in V.CHARS]
        total=0
        for (cuts,r),amount in visits.items():
            scores=[sum(z*s for z,s in zip(cuts,row)) for row in walsh]
            if r is not None:
                for candidate in range(16):
                    if candidate==(r^a):scores[candidate]+=D
                    elif candidate!=r:scores[candidate]+=int(D*weight)
            total+=amount*max(scores)
        assert F(total,sum(visits.values())*sum(norms))==ceiling
        hist[e["slope"]]+=1
    return hist

def main():
    old=json.loads(subprocess.check_output(["git","show",V.PIN+":"+V.BANK.replace("catalogue_prices.json","catalogue_reference/oriented_shapes.json")]))["representatives"][:11]
    new=V.bank()[:48]
    manifest={}
    for filename,source,T,weight,goal in [
        ("old-minus.json",old,F(13,4),F(-1),F(1,4)),
        ("old-lift.json",old,F(13,4),F(0),F(3,8)),
        ("old-half.json",old,F(13,4),F(1,2),F(7,16)),
        ("quarter.json",new,F(155,48),F(1,4),F(15,32)),
        ("wrong-lift.json",new,F(155,48),F(0),F(3,8))]:
        raw=(HERE/filename).read_bytes()
        data=json.loads(raw)
        assert F(data["weight"])==weight and len(data["classes"])==len(source)
        hist=Counter()
        for i,(rec,cls) in enumerate(zip(source,data["classes"])):
            assert cls["index"]==i and rec["record"]==cls["record"]
            hist.update(verify_chart(rec["record"],cls["cases"],T,weight,goal))
        manifest[filename]=dict(sha256=hashlib.sha256(raw).hexdigest(),slope_counts=dict(hist))
        print(filename,dict(hist),flush=True)
    M=F(13,4);T=F(155,48);t=F(16,5);T0=F(77,24)
    assert F(3,8)*(T-t)<=F(1,4)*(M-t) and F(3,4)*(T-t)==F(7,16)*(M-t)
    assert F(3,4)*(T0-t)<min(F(1,4)*(M-t),F(7,16)*(M-t))
    assert F(3,8)*(M-t)==F(3,160) and F(1,4)*(M-t)==F(1,80)
    (HERE/"verified.json").write_text(json.dumps(manifest,sort_keys=True,indent=2)+"\n")
if __name__=="__main__":
    main()
