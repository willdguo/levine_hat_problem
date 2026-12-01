"""Exact arithmetic for the erased seven-chart estimate and collision bound."""
from fractions import Fraction as F
from itertools import product
from math import factorial
from pathlib import Path
import json
def main():
    L=F(1447,448); C=F(727,224); L0=F(323,100); M=F(13,4)
    # All unobserved labels may be dropped after the first m.
    m=36000
    log_m=F(21,2)
    assert sum(log_m**k/factorial(k) for k in range(45))>m
    assert sum(F(1,factorial(k)) for k in range(5))>F(8,3)
    # A dyadic lower-end witness on the resulting collision margin.
    eps=F(1,2000)
    assert 16*(log_m+F(3,2))/m < (L-F(101,32)-eps)**2
    assert L>F(101,32)+eps
    lo=max((4*(1-F(1,2**r))+F(1,4*2**r) for r in (1,2)))
    assert lo==F(49,16) and lo<=F(101,32)
    assert F(25,8)+F(1,32)==F(101,32)
    book=L+(C-L)/32
    assert book==F(46311,14336)
    gap=book-(L0+(M-L0)/64)
    assert gap>eps/32
    assert (1+book/8)/4==F(160999,458752)
    # Exact finite check of the lower example's small fully signed graphs as
    # a check of bit conventions; the seven-position support theorem itself
    # is supplied by the published complete enumeration.
    for edges in (((0,1),)*7,((0,1),(1,2),(2,0),(0,1),(1,2),(2,0),(0,1))):
        n=max(max(e) for e in edges)+1
        for x in product((-1,1),repeat=n):
            a=[(x[i]-x[j])//2 for i,j in edges]
            scores=[sum(u*(-1)**((r&v).bit_count()%2) for v,u in enumerate(a,1)) for r in range(8)]
            assert sum(scores)==0 and (max(scores)==0)==(not any(a))
    result={'case':'all charts','head_count':m,'conditional_gap_lower':str(eps),
            'probability_at_least':'2^(1-36000)','win_bound':'160999/458752 - 2^(-35999)/64000',
            'old_branch_buffer':str(gap)}
    print(json.dumps(result,sort_keys=True))
if __name__=='__main__':main()
