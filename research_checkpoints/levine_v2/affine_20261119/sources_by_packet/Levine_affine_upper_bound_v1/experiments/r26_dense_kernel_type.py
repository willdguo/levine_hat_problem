"""Canonical syndrome of a seven-position kernel restriction with a marked anchor."""

from functools import lru_cache

from r24_flat_verify import lift, span


NONBASIS = (3,5,6,7)
WALSH = [sum(((u&v).bit_count()%2) << (v-1) for v in range(1,8)) for u in range(8)]
WORDS = [sum(((s>>j)&1) << (v-1) for j,v in enumerate(NONBASIS)) for s in range(16)]
IDENTIFY = {w^d:i for i,w in enumerate(WORDS) for d in WALSH}


@lru_cache(None)
def canonical(members):
    marks=[]
    for b in range(2,8):
        for c in range(2,8):
            if c in (b,b^1):
                continue
            perm=span((1,b,c))
            syndromes={IDENTIFY[sum(((WORDS[s]>>(perm[v]-1))&1)<<(v-1) for v in range(1,8))]
                       for s in members}
            marks.append(sum(1<<s for s in syndromes))
    return min(marks)


@lru_cache(None)
def inner_type(basis,anchor,normal):
    points=[v for v in range(1,16) if (v&normal).bit_count()%2==0]
    b=next(v for v in points if v!=anchor)
    c=next(v for v in points if v not in (anchor,b,anchor^b))
    plane=span((anchor,b,c))
    members={IDENTIFY[sum(((lift(s)>>(plane[v]-1))&1)<<(v-1) for v in range(1,8))]
             for s in span(basis)}
    return canonical(tuple(sorted(members)))
