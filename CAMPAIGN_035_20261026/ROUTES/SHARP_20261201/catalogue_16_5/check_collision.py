"""Prove separation of the repeated triangle anchors in the through-four catalogue."""
from collections import Counter
from fractions import Fraction as F
from pathlib import Path
import json
from classify import verify_boundary as v

def check(values):
    clash=[]
    ntri=0
    for info in values:
        if F(info["value"])<=F(16,5):continue
        edges,n=v.physical(info["row"])
        all_edges=Counter(tuple(sorted(e)) for e in edges)
        if sum(m==4 for m in all_edges.values())==3:
            ntri+=1
            continue
        for a in range(1,16):
            inside=[j for j in range(15) if ((j+1)&a).bit_count()%2==0]
            mult=Counter(tuple(sorted(edges[j])) for j in inside)
            repeated={e for e,m in mult.items() if m==2}
            if sorted(mult.values())==[1,2,2,2] and len({i for e in repeated for i in e})==3:
                clash.append((info["row"],a,[j for j in inside if tuple(sorted(edges[j])) in repeated]))
    assert ntri==102 and len(clash)==1 and sum(F(i["value"])>F(16,5) for i in values)==121
    row,a,anchor_repeats=clash[0]
    assert row=="0 400 64 26214 22713 8385 266 20 5376 2560" and a==6 and anchor_repeats==[0,5,6,7,13,14]
    normal=[1,0,0,0,2,0,1,1,0,0,0,2,0,1,0]
    weights=[sum(p for p,H in zip(normal,v.EXTERIORS) if j in H) for j in range(15)]
    cuts=v.cuts(row)
    penalty=12
    total=0
    for cut in cuts:
        scores=[]
        for char in v.CHARS:
            failure=any(cut[j]*char[j]<0 for j in anchor_repeats)
            scores.append(sum(z*b*s for z,b,s in zip(cut,weights,char))-penalty*failure)
        total+=max(scores)
    assert sum(normal)==8 and len(cuts)==128 and total==3208
    assert (F(total,len(cuts))+penalty*F(3,80))/8==F(2041,640)<F(16,5)
    print("One raw profile collision. Triangle error at most 3/80 prices it at 2041/640.")

if __name__=="__main__":
    root=Path(__file__).resolve().parent/"classes"
    values=[]
    for label in ("through-four","rank-five"):
        values.extend(json.loads((root/label/"verified.json").read_text())["values"])
    for z in json.loads((root/"rank-six-251/verified.json").read_text())["exact_classes"]:
        values.append(dict(row=z["representative"],value=z["value"]))
    check(values)
