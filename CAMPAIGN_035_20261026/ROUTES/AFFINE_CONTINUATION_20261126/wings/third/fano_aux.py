"""Embed complete Fano/maximum-line rows in the native kernel-group LP."""
from fractions import Fraction as F


def eliminate_equalities(native_row,line_row,rhs):
    """Express three count masses and nine line deficits using five free moments."""
    assert len(native_row)==20 and len(line_row)==12
    x=list(map(F,native_row))
    a0,a1,a2,_,h1,h2,k0,k1,k2,l0,l1,_=map(F,line_row)
    for j in range(5):
        x[j]+=(a1-a0)*F(j,2)
        x[15+j]+=h1/2
        x[5+j]+=2*k1/3
        x[10+j]+=l1/2
    free=(a0-2*a1+a2,h2-h1,k0-k1,k2-k1,l0-l1)
    return tuple(x),free,F(rhs)-a0


def reduced_rows(rows):
    constraints=list(rows)
    # These original coordinates are eliminated; impose their nonnegativity.
    for j in (0,1,4,7,10):
        row=[0]*12;row[j]=-1;constraints.append(([0]*20,row,0))
    result=[]
    for x,y,b in constraints:
        rx,ry,rb=eliminate_equalities(x,y,b)
        if any(rx) or any(ry) or rb<0:result.append((rx,ry,rb))
    return tuple(sorted(set(result)))


def augment(system,rows,m,n):
    """Add exactly projected Fano constraints and five auxiliary columns per group."""
    import numpy as np
    from r26_conditional_verify import lower_integer,upper_integer
    g,b,blocks,tags,(cross,limits),aux=system
    assert F(3,4)<=m<=n<=1
    caps=[F(1),2*(4+n),2*(5-m/2),2*(5-m/2),2*(5-m/2)]
    fs=reduced_rows(rows)
    width=blocks[0].shape[1]
    priced=np.zeros((len(fs),width+5),dtype=np.int64)
    for i,(x,y,rhs) in enumerate(fs):
        priced[i,:20]=[lower_integer(a) for a in x]
        priced[i,-5:]=[lower_integer(a*c) for a,c in zip(y,caps)]
    bounds=np.asarray([upper_integer(r) for x,y,r in fs],dtype=limits.dtype)
    # The five auxiliary entries assigned to a group are at most the group's mass.
    local=np.zeros((5,width+5),dtype=np.int64)
    local[:,:5]=-lower_integer(1)
    for i in range(5):local[i,width+i]=lower_integer(1)
    out=[];shared=[]
    for block,old in zip(blocks,cross):
        assert block.shape[1]==old.shape[1]==width
        out.append(np.vstack((np.pad(block,((0,0),(0,5))),local)))
        shared.append(np.vstack((np.pad(old,((0,0),(0,5))),priced)))
    assert len(out)==len(blocks)==len(tags)
    return g,b,out,tags,(shared,np.r_[limits,bounds]),aux+5
