"""Conditional four-high support with one variable for the six exceptional flags."""
from fractions import Fraction as F

import numpy as np

import r26_conditional_verify as base
import r26_dense_four_central as central


def blocks(data,m,n,local,deficits,width,described=None):
    ordinary = central.ordinary_cap(m,n)
    critical = central.critical_cap(m,n)
    umin = F(1,2)+m/4
    cuts = (2*ordinary-umin,2*critical-umin)
    if described is None:
        described = base.mode_matrices(data,m,n,local,deficits,width,described=True,extra_knots=cuts)
    output = []
    for lo,hi,tag,main in described:
        matrix = np.pad(main,((0,0),(0,1)))
        rows = []
        def add(coefficients):
            row = [0]*21
            for j,x in coefficients:
                row[j] = base.lower_integer(x)
            rows.append(row)
        add([(20,1),(4,-1)])
        if lo>=cuts[0]:
            # On the six flags the z=0 fixed-tilt comparison also applies
            # below their own clipping threshold.
            bad_upper = F(1,2)+n/6
            if lo>=cuts[1]:
                bad_upper = min(bad_upper,critical)
            elementary = min(F(1,2)*(1+x/2) for x in (m,n))
            add([(4,elementary-ordinary),(9,-F(1,6)),(19,-F(1,8)),(20,ordinary-bad_upper)])
        output.append((tag,np.vstack((matrix,*rows))))
    return output


def system(raw,marks,outer_data,data,m,n,p,q,target,width,missing=F(0)):
    j=int(m*base.GRID);k=int(n*base.GRID)
    assert m==F(j,base.GRID) and n==F(k,base.GRID)
    local,deficits = base.global_lp.build_local(raw,marks,j,k)
    modes = blocks(data,m,n,local,deficits,width)
    rows,rhs=base.global_lp.system(m,n,p,q,local,deficits,base.outer.bounds(outer_data,m,n,p,q))
    base.high_mean_rows(rows,rhs,m,n,local)
    cap=min(F(6,7),central.critical_probability(m,n,p,target))
    return base.make_system(rows,rhs,modes,base.common_rows(m,n,p,q,target,high_only=True),
                            fourier=(m,n),rare=(cap,missing))
