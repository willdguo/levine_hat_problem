"""Rooted comparisons for per-square unsigned high losses and oriented penalties."""
from fractions import Fraction as F


def augment(system,detail,m,n,p,q,lex,dm):
    if detail==25:return system
    assert detail in (36,40,41)
    import numpy as np
    from r26_conditional_verify import lower_integer
    g,b,blocks,tags,(prev,limits),aux=system
    width=blocks[0].shape[1]
    # Four unsigned deficit totals X/2 occur just before the charge_failed_squares,
    # component-charge and (optionally) superhigh additions of 1, 5, 11 columns.
    start=width-10-(11 if detail in (40,41) else 0)
    max_raw=3*n/2-1
    rows=[]
    for color,lo,hi in ((True,p,q),(False,1-q,1-p)):
        spec=[[F(k==(4 if color else 1))-lex.rooted(lex.dyadic_above(hi)) for k in range(1,5)]]
        a=dm.scale(lo,hi)
        if a is not None:
            s=[]
            for k in range(1,5):
                j=k-1 if color else 4-k
                s.append(F(j==3)-4*a*a+2*a*j-dm.choose(j,2))
            spec.append(s)
        for coefficients in spec:
            for gap,complement in ((False,False),(False,True),(True,False),(True,True)):
                cap=F(4) if gap else max_raw
                flag=-1 if complement else 1
                row=[F(0)]*width
                for k,c in enumerate(coefficients,1):
                    if complement:row[k]+=cap*k*c
                    row[start+k-1]+=flag*c*(-2 if gap else 2)
                    if gap:row[15+k]+=flag*c
                rows.append([lower_integer(v) for v in row])
    extra=np.asarray(rows,dtype=blocks[0].dtype)
    return g,b,blocks,tags,([np.vstack((z,extra)) for z in prev],np.r_[limits,np.zeros(len(extra),dtype=limits.dtype)]),aux
