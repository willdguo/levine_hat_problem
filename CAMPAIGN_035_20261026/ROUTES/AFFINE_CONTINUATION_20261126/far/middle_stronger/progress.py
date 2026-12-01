"""Inventory the closed density intervals covered by completed receipts."""
from collections import Counter
from fractions import Fraction as F
from pathlib import Path
import json

here=Path(__file__).resolve().parent
data=[json.loads(s) for s in (here/'receipts.jsonl').read_text().splitlines()]
roots={}
for row in data:
    k=row['key']; nums=list(map(int,k.split('/')))
    lo=F(nums[2],nums[3]);hi=F(nums[4],nums[5] if len(nums)>5 else 1)
    roots.setdefault(k,(lo,hi,[]))
    if row['kind'] not in ('thin','paid','native','fresh','refined'):continue
    assert row['target']=='1571/2500' and F(row['upper'])<=F(1571,2500)
    roots[k][2].append((F(row['p']),F(row['q'])))
gaps=[]
for k,(lo,hi,cells) in roots.items():
    x=lo;holes=[]
    for p,q in sorted(cells):
        assert lo<=p<q<=hi
        if p>x: holes.append((x,p))
        x=max(x,q)
    if x<hi:holes.append((x,hi))
    gaps.extend([k,str(a),str(b)] for a,b in holes)
print('covered',len(roots)-len({z[0] for z in gaps}),'of',len(roots),'roots;',len(gaps),'uncovered ranges')
print('receipt counts',dict(Counter(z['kind'] for z in data)))
if __name__=='__main__':
    for g in gaps:print(*g)
