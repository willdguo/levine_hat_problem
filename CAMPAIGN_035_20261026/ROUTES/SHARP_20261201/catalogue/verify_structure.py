"""Integer verification of the mixed-word triangle lemma on all 48 boundary records."""
from collections import Counter
from itertools import product
from fractions import Fraction
from verify_boundary import bank, physical, CHARS, EXTERIORS

Z = {0,3,5,6}
normals = set(range(1,16)) - {7,8,15}
weights = [sum(j in EXTERIORS[a-1] for a in normals) for j in range(15)]
for record in bank()[:48]:
    edges, n = physical(record["record"])
    fibers = {}
    for v,e in enumerate(edges,1):
        fibers.setdefault(tuple(sorted(e)),set()).add(v)
    repeated = [e for e,f in fibers.items() if len(f)==4]
    heads = sorted({i for e in repeated for i in e})
    assert len(repeated)==3 and len(heads)==3
    assert sorted(map(len,fibers.values()))==[1,1,1,4,4,4]
    assert set.union(*(fibers[e] for e in repeated))==set(range(1,16))-Z
    assert all({u^min(fibers[e]) for u in fibers[e]}==Z for e in repeated)
    total = 0
    ideal = [0]*15
    for x in product((-1,1),repeat=n):
        cut = [(x[i]-x[j])//2 for i,j in edges]
        score = [sum(w*z*s for w,z,s in zip(weights,cut,ch)) for ch in CHARS]
        total += max(score)
        a,b,c = (x[i] for i in heads)
        if a==b==c:
            continue
        r = 0 if a>c else 7 if b>a else 8
        assert score[r]>=max(score[:r]+score[r+1:])+16
        for j in range(15):
            ideal[j] += cut[j]*CHARS[r][j]
    assert Fraction(total,len(normals)*(1<<n))==Fraction(155,48)
    assert all(ideal[j]==(1<<(n-1)) for j in range(15) if j+1 not in Z)
edges,n=physical(bank()[50]["record"])
assert n==5 and sorted(Counter(tuple(sorted(e)) for e in edges).values())==[1]*5+[2]*5
print("48 triangle supports, mixed gaps and ideal scores verified; one K5.")

# The only rank-nine quotient that survives the radius-three screen.
D = [sum((s<0)<<j for j,s in enumerate(ch)) for ch in CHARS]
def mask(labels):
    return sum(1<<(v-1) for v in labels)
pivot = mask((1,2,4,8))
line1, line2 = mask((1,2,3)), mask((1,4,5))
hist = Counter()
for x in range(1<<15):
    if x&pivot or (x&line1).bit_count()%2 or (x&line2).bit_count()%2:
        continue
    hist[min((x^d).bit_count() for d in D)] += 1
assert [hist[w] for w in range(7)]==[1,10,47,144,203,102,5] and sum(hist.values())==512
assert sum(w*n for w,n in hist.items())==1888
print("Unique rank-nine candidate has quotient leader mean 59/16.")
