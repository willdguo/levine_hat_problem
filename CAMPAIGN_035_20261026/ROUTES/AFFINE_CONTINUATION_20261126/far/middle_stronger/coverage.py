"""Report the currently uncovered (M,p) sets, with both coordinates exact."""
from fractions import Fraction as F
from pathlib import Path
import json
import subprocess

HERE=Path(__file__).resolve().parent
def read(path):
    return [json.loads(s) for s in path.read_bytes().splitlines()] if path.exists() else []
roots={};bounds={}
for r in read(HERE/'receipts.jsonl'):
    k=r['key'];nums=list(map(int,k.split('/')));l,n=nums[:2];p=F(nums[2],nums[3]);q=F(nums[4],nums[5] if len(nums)>5 else 1)
    roots[k]=(l,n,p,q);bounds.setdefault(k,[])
    if r['kind'] in ('paid','thin','native','fresh'):
        bounds[k].append((l,n,F(r['p']),F(r['q'])))
for r in read(HERE/'fine'/'receipts.jsonl'):
    if r['ok']:
        bounds[r['key']].append((r['l'],r['r'],F(r['p']),F(r['q'])))
remaining={}
for k,(l,r,p,q) in roots.items():
    holes=[]
    for j in range(l,r):
        cells=sorted((pp,qq) for left,right,pp,qq in bounds[k] if left<=j<right)
        cursor=p;gaps=[]
        for a,b in cells+[(q,q)]:
            if a>cursor:gaps.append((cursor,a))
            cursor=max(cursor,b)
        if gaps:
            if holes and holes[-1][1]==j and holes[-1][2]==gaps:holes[-1][1]+=1
            else:holes.append([j,j+1,gaps])
    if holes:remaining[k]=holes
print(f'{len(roots)-len(remaining)}/{len(roots)} original rectangles covered')
for k,holes in remaining.items():
    for l,r,h in holes:
        print(k,l,r,','.join(f'{a}..{b}' for a,b in h))
