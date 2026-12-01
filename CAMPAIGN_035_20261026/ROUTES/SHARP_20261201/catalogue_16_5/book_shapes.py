"""Classify the two-hub incidence and orientation template among all 117 low survivors."""
from collections import Counter
from fractions import Fraction as F
from itertools import permutations
from pathlib import Path
import json
from classify import verify_boundary as v

def book(edges,n):
    options=[]
    for A,B in permutations(range(n),2):
        if any(A not in e and B not in e for e in edges):continue
        central=[j for j,e in enumerate(edges,1) if set(e)=={A,B}]
        if len(central)!=1:continue
        c=central[0]
        for a in range(1,16):
            side=[(j&a).bit_count()%2 for j in range(16)]
            if not side[c]:continue
            hub=[B if j==c or side[j] else A for j in range(1,16)]
            if any(h not in e for h,e in zip(hub,edges)):continue
            if not any(all((e[0]!=h)==bool(b^((r&j).bit_count()%2)) for j,(e,h) in enumerate(zip(edges,hub),1)) for b in range(2) for r in range(16)):continue
            split=0; matched=[]
            for t in range(1,16):
                if side[t]:continue
                u=next(i for i in edges[t-1] if i!=A)
                w=next(i for i in edges[(t^c)-1] if i!=B)
                if u==w:matched.append(u)
                else:split+=1
            options.append((split,len(set(matched)),n-2))
    return min(options) if options else None

def main():
    root=Path(__file__).resolve().parent/"classes"
    hist=Counter()
    groups=[json.loads((root/prefix/"verified.json").read_text())["values"] for prefix in ("through-four","rank-five")]
    groups.append([dict(row=z["representative"],value=z["value"]) for z in json.loads((root/"rank-six-251/verified.json").read_text())["exact_classes"]])
    for group in groups:
        for info in group:
            if F(info["value"])<=F(16,5):continue
            edges,n=v.physical(info["row"])
            mult=Counter(tuple(sorted(e)) for e in edges)
            if sum(n==4 for n in mult.values())==3:
                hist["repeated triangle"]+=1
            elif n==5 and len(mult)==10:
                hist["K5"]+=1
            else:
                b=book(edges,n)
                if b:
                    hist["book",info["value"],b]+=1
                    assert b[0]<=2
                else:
                    degrees=Counter(i for e in mult for i in e)
                    assert n==7 and sorted(degrees.values())==[2,2,2,3,3,6,6]
                    hubs={i for i,k in degrees.items() if k==6}
                    assert sum(not hubs.intersection(e) for e in mult)==1
                    hist["two hubs plus one exterior edge"]+=1
    assert hist["repeated triangle"]==102 and hist["K5"]==4 and hist["two hubs plus one exterior edge"]==1
    assert sum(n for k,n in hist.items() if isinstance(k,tuple))==14
    for k,n in hist.items():print(n,k)

if __name__=="__main__":main()
