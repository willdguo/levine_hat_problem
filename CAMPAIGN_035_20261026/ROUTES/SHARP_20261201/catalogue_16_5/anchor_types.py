"""Canonical low-census seven-edge anchor charts, using every linear anchor coordinate system."""
from collections import Counter,defaultdict
from fractions import Fraction as F
from itertools import permutations
from pathlib import Path
import json
from classify import verify_boundary as physical

def interior_key(edges,normal):
    H=[u for u in range(1,16) if (u&normal).bit_count()%2==0]
    seen=[]
    optimal=None
    for a,b,c in permutations(H,3):
        if a^b==c:continue
        points=[a,b,a^b,c,a^c,b^c,a^b^c]
        e=[edges[v-1] for v in points]
        labels=sorted({i for x in e for i in x})
        stars={i:sum(1<<j for j,v in enumerate(e) if i in v) for i in labels}
        shape=tuple(sorted(stars.values()))
        if optimal is not None and shape>optimal:continue
        if shape!=optimal:optimal=shape;seen=[]
        fixed=sum((int((stars[i],i)>(stars[k],k))<<j) for j,(i,k) in enumerate(e))
        seen.append(fixed)
    swaps=[0]
    for star,m in Counter(optimal).items():
        if m>1:
            assert m==2
            swaps+=[z^star for z in swaps]
    walsh=[sum((((r&u).bit_count()%2)^b)<<(u-1) for u in range(1,8)) for r in range(8) for b in (0,1)]
    return optimal,min(o^s^w for o in seen for s in swaps for w in walsh)

def run():
    where=Path(__file__).resolve().parent
    source=[]
    for prefix in ['through-four','rank-five']:
        source.extend(json.loads((where/'classes'/prefix/'verified.json').read_text())['values'])
    charts=[]
    bins=defaultdict(list)
    for row in source:
        if F(row['value'])<=F(16,5):continue
        E,n=physical.physical(row['row'])
        mult=Counter(tuple(sorted(e)) for e in E)
        if sum(v==4 for v in mult.values())==3:continue
        k=len(charts);charts.append(row)
        for normal in range(1,16):bins[interior_key(E,normal)].append((k,normal))
    for i,c in enumerate(charts):
        other=sorted({k for rec in bins.values() if any(j==i for j,a in rec) for k,b in rec if k!=i})
        print(i,c['value'],physical.physical(c['row'])[1],'matches',other)
    return charts,bins
if __name__=="__main__":run()
