"""Exact primal for the book LP with random rank-one and rank-two completions."""
from fractions import Fraction as Q
from itertools import combinations
from packing import EDGES

K=[1,4,5,8,9,12,13]
CLASSES=[[6], [t for t in K if not (t&1)], [t^6 for t in K if not (t&1)],
         [t for t in K if t&1], [t^6 for t in K if t&1]]
RULES=[(-1,2,2,-1,-2), (-5,1,4,4,1), (-4,-1,-4,-2,5),
       (-1,-3,-4,1,-3), (-1,1,-2,-3,-3)]
MIX={1:[(0,Q(86,161)),(1,Q(75,161))],
     2:[(0,Q(2041,2996)),(2,Q(1325,5992)),(3,Q(585,5992))],
     3:[(0,Q(55,336)),(4,Q(1891,3696)),(2,Q(25,77))]}
C=Q(727,224)

def dot(r,v):
    return (r&v).bit_count()%2

def rule_sums():
    sums=[[0]*5 for _ in RULES]
    for x in range(512):
        bits=[(x>>i)&1 for i in range(9)]
        a=[0]+[bits[i]-bits[j] for i,j in EDGES]
        options=[[sum(a[v]*(-1)**dot(r,v) for v in group) for group in CLASSES]
                 for r in range(16)]
        best=max(sum(z[1:]) for z in options)
        winners=[z for z in options if sum(z[1:])==best]
        for i,coeff in enumerate(RULES):
            chosen=max(winners,key=lambda z:sum(w*t for w,t in zip(coeff,z)))
            sums[i]=[s+t for s,t in zip(sums[i],chosen)]
    return sums

def verify():
    totals=rule_sums()
    for a,mix in MIX.items():
        assert sum(p for _,p in mix)==1 and all(p>=0 for _,p in mix)
        q=[Q(0)]*16
        for j,group in enumerate(CLASSES):
            mean=sum(p*totals[i][j] for i,p in mix)/(len(group)*512)
            for v in group:
                q[v]=mean
        exteriors=[sum(q[v] for v in range(1,16) if dot(b,v)) for b in range(1,16)]
        assert min(exteriors)==exteriors[a-1]==C
        interior=sum(q)-C
        line_max=max(q[v]+q[t]+q[t^v] for v,t in combinations(range(1,16),2))
        ceiling=min(interior/7,(interior-max(q))/6,(interior-line_max)/4)
        assert ceiling>=Q(2019,5000)
        print(f'normal {a}  B = {C}  completion ceiling = {ceiling}')

if __name__=='__main__':
    verify()
