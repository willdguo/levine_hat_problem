"""Try to falsify the scalar conjecture alone, using exact lattice convolutions."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations_with_replacement, product
from pathlib import Path
import json
import random

def score(blocks):
    hist={0:1}
    for a,b in blocks:
        one=Counter(sum(s*t for s,t in zip(sign,(a,b,-a-b))) for sign in product((-1,1), repeat=3))
        nxt=Counter()
        for k,m in hist.items():
            for j,n in one.items():nxt[k+j]+=m*n
        hist=nxt
    total=sum(hist.values());zero=hist[0];absolute=sum(abs(k)*v for k,v in hist.items())
    variance=sum(2*(a*a+a*b+b*b) for a,b in blocks)
    return F(absolute**2,(total**2-zero**2)*variance)

base=[(a,b) for b in range(1,5) for a in range(b+1)]
best=F(0)
n=0
for k in (1,2,3):
    for blocks in combinations_with_replacement(base,k):
        v=score(blocks);n+=1
        if v>best:
            best,witness=v,blocks
rng=random.Random(11262026)
for k in (4,5,6):
    for _ in range(180):
        blocks=tuple(rng.choice(base) for _ in range(k))
        v=score(blocks);n+=1
        if v>best:best,witness=v,blocks
out=dict(cases=n, best=str(best), blocks=witness, above_candidate=best>F(32,45))
(Path(__file__).parent/'lattice_probe.json').write_text(json.dumps(out,indent=2)+'\n')
print(out)
