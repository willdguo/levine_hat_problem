"""Test which eight-state maxima can be realized by physical edge incidence forms."""
from fractions import Fraction
from itertools import combinations
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[1]))
import check_eight

def family(rank):
    result = set()
    for basis in combinations(range(1, 1<<rank),rank):
        span={0}
        for v in basis: span |= {u^v for u in span}
        if len(span)!=1<<rank:continue
        vertices=(0,)+basis
        result.add(sum(1<<(i^j) for i,j in combinations(vertices,2)))
    return result

def physical_set(gens,rank):
    columns = {sum(((g>>i)&1)<<j for j,g in enumerate(gens)) for i in range(8)}
    return sum(1<<x for x in columns if x)

def run():
    # At ranks outside 3 and 4 the already verified uniform bound is < 25/64.
    # Cache graphical tests by the distinct columns (up to duplicate forms).
    floor=Fraction(25,64)
    tri=[240,204,60]
    point=[[max((x&a).bit_count() for a in opts) for x in range(256)]
           for opts in [tri+[85,170],[255^a for a in tri]+[85,170]]]
    for rank in (3,4):
        graphs=family(rank)
        hi=[0,0];count=[0,0]; hiwords=[None,None]; tested={}; eligible=0
        for gs in check_eight.subspace_generators(8,rank):
            words=[0]
            for g in gs:words += [w^g for w in words]
            val=[sum(z[x] for x in words) for z in point]
            if max(val)*64<25*(8<<rank):continue
            mask=physical_set(gs,rank)
            if mask not in tested:tested[mask]=any(mask & ~s == 0 for s in graphs)
            if not tested[mask]:continue
            eligible+=1
            for parity,w in enumerate(val):
                if w>hi[parity]:hi[parity]=w;count[parity]=1;hiwords[parity]=list(gs)
                elif w==hi[parity]:count[parity]+=1
        print(dict(rank=rank,graphical_top_codes=eligible,maxima=hi,counts=count,examples=hiwords,denominator=8<<rank))
if __name__=='__main__':run()
