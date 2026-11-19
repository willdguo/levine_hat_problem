"""Keep the affine exterior density symbolic in the fixed-line master."""
from fractions import Fraction as F
from math import comb

from r27_dense_sparse_transfer import D,W,OBJECTIVE,LIMITS


def append_rows(rows,rhs,m,w,v):
    p,q=F(2*w,W),F(2*v,W)
    def constraint(row,slope,intercept):
        # row*x <= intercept+slope*p, E j=2p.
        row[15]-=slope/2
        row[16]-=slope
        rows.append(row);rhs.append(intercept)
    row=[0]*23
    for j in range(5):row[j]=j
    constraint(row.copy(),F(7,2),0)
    constraint([-v for v in row],F(-7,2),0)
    for j,scale in ((2,F(21,4)),(3,F(7,2))):
        row=[0]*23
        for k in range(5):row[k]=comb(k,j) if k>=j else 0
        # The factorial moments are 21(p/2)^2 and 28(p/2)^3.
        slope=scale*(q**j-p**j)/(q-p) if p<q else 0
        constraint(row.copy(),slope,scale*p**j-slope*p)
        for x in {p,q,(p+q)/2}:
            derivative=scale*j*x**(j-1)
            constraint([-v for v in row],-derivative,derivative*x-scale*x**j)
    # The signed high-only comparison: H_F=(7/2)H_C.
    tt=F(3*m,2*D)-1
    row=[0]*23;row[5:9]=[-1]*4
    constraint(row,-F(7,2)*tt,F(7,4)*tt)


def objective(m,n,w,v):
    midpoint=F(m+n,2*D)
    tt=3*midpoint/2-1
    result=list(OBJECTIVE)
    result[15]=-F(7,4)*tt
    result[16]=-F(7,2)*tt
    err=F(n-m,2*D)*max(abs(F(-1,2)+F(3*i,2*W)) for i in (w,v))
    return result,1-midpoint/2+err


def proves(rows,rhs,weights,m,n,w,v,target):
    z={int(i):F(val) for i,val in weights.items()}
    assert all(0<=i<len(rows)and val>=0 for i,val in z.items())
    loss,gain=objective(m,n,w,v)
    lower=-sum(val*rhs[i] for i,val in z.items())
    for k,val in enumerate(loss):
        residual=val+sum(mul*rows[i][k] for i,mul in z.items())
        lower+=min(0,residual)*LIMITS[k]
    return gain-lower/7<=target
