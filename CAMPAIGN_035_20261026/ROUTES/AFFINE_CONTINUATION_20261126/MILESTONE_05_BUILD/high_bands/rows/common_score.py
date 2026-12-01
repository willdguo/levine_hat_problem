"""Rational common-exterior rows for the orientation-reduced score window."""
from fractions import Fraction as F
from functools import lru_cache


def augment(system,m,n,t,eps,localizer):
    import numpy as np
    from r26_conditional_verify import COEFFICIENT,lower_integer
    g,limits,blocks,*rest=system
    S0=t+eps
    assert F(5,8)<t<S0 and F(3,4)<=m<=n<=1
    used=set()
    for row,rhs in zip(g,limits):
        head=list(map(int,row))
        # The row has been rounded outward already; use its exact units.
        v=F(int(rhs),COEFFICIENT)-F(head[20],COEFFICIENT)*(t if head[20]>=0 else S0)
        v-=sum(F(j,COEFFICIENT) for j in head[21:] if j<0)
        key=tuple(head[:20]),v
        if key in used:continue
        used.add(key)
    local=set()
    for head,v in used:
        x=[F(j,COEFFICIENT) for j in head]
        for row in localizer.localize(x,v,m,n,t,S0):
            row[14]=row[15]=F(0)
            integers=tuple(lower_integer(a) for a in row)
            if any(z>0 for z in integers):local.add(integers)
    if not local:return system
    extra=np.asarray(sorted(local),dtype=blocks[0].dtype)
    return (g,limits,[np.vstack((b,np.pad(extra,((0,0),(0,b.shape[1]-20))))) for b in blocks],*rest)
