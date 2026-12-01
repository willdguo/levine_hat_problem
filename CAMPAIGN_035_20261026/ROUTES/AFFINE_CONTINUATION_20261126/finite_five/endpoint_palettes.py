"""All one-endpoint colorings of the ten two-subsets of a five-element set."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations,permutations

EDGES=list(combinations(range(5),2))
D=[]
for mask in range(1<<10):
    degrees=[sum((mask>>i)&1 for i,e in enumerate(EDGES) if v in e) for v in range(5)]
    D.append(max(degrees)-min(degrees))


def palettes(i=0,blocks=()):
    if i==len(EDGES):
        yield blocks
        return
    b=1<<i
    for t in range(len(blocks)):
        yield from palettes(i+1,blocks[:t]+(blocks[t]+b,)+blocks[t+1:])
    yield from palettes(i+1,blocks+(b,))


def width(blocks):
    masks=[0]
    for b in blocks:masks.extend([a|b for a in masks])
    return F(2*sum(D[a] for a in masks),len(masks))


if __name__=="__main__":
    hist=Counter();bad=[]
    for part in palettes():
        w=width(part)
        hist[len(part),w]+=1
        if w>F(9,2):bad.append(part)
    print('total',sum(hist.values()),'strict threshold exceptions',len(bad))
    print('highest by number of colors',[str(max(w for (k,w) in hist if k==s)) for s in range(1,11)])
    print('colorings strictly above 17/4',sum(n for (k,w),n in hist.items() if w>F(17,4)))
    print('nonexceptional at 9/2',sum(n for (k,w),n in hist.items() if w==F(9,2)))
    one=bad[0]
    def relabel(part,s):
        blocks=[]
        for b in part:
            new=0
            for j,(x,y) in enumerate(EDGES):
                if b>>j&1:
                    new|=1<<EDGES.index(tuple(sorted((s[x],s[y]))))
            blocks.append(new)
        return tuple(sorted(blocks))
    orbit={relabel(one,p) for p in permutations(range(5))}
    assert orbit=={tuple(sorted(part)) for part in bad}
    print('exceptional endpoint orbit representative and size',one,len(orbit))
