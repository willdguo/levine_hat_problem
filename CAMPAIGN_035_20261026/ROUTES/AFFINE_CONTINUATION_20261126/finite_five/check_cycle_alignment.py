"""Exact 5-cycle alignment bound for the five-output equality channel, using 4**5 cases."""

from collections import Counter
from itertools import combinations, product


EDGES = tuple(combinations(range(5),2))


def records():
    for y in product((-1,1),repeat=5):
        b=tuple((y[i]-y[(i+1)%5])//2 for i in range(5))
        pairs=tuple((i,j) for i in range(5) for j in range(5)
                    if i!=j and b[i]==max(b) and b[j]==min(b))
        yield y,b,pairs


def incidence(edge,pair):
    i,j=pair
    return int(i in edge)-int(j in edge)


def upper_table(y,pair):
    return tuple(tuple(incidence(e,pair)*bit for bit in y) for e in EDGES)


def add(*tables):
    return tuple(tuple(map(sum,zip(*rows))) for rows in zip(*tables))


def verify():
    info=list(records())
    for left,right,tail,head,scale in ((0,1,0,2,4),(0,2,0,3,6)):
        for shift in range(5):
            e=((left+shift)%5,(right+shift)%5)
            lo=sum(min(y[(tail+shift)%5]*incidence(e,pair) for pair in pairs)
                   for y,b,pairs in info)
            hi=sum(max(y[(head+shift)%5]*incidence(e,pair) for pair in pairs)
                   for y,b,pairs in info)
            assert (lo,hi)==(scale,-scale)
    # Core-only split arrows on opposite words change overall sign; the maximizing
    # aligned response on the opposite representative may reverse its chosen pair.
    base=[]
    free=[]
    for y,b,pairs in info:
        if y[0]!=1 or not any(b):
            continue
        if len(pairs)==1:
            base.append(upper_table(y,pairs[0]))
        else:
            assert len(pairs)==4
            free.append(tuple(upper_table(y,pair) for pair in pairs))
    assert (len(base),len(free))==(10,5)
    forced=add(*base)
    counts=Counter()
    for tables in product(*free):
        terms=add(forced,*tables)
        counts[sum(max(term)-min(term) for term in terms)]+=1
    assert sum(counts.values())==1024
    assert counts==Counter({120:1,124:20,126:10,128:130,130:100,132:315,
                           134:210,136:195,138:40,140:3})
    print("Outside endpoint margins 4 and 6 in 32 signs.")
    print("1024 aligned resolutions; maximum split coefficient 140/32 = 35/8.")


if __name__=="__main__":
    verify()
