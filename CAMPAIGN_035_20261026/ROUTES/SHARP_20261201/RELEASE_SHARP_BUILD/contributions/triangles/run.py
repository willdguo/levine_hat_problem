"""Proof-only local error certificates for all 102 repeated triangles."""
from collections import Counter, defaultdict
from fractions import Fraction as F
from hashlib import sha256
from itertools import product
import json
from pathlib import Path
import balance

HERE=Path(__file__).resolve().parent
CHARS=[[1-2*((r&v).bit_count()%2) for v in range(1,16)] for r in range(16)]
INC=[[int(x<0) for x in row] for row in CHARS[1:]]

def check(item):
    o,_,half,*stars=map(int,item["record"].split())
    assert 0<=o<1024 and 2*half==1<<len(stars)
    mask=sum(((o>>i)&1)<<b for i,b in enumerate((11,9,8,7,5,4,3,2,1,0)))
    edges=[];fib=defaultdict(set)
    for j in range(15):
        a,b=[k for k,x in enumerate(stars) if (x>>j)&1]
        fib[a,b].add(j+1);edges.append((b,a) if (mask>>j)&1 else (a,b))
    large={e:g for e,g in fib.items() if len(g)==4}
    assert len(large)==3
    heads=sorted({a for e in large for a in e});assert len(heads)==3
    high=set.union(*large.values());Z=set(range(16))-high
    assert len(Z)==4 and all((a^b) in Z for a in Z for b in Z)
    assert all({p^min(group) for p in group}==Z for group in large.values())
    perp={a for a in range(16) if not any((a&b).bit_count()%2 for b in Z)}
    targets=set(range(16))-perp;assert len(targets)==12
    C=F(item['value'])
    cases=item['prices']
    assert len(cases)==(0 if C==F(77,24) else 12)
    if cases:assert {entry[0] for entry in cases}==targets
    widths=[sum(signs[a-1] for a in targets) for signs in zip(*INC)]
    def weighted(w):return [[z*n for z,n in zip(row,w)] for row in CHARS]
    tables=weighted(widths)
    mixed=defaultdict(set);words=Counter();fullsum=0;ideal=[0]*15
    for x in product((-1,1),repeat=len(stars)):
        y=tuple((x[i]-x[j])//2 for i,j in edges)
        scores=[sum(a*b for a,b in zip(y,z)) for z in tables];fullsum+=max(scores)
        if len({x[i] for i in heads})==1:
            assert not any(y[j-1] for j in high)
            target=None
        else:
            eligible=[r for r,row in enumerate(CHARS) if all(row[j-1]*y[j-1]>=0 for j in high)]
            assert len(eligible)==1;target=eligible[0]
            assert scores[target]>=16+max(scores[r] for r in range(16) if r!=target)
            mixed[target].add(tuple(x[i] for i in heads))
            for j in high:ideal[j-1]+=y[j-1]*CHARS[target][j-1]
        words[y,target]+=1
    assert F(fullsum,12*2*half)==C and all(ideal[j-1]==half for j in high)
    assert len(mixed)==3 and all((r^s) in perp for r in mixed for s in mixed)
    plus=[];minus=[]
    for quarter in mixed.values():
        assert len(quarter)==2
        x,y=quarter;fixed=[i for i in range(3) if x[i]==y[i]]
        assert sorted(x[i] for i in fixed)==[-1,1]
        plus.extend(i for i in fixed if x[i]==1)
        minus.extend(i for i in fixed if x[i]==-1)
    assert sorted(plus)==sorted(minus)==[0,1,2]
    slopes=[]
    for anchor,d,normals in cases:
        assert type(d) is int and d>0 and d%4==0
        assert len(normals)==15 and all(type(n) is int and n>=0 for n in normals) and sum(normals)>0
        wt=[sum(c*n for c,n in zip(col,normals)) for col in zip(*INC)]
        table=weighted(wt);total=0
        for (y,r),num in words.items():
            scores=[sum(n*b for n,b in zip(z,y)) for z in table]
            if r is not None:
                for k in range(16):
                    if k==r^anchor:scores[k]+=d
                    elif k!=r:scores[k]+=d//4
            total+=num*max(scores)
        assert F(total,2*half*sum(normals))<=C
        slope=F(sum(normals),d)
        assert slope<=(F(13,32) if C==F(13,4) else F(15,32))
        slopes.append(str(slope))
    return slopes

def run():
    assert __debug__
    raw=(HERE/'roster.json').read_bytes();rows=json.loads(raw)
    assert len(rows)==len({h['record'] for h in rows})==len({h['key'] for h in rows})==102
    counts=Counter();old=Counter();new=Counter()
    for row in rows:
        slopes=check(row);c=F(row['value']);counts[str(c)]+=1
        (old if c==F(13,4) else new).update(slopes)
    assert counts=={'13/4':11,'155/48':48,'77/24':43}
    assert set(old)=={'13/32','23/96'} and sum(old.values())==132
    assert new=={'1/4':116,'15/32':460}
    assert F(3,4)*(F(77,24)-F(16,5))<F(13,32)*(F(13,4)-F(77,24))
    assert F(13,32)*(F(13,4)-F(16,5))-F(15,32)*(F(155,48)-F(16,5))==F(17,2560)
    balance.verify()
    return dict(classes=dict(counts),original_prices=dict(old),secondary_prices=dict(new),eta_slabs=512,boxes=4129,
                roster_sha256=sha256(raw).hexdigest(),balance_sha256=sha256((HERE/'balance.py').read_bytes()).hexdigest())
if __name__=='__main__':
    print(json.dumps(run(),sort_keys=True))
