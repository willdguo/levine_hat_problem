"""Mode 19 on its proved coefficient range. Never constructs mode 25 or 36."""
from fractions import Fraction as F
from functools import lru_cache
from hashlib import sha256
import os
from pathlib import Path
import sys

HERE=Path(__file__).resolve().parent
OLD=HERE.parent/"stronger"
sys.path.insert(0,str(OLD))
import far_model as pinned
TARGET=F(157,250)
LEFT,RIGHT=9500,9520
SPARSE=F(313,500)


def setup(temp,profile_file):
    global refined,base,geometry,profiles,wing
    assert __debug__ and sha256(Path(pinned.__file__).read_bytes()).hexdigest()=="353aaafce2c07786331989e5d43db3d9f024f39d99e567e94ab506672269a97b"
    pinned.get_inputs(temp,profile_file)
    refined,base,geometry,profiles=pinned.refined,pinned.base,pinned.geometry,pinned.profile
    import r27_dense_highwing as wing
    assert wing.START==F(19,20) and wing.END==F(239,250)
    assert wing.START<=F(LEFT,10000)<F(RIGHT,10000)<=wing.END
    assert F(5,8)+(1-F(RIGHT,10000))/16==TARGET


@lru_cache(maxsize=4)
def context(l,r,width):
    assert LEFT<=l<r<=RIGHT and 0<width<=1 and (10000*width).denominator==1
    return refined.prepare(*profiles,F(l,10000),F(r,10000),width,19)


def matrix(l,r,p,q,width=F(1,250)):
    m,n=F(l,10000),F(r,10000)
    ctx=context(l,r,width)
    parts=refined.rows_at(ctx,profiles[2],m,n,p,q,TARGET)
    return refined.matrix(parts,m,n,p,q,TARGET)


def augment(pre,m,n,p,q,low=None,high=None):
    """Quarter-refund constraints in every inner group, optionally at low <= Y <= high."""
    import numpy as np
    t=TARGET
    c=2*t-F(5,4)
    U=F(3,2)-m/4-2*t
    eta=F(11,8)-m/8-2*t
    assert 0<=eta and 0<=c<=U and U-c==2*eta
    assert (low is None)==(high is None)
    v,w=(F(0),U) if low is None else (low,high)
    assert 0<=v<=w<=U
    g,b,blocks,*rest=pre
    def row(width,terms):
        a=[F(0)]*width
        for j,s in terms:a[j]+=s
        return np.asarray([base.lower_integer(s) for s in a],dtype=np.int64)
    global_rows=[];rhs=[]
    def glob(terms,bound):
        global_rows.append(row(g.shape[1],terms));rhs.append(base.upper_integer(bound))
    groupR=[(5+k,F(1,3)) for k in range(5)]
    totalL=[(10+k,F(1,4)) for k in range(5)]
    cost=groupR+totalL
    glob([(i,-z) for i,z in cost],-c);glob(cost,U)
    glob(groupR,w);glob([(i,-z) for i,z in groupR],-v)
    glob([(20,F(1))]+[(k,F(k,32)) for k in range(5)],F(27,32)-m/8)
    glob([(20,F(2))]+groupR+[(k,F(k,8)) for k in range(5)],1-m/2+F(9,8))
    glob([(20,F(1))]+[(k,-F(k,16)) for k in range(5)],F(501,1000))
    out=[]
    for blk in blocks:
        width=blk.shape[1];extra=[]
        def loc(terms):extra.append(row(width,terms))
        loc([(k,min(8*(1-z/2)-5+k*(3*z/2-1) for z in (m,n))) for k in range(5)]
            +[(5+k,-F(8,3)) for k in range(5)]+[(10+k,-F(2)) for k in range(5)]+[(15+k,-F(1)) for k in range(5)])
        loc([(k,min(k*z+(4-k)*(1-z)/2-F(5,2) for z in (m,n))) for k in range(5)]+[(15+k,-1) for k in range(5)])
        for k in range(5):loc([(k,3*max(F(0),v-eta)),(5+k,-1)])
        loc([(k,4*max(F(0),c-w)) for k in range(5)]+[(10+k,-1) for k in range(5)])
        loc([(k,-4*(U-v)) for k in range(5)]+[(10+k,1) for k in range(5)])
        lower=[(k,min((k-2)*(3*z/2-1) for z in (m,n))) for k in range(5)]
        neg=[(k,min(-(k-2)*(3*z/2-1) for z in (m,n))) for k in range(5)]
        loc(lower+[(15+k,-1) for k in range(5)])
        loc(neg+[(k,-8*eta) for k in range(5)]+[(15+k,1) for k in range(5)])
        loc(neg+[(k,-4*(U-v)) for k in range(5)]+[(15+k,1) for k in range(5)]+[(10+k,1) for k in range(5)])
        out.append(np.vstack((blk,extra)))
    return np.vstack((g,global_rows)),np.r_[b,rhs],out,*rest
