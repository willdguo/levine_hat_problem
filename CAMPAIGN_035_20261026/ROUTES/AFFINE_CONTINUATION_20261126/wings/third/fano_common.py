"""Local lifts of shared, five-coordinate Fano moments on a native kernel group."""
from fractions import Fraction as F


def augment(system,source_rows,m,n,t,upper,localizer,aux_builder):
    import numpy as np
    from r26_conditional_verify import lower_integer
    g,b,blocks,*rest=system
    width=blocks[0].shape[1];caps=(F(1),2*(4+n),2*(5-m/2),2*(5-m/2),2*(5-m/2))
    unique=set()
    for x,y,r in aux_builder.reduced_rows(source_rows):
        for local in localizer.localize(x,r,m,n,t,upper):
            local[14]=local[15]=F(0)
            coeff=tuple(lower_integer(v) for v in local)
            latent=tuple(lower_integer(price*cap) for price,cap in zip(y,caps))
            unique.add((coeff,latent))
    if not unique:return system
    addition=np.zeros((len(unique),width),dtype=blocks[0].dtype)
    for j,(coeff,latent) in enumerate(sorted(unique)):
        addition[j,:20]=coeff;addition[j,-5:]=latent
    return g,b,[np.vstack((block,addition)) for block in blocks],*rest
