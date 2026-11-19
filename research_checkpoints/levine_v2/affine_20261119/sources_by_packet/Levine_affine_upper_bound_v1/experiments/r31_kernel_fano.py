"""Rooted Fano deficit comparisons for the direction of minimum kernel deficit."""
from fractions import Fraction as F
from math import ceil,floor
from pathlib import Path
import gzip
import json

import r27_dense_sparse_transfer as transfer
from r29_rooted_fano_deficits import rooted_rows
from r31_kernel_minimum import append_master


def matrices(P,m,n,den,p,q,u,v,l,r,target,*,a_lower=F(0),weighted_lower=None,beta=F(17,20)):
    """The actual unweighted minimum may also have an external lower bound."""
    assert F(1,2)<p<=q<=1 and 0<=u<=v and 0<=l<=r
    grid=transfer.D
    ml,nr=floor(F(m*grid,den)),ceil(F(n*grid,den))
    w0,w1=floor(p*transfer.W/2),ceil(q*transfer.W/2)
    lam=F(l,den); a0=max(a_lower,lam)
    fan=P.flags.source.old.fano(ml,nr)
    rows,rhs=transfer.comparisons(ml,nr,lam*grid,lam*grid,w0,w1,fan,None,
                                  high_only=True,target=target)
    if a0>lam:
        # General Fano populations use the true minimum over all two-high
        # lines. Only the nine-coordinate translate population is tied to
        # our selected direction, which need not realize that minimum.
        global_rows,global_rhs=transfer.comparisons(ml,nr,a0*grid,a0*grid,
                                  w0,w1,fan,None,high_only=True,target=target)
        for row,cap in zip(global_rows,global_rhs):
            if not any(row[14:]):
                rows.append(row)
                rhs.append(cap)
    append_master(P,rows,rhs,m,n,u,v,l,r,den)
    def add(data,cap=0):
        row=[0]*23
        for i,val in data.items():row[i]=val
        rows.append(row);rhs.append(cap)
    for j in range(5):add({j:3*lam,9+j:-1},-lam/2 if j==0 else 0)
    for j in range(3):add({14+j:2*lam,20+j:-1})
    add({9:-3,13:1})
    extra,caps=[],[]
    rooted_rows(extra,caps,p,q,a0-lam)
    for row,cap in zip(extra,caps):
        adjusted=list(row)
        for j in range(5):adjusted[j]-=3*lam*row[9+j]
        for j in range(3):adjusted[14+j]-=2*lam*row[20+j]
        rows.append(adjusted);rhs.append(cap+lam*row[9]/2)
    if weighted_lower is not None:
        assert 0<=beta<=1
        gamma=min(weighted_lower,1-F(n,den))
        # 2 D_H + 2 beta H'_1 >= 2 lambda + (Gamma-lambda) P_1.
        # L'_0 + L'_1 + L'_2 >= 2 D_H.
        add({15:gamma-lam,18:-2*beta,20:-1,21:-1,22:-1},-2*lam)
    return rows,rhs


def verify(P,m,n,den,p,q,target,tree,*,upper_A=None,a_lower=F(0)):
    """Check a rectangle with the specified tag-17 and optional deficit premises."""
    assert F(3,4)<=F(m,den)<=F(n,den)<=F(177,200) and F(1,2)<p<=q<=1
    ml,mr=F(m,den),F(n,den)
    K=max(4*(1-x/2+q*(3*x/2-1)/2-target) for x in (ml,mr))
    U=ceil(den*K/(2*p-1));L=ceil(den*(F(3,2)-ml/4-2*target))
    def visit(u,v,l,r,node):
        if node==['empty']:
            assert (upper_A is not None and F(u+l,den)>upper_A or
                    (2*p-1)*F(u,den)+2*F(l,den)>=K or
                    F(v+r,den)<a_lower)
            return 1
        if node[0]=='dual':
            rows,rhs=matrices(P,m,n,den,p,q,u,v,l,r,target,a_lower=a_lower)
            mi,no=floor(ml*transfer.D),ceil(mr*transfer.D)
            assert transfer.proves(rows,rhs,node[1],mi,no,ceil(q*transfer.W/2),target)
            return 1
        assert len(node)==3
        if node[0]=='u':
            assert v-u>=2
            mid=(u+v)//2
            return visit(u,mid,l,r,node[1])+visit(mid,v,l,r,node[2])
        assert node[0]=='l'and r-l>=2
        mid=(l+r)//2
        return visit(u,v,l,mid,node[1])+visit(u,v,mid,r,node[2])
    return visit(0,max(0,U),0,max(0,L),tree)


def verify_atlas(profiles=None,path=None):
    """Return proved rectangles under type 17 and A <= right endpoint minus 1/2."""
    from r31_kernel_minimum import Profiles
    if profiles is None:profiles=Profiles(low=True)
    source=Path(__file__).with_name('r31_kernel_fano_atlas.json.gz') if path is None else Path(path)
    with gzip.open(source,'rt') as file:
        records=json.load(file)
    verified=[]
    for label,tree in records.items():
        left,right,i,j,num,div,an,ad=map(int,label.split('_'))
        p,q,target,upper=F(i,256),F(j,256),F(num,div),F(an,ad)
        assert 7500<=left<right<=8850 and 128<i<j<=256 and upper==F(right,10000)-F(1,2)
        verify(profiles,left*100,right*100,1000000,p,q,target,tree,upper_A=upper)
        verified.append((left,right,p,q,target))
    return verified
