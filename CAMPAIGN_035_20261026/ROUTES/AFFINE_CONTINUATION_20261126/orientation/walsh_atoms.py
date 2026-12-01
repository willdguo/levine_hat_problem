"""Sharp mean-absolute-value cap for a nonnegative Walsh spectrum, uniform extreme weights."""
from itertools import combinations
from fractions import Fraction as F
import json
from pathlib import Path

def subspaces(n):
    # Canonical reduced row echelon form over F2, with low bit scanned first.
    for k in range(n+1):
        for pivots in combinations(range(n),k):
            free=[(row,j) for row,i in enumerate(pivots) for j in range(i+1,n) if j not in pivots]
            for choices in range(1<<len(free)):
                basis=[1<<i for i in pivots]
                for bit,(row,col) in enumerate(free):
                    if choices >> bit & 1:
                        basis[row] |= 1<<col
                yield basis

def solve(n):
    best=F(0); witness=None;count=0;distinct=0
    samples=[abs(n-2*v.bit_count()) for v in range(1<<n)]
    for basis in subspaces(n):
        count+=1
        # The charts may have a constant character, but no two identical columns.
        cols={sum(((b>>j)&1)<<i for i,b in enumerate(basis)) for j in range(n)}
        if len(cols)!=n:continue
        distinct+=1
        span=[0]
        for b in basis:
            span=span+[u^b for u in span]
        value=F(sum(samples[u] for u in span),len(span)*n)
        if value>best:best=value;witness=basis
    return dict(atom_cap=str(F(1,n)), bound=str(best), subspaces=count, distinct=distinct,
                extremal_basis=witness)
if __name__=='__main__':
    rows=[solve(n) for n in range(2,8)]
    (Path(__file__).parent/'walsh_atom_bounds.json').write_text(json.dumps(rows,indent=2)+'\n')
    for row in rows:print(row['atom_cap'],row['bound'],row['subspaces'])
