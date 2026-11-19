"""Common clipped high-score prices on the outside of a selected two-high line."""
from fractions import Fraction as F
from itertools import product

from r27_dense_sparse_transfer import D, W


def append_rows(rows,rhs,bounds,m,n,a,b,w,v,ul,ur,target,eta,*,compact=False,variable_density=False):
    """bounds[j,t] lower-bounds the true j-conditioned tH'+L' pointwise."""
    assert F(0)<=eta<=F(1,2) and 2*m*m>=D*D
    lo,hi=F(m,D),F(n,D)
    p,q=F(2*w,W),F(2*v,W)
    weight=1-eta
    # For the same true U, B=A-eta*U. Keep their shared slope in 2B-kU.
    min_u,max_u=F(ul,D),F(ur,D)
    cross=2*F(a,D)-(1+eta)*max_u
    epsmax=min((3*lo/2-1)/2,F(1,4)-hi/8,lo*lo-F(1,2))
    if epsmax<=0:return
    candidates={F(z,200) for z in (2,4,6,8,10,12)}
    candidates.update((epsmax,min_u/2))
    if q<1:candidates.add(2*(target-F(5,8))/(1-q))
    if compact:
        candidates={F(1,50),F(1,25),min_u/2}
    epsilons=sorted(e for e in candidates if 0<e<=epsmax)
    if not epsilons:return
    first=max(value for (j,t),value in bounds.items() if j==0)
    byj=[sorted((t,value) for (k,t),value in bounds.items() if k==j and t in (F(3,8),F(1,2),F(3,4),F(1))) for j in (1,2)]
    assert all(byj)
    low=(p-F(1,2))*(3*lo/2-1)
    chords=[]
    for eps in epsilons:
        required=low+min((1-q)*eps,2*(target-F(5,8)))
        for lam in ((F(1),) if compact else (F(1,2),F(1),2*weight-F(3,8))):
            options=[]
            for j,listj in enumerate(byj,start=1):
                priced=[]
                for t,value in listj:
                    if compact and t>F(1,2):continue
                    if j==1:
                        inc=cross-max(lam,2*weight-t)*eps
                    else:
                        inc=cross+t*min_u-max(lam,2*weight)*eps
                        if 2*eps>min_u:
                            # Both high deficits below eps. Their sum is
                            # in [U,2 eps]; the ordinary weighted price
                            # and the two crossed low constraints both apply.
                            coeff=t+lam-weight
                            both=max(value+lam*(min_u-2*eps),
                                     cross+min(coeff*min_u,coeff*2*eps)-2*lam*eps)
                            for (count,cost),floor in bounds.items():
                                if count==2:
                                    gap=t+lam-cost
                                    both=max(both,floor+min(gap*min_u,gap*2*eps)-2*lam*eps)
                            inc=min(inc,both)
                    priced.append((t,min(value,inc)))
                options.append(priced)
            for (t1,b1),(t2,b2) in product(*options):
                row=[0]*23
                row[14:17]=[first,b1,b2]
                row[18],row[19]=-t1,-t2
                row[20:23]=[-1]*3
                for i in range(5,9):
                    row[i]=-4*lam/7
                plain=row.copy()
                if variable_density:
                    lhs=min((1-p)*eps,2*(target-F(5,8)))
                    lb=min((1-q)*eps,2*(target-F(5,8)))
                    delta=(lb-lhs)/(q-p) if q>p else 0
                    tt=3*lo/2-1
                    slope=tt+delta
                    row[15]+=lam*slope
                    row[16]+=2*lam*slope
                    cap=-2*lam*(-tt/2+lhs-delta*p)
                else:
                    cap=-2*lam*required
                rows.append(row);rhs.append(cap)
                increment=(1-q)*eps
                second=2*(target-F(5,8))
                if increment>second>0:
                    beta=second/increment
                    improved=plain.copy()
                    for i in range(5,9):
                        improved[i]=-4*lam*beta/7
                    if variable_density:
                        slope=beta*(3*lo/2-1)
                        improved[15]+=lam*slope
                        improved[16]+=2*lam*slope
                        cap=-2*lam*(second-slope/2)
                    else:
                        cap=-2*lam*(beta*low+second)
                    chords.append((improved,cap))
    for row,cap in chords:
        rows.append(row);rhs.append(cap)
