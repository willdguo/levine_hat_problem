"""Three simultaneous labeled book anchor projections at a(c)=0."""
from fractions import Fraction as F
from itertools import combinations,permutations,product
from collections import Counter
import numpy as np
import json
EDGES=((1,2),(0,3),(0,4),(1,3),(1,4),(0,1),(0,2),(1,5),(1,6),(0,7),(0,8),(1,7),(1,8),(0,5),(0,6))
EX=(2,4,6,8)
def characters(r,v):return 1-2*((r&v).bit_count()%2)
def loss_table():
    out=[]
    for x in product((0,1),repeat=9):
        fs=[sum((x[i]-x[j])*characters(r,v) for v,(i,j) in enumerate(EDGES,1) if v!=6) for r in range(16)]
        out.append((sum(bit<<i for i,bit in enumerate(x)),[max(fs)-max(fs[u:u+2]) for u in range(0,16,2)]))
    return np.asarray([v for _,v in sorted(out)],dtype=np.int8)
def maps(pool,first_new):
    for old_count in range(5):
        for slots in combinations(range(4),old_count):
            for values in permutations(pool,old_count):
                cur=dict(zip(slots,values));fresh=iter(range(first_new,first_new+4))
                yield tuple(cur[j] if j in cur else next(fresh) for j in range(4))
def layout(out,words):
    word=words & sum(1<<i for i in (0,1,3,5,7))
    for loc,label in zip(EX,out):word|=((words>>label)&1)<<loc
    return word
def normalized(a,b):
    rel=dict(zip(a,EX));next_index=9
    for x in b:
        if x not in rel:rel[x]=next_index;next_index+=1
    return tuple(rel[x] for x in b)
def comp(a,b):return max(sum(a[i]==b[i^s] for i in range(4)) for s in range(4))>=3
def run():
    lo=F(155,48)
    C=F(727,224);pairlim=(C-lo)*F(7,2);triplim=(C-lo)*F(21,4)
    table=loss_table();pcost={}
    for conf in maps(EX,9):
        w=np.arange(1<<(1+max(8,*conf)));a=table[w&511];b=table[layout(conf,w)]
        pcost[conf]=F(int((a+b).min(axis=1).sum()),len(w))
    good=set(m for m,c in pcost.items() if not comp(EX,m) and c<pairlim)
    results=Counter();arg={};shape=Counter()
    for b in sorted(good):
        pool=sorted(set(EX)|set(b))
        w0=max(9,max(pool)+1)
        for c in maps(pool,w0):
            if normalized(EX,c) not in good or normalized(b,c) not in good:continue
            w=np.arange(1<<(1+max(8,*c,*b)))
            abc=table[w&511]+table[layout(b,w)]+table[layout(c,w)]
            val=F(int(abc.min(axis=1).sum()),len(w));results[val]+=1
            shape[str(val),len(set(EX)&set(b)&set(c)),len(set(EX)|set(b)|set(c))]+=1
            if val not in arg:arg[val]=(b,c)
    print(json.dumps(dict(cut=str(lo),pair_threshold=str(pairlim),triple_threshold=str(triplim),good_pairs=len(good),triples=sum(results.values()),
             least=str(min(results)) if results else None,representative=arg.get(min(results)) if results else None,
             histogram={str(k):v for k,v in sorted(results.items())}, shapes={str(k):v for k,v in sorted(shape.items())}),sort_keys=True))
if __name__=='__main__':run()
