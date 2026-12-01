"""Verify stability of every surviving repeated triangle in an exact class receipt."""
from collections import Counter,defaultdict
from fractions import Fraction as F
from itertools import product
import json
import sys
from pathlib import Path
from classify import verify_boundary as v

def check(row):
    edges,n=v.physical(row)
    fibers=defaultdict(list)
    for j,e in enumerate(edges):fibers[tuple(sorted(e))].append(j)
    large=[(e,positions) for e,positions in fibers.items() if len(positions)==4]
    if len(large)!=3:return None
    heads=sorted({i for e,_ in large for i in e})
    assert len(heads)==3
    high={j for _,positions in large for j in positions}
    z={0}|{j+1 for j in range(15) if j not in high}
    assert len(z)==4 and all(x^y in z for x in z for y in z)
    assert all({(j+1)^(min(positions)+1) for j in positions}==z for _,positions in large)
    perp={a for a in range(16) if all((a&b).bit_count()%2==0 for b in z)}
    normals=set(range(16))-perp
    assert len(normals)==12
    weights=[sum(j in v.EXTERIORS[a-1] for a in normals) for j in range(15)]
    projected=defaultdict(set);ideal=[0]*15;sum_score=0
    for x,cut in zip(product((-1,1),repeat=n),v.cuts(row)):
        scores=[sum(w*s*c for w,s,c in zip(weights,char,cut)) for char in v.CHARS]
        sum_score+=max(scores)
        if not any(cut[j] for j in high):continue
        [r]=[k for k,char in enumerate(v.CHARS) if all(char[j]*cut[j]>=0 for j in high)]
        assert scores[r]>=16+max(scores[:r]+scores[r+1:])
        projected[r].add(tuple(x[i] for i in heads))
        for j in high:ideal[j]+=cut[j]*v.CHARS[r][j]
    assert len(projected)==3 and all(r^s in perp for r in projected for s in projected)
    for states in projected.values():
        assert len(states)==2
        a,b=states
        fixed=[u for u,w in zip(a,b) if u==w]
        assert sorted(fixed)==[-1,1]
    assert all(ideal[j]==1<<(n-1) for j in high)
    return F(sum_score,(1<<n)*12)

if __name__=="__main__":
    hist=Counter();others=Counter()
    for info in json.loads(Path(sys.argv[1]).read_text())["values"]:
        value=F(info["value"])
        if value<=F(16,5):continue
        actual=check(info["row"])
        if actual is None:others[str(value)]+=1
        else:
            assert actual==value
            hist[str(value)]+=1
    print("Triangles:",dict(hist),"; other classes:",dict(others))
