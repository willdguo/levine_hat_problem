"""Exact head-only physical output partitions on the mixed six head words."""
from collections import Counter
from fractions import Fraction
from itertools import product

def partitions(prefix, maximum):
    if len(prefix)==6:
        yield tuple(prefix)
        return
    for element in range(maximum+2):
        yield from partitions(prefix+[element],max(maximum,element))

def verify():
    words=[z for z in product((-1,1),repeat=3) if len(set(z))>1]
    cyclic=set()
    for sign in (-1,1):
        labels=[next(i for i in range(3) if w[i]==1 and w[(i+sign)%3]==-1) for w in words]
        normalized={j:i for i,j in enumerate(dict.fromkeys(labels))}
        cyclic.add(tuple(normalized[j] for j in labels))
    counts=Counter();maxima={};exceptional=set()
    for part in partitions([],-1):
        n=max(part)+1
        upper=sum(max(2,*[sum(x[i]*y[a] for x,a in zip(words,part)) for i in range(3)])
                  for y in product((-1,1),repeat=n))
        upper=Fraction(upper,8*(1<<n));counts[n]+=1
        if upper>Fraction(3,8):
            assert upper==Fraction(7,16)
            exceptional.add(part)
        else:maxima[n]=max(maxima.get(n,0),upper)
    assert sum(counts.values())==203 and exceptional==cyclic
    return counts,maxima,exceptional

if __name__=='__main__':
    print(verify())
