"""Density-aware lexicographic bounds expressed in native count moments."""
from fractions import Fraction as F
from math import comb


def scale(lo,hi):
    if lo<=0:return None
    bit=F(1)
    while bit>lo:bit/=2
    return bit if hi<=2*bit else None


def choose(k,j):return comb(k,j) if 0<=j<=k else 0


def cubic_leading(lo,hi,lex):
    """Produce cubic polynomial majorants of H4 on the entire interval."""
    intercept=F(0);slope=F(0);quadratic=F(0);head=F(0)
    while True:
        bit=scale(lo-head,hi-head)
        if bit is None:break
        head+=bit
        intercept+=bit**3+6*bit*head**2;slope-=12*bit*head;quadratic+=6*bit
        yield (intercept-head**3,slope+3*head**2,quadratic-3*head,F(1))
        yield (intercept+lex.four(lex.dyadic_above(hi-head)),slope,quadratic,F(0))


def augment(system,m,n,p,q,lex):
    import numpy as np
    from r26_conditional_verify import lower_integer,upper_integer
    g,b,*rest=system
    rows=[];rhs=[]
    def add(entries,cap=0):
        row=[F(0)]*g.shape[1]
        for i,x in entries:row[i]+=x
        rows.append([lower_integer(x) for x in row]);rhs.append(upper_integer(cap))
    for want_high,lo,hi in ((True,p,q),(False,1-q,1-p)):
        for coeff in cubic_leading(lo,hi,lex):
            entries=[(4 if want_high else 0,F(1))]
            for k in range(5):
                K=k if want_high else 4-k
                ub=sum(coeff[j]*F(choose(K,j),comb(4,j)) for j in range(4))
                entries.append((k,-ub))
            add(entries)
        bit=scale(lo,hi)
        if bit is None:continue
        for mark_high,start,weight_cap in ((True,15,4+n),(False,10,5-m/2)):
            entries=[];complement=[]
            for k in range(5):
                multiplicity=k if mark_high else 4-k
                if multiplicity==0:continue
                j=k-int(mark_high) if want_high else (4-k)-int(not mark_high)
                assert 0<=j<=3
                coeff=F(j==3) - (4*bit**2-2*bit*j+choose(j,2))
                entries.append((start+k,coeff));complement.extend(((k,weight_cap*multiplicity*coeff),(start+k,-coeff)))
            add(entries);add(complement)
    if not rows:return system
    return np.vstack((g,np.asarray(rows,dtype=g.dtype))),np.r_[b,np.asarray(rhs,dtype=b.dtype)],*rest
