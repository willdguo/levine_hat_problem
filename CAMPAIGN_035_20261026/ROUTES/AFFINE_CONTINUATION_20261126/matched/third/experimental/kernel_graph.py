"""Global weighted graph moments with or without complementary deficit prices.

A cut is (kind,b,c,b2,c2,s,s2) with kind in {'direct','complement','joint'}.
All numerical values are exact rational numbers. The two s values specify
tangents to the true density squared; they do not change the physical budget.
"""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from math import comb


@lru_cache(None)
def graph_layout(width,detail):
    from r27_pair_graph_catalogue import SHAPES,features
    assert detail in (36,40,41)
    origin=width-5-(11 if detail in (40,41) else 0)-11
    first=origin-len(SHAPES)
    assert first>20
    shapes=[]
    for j,sh in enumerate(SHAPES):
        k,word=sh
        missing=[set(e) for e in features(k,word)[4]]
        disjoint=sum(not a.intersection(b) for a,b in combinations(missing,2))
        shapes.append((first+j,k,len(missing),disjoint))
    return origin,tuple(shapes)


def unweighted_poly(k,p,q,b,c,s):
    bc=b*c
    density_coeff=(s*k/2-s*s) if bc>=0 else ((p+q)*k/4-p*q)
    return -2*b*b*int(k==4)-2*bc*comb(k,2)+8*bc*density_coeff-2*c*c


def rational_row(width,detail,p,q,cap,kind,b,c,b2,c2,s,s2):
    p,q,cap,b,c,b2,c2,s,s2=map(F,(p,q,cap,b,c,b2,c2,s,s2))
    assert F(1,2)<=p<=q<=1 and cap>0 and kind in ('direct','complement','joint')
    tag,shapes=graph_layout(width,detail)
    out=[F(0)]*width
    def charge(x,y,z,complement,remove_y):
        for k in range(5):
            g=unweighted_poly(k,p,q,x,y,z)
            out[5+k]+=(-g if complement else g)
            if complement:out[k]+=3*cap*g
        for k in (2,3,4):
            price=2*y+int(k==4)*(2*x-int(remove_y))
            col=tag+2*(k-2)+1
            out[col]+=(-30 if complement else 30)*price
            if complement:
                for idx,j,missing,_ in shapes:
                    if j==k:out[idx]+=cap*missing*price
    if kind in ('direct','joint'):charge(b,c,s,False,kind=='direct')
    if kind in ('complement','joint'):charge(b2,c2,s2,True,kind=='complement')
    if kind=='joint':
        for idx,k,_,disjoint in shapes:out[idx]-=2*cap*disjoint
    return out


def augment(system,detail,m,n,p,q,cuts,*,normalized=False):
    import numpy as np
    from r26_conditional_verify import lower_integer
    from r27_pair_graph_moments import integer_row
    assert detail in (36,40,41)
    m,n,p,q=map(F,(m,n,p,q));assert F(3,4)<=m<=n<=1
    if not cuts:return system
    g,rhs,blocks,tags,(prev,limits),aux=system
    width=blocks[0].shape[1]
    tag,shapes=graph_layout(width,detail)
    for k in [2,3,4]:
        mass={k:-1,**{idx:1 for idx,j,_,_ in shapes if j==k}}
        check=[integer_row(width,mass),integer_row(width,{i:-v for i,v in mass.items()}),
               integer_row(width,{tag+5+k:2,15+k:-1})]
        assert all(any(np.array_equal(row,z) for row in block) for block in blocks for z in check)
    cap=(3-m) if normalized else (5-m/2)
    rows={tuple(lower_integer(u) for u in rational_row(width,detail,p,q,cap,*cut)) for cut in cuts}
    ext=np.asarray(sorted(rows),dtype=blocks[0].dtype)
    return g,rhs,blocks,tags,([np.vstack((r,ext)) for r in prev],np.r_[limits,np.zeros(len(ext),dtype=limits.dtype)]),aux


def separate(groups,detail,m,n,p,q,*,normalized=False,denominator=2048):
    """Return the best rational cut in each of the direct/complement/joint tests.

    groups consists of floating local primal vectors. All ranks, prices and
    diagnostics here concern proposal choice only; the native verifier decides.
    """
    import numpy as np
    v=np.asarray(groups,dtype=float).sum(axis=0);width=len(v);tag,sh=graph_layout(width,detail)
    m,n,p,q=map(F,(m,n,p,q));cap=3-m if normalized else 5-m/2
    theta=min(float(q),max(float(p),sum(k*v[k]/4 for k in range(5))))
    tangent=F(round(theta*denominator),denominator)
    R=np.array(v[5:10]);J=float(np.array([comb(k,2) for k in range(5)])@R)-4*theta**2*sum(R)
    X=sum(30*v[tag+2*(k-2)+1] for k in (2,3,4));Y=30*v[tag+5]
    total=(2*sum(R),J,2*R[4],X,Y)
    f=sum(v[idx]*miss for idx,k,miss,opp in sh)
    f4=sum(v[idx]*miss for idx,k,miss,opp in sh if k==4)
    unit=(6.,sum(comb(k,2)*v[k] for k in range(5)),6*v[4],f,f4)
    complement=tuple(float(cap)*a-b for a,b in zip(unit,total))
    def prices(moment):
        N,B,C,X,Y=moment
        points=[(0.,0.),(1.,0.),(0.,1.),(-4.,-2.),(-4.,2.),(4.,-2.),(4.,2.)]
        determinant=N*C-B*B
        if abs(determinant)>1e-12:points.append(((N*Y-B*X)/determinant,(C*X-B*Y)/determinant))
        for b in (-4.,0.,1.,4.):
            if abs(N)>1.e-11:points.append((b,(X-b*B)/N))
        for c in (-2.,0.,2.):
            if abs(C)>1.e-11:points.append(((Y-c*B)/C,c))
        vals={(F(round(np.clip(b,-4,4)*denominator),denominator),F(round(np.clip(c,-2,2)*denominator),denominator)) for b,c in points}
        def gain(z):
            b,c=map(float,z)
            return 2*b*Y+2*c*X-b*b*C-2*b*c*B-c*c*N
        return sorted(vals,key=gain,reverse=True)[:5]
    direct=prices(total);other=prices(complement)
    candidates=[('direct',b,c,0,0,tangent,tangent) for b,c in direct]
    candidates.extend(('complement',0,0,b,c,tangent,tangent) for b,c in other)
    candidates.extend(('joint',b,c,bb,cc,tangent,tangent) for b,c in direct for bb,cc in other)
    best={}
    for cut in candidates:
        coefficients=rational_row(width,detail,p,q,cap,*cut)
        value=sum(float(a)*x for a,x in zip(coefficients,v))
        if cut[0] not in best or value>best[cut[0]][0]:best[cut[0]]=(value,cut)
    return best


def endpoint_row(width,detail,n,relation,kind,b,c,b2=0,c2=0):
    """Global row for raw endpoint charges and their complement on present/missing pairs."""
    from r27_pair_graph_catalogue import SHAPES,features
    n,b,c,b2,c2=map(F,(n,b,c,b2,c2))
    assert F(3,4)<=n<=1 and relation in ('missing','present') and kind in ('direct','complement','joint')
    denom=3*n/2-1
    tag,shapes=graph_layout(width,detail)
    out=[F(0)]*width
    def add(x,y,complement,remove_y):
        for k in range(5):
            out[k]+=-6*x*x*int(k==4)-2*x*y*comb(k,2)-6*y*y
        for k in (2,3,4):
            t=2*y+int(k==4)*(2*x-int(remove_y))
            # X_k is twice the saved raw-high column.
            loss=tag+2*(k-2);raw=tag+5+k
            sign=(-1 if complement else 1)
            if relation=='missing':out[loss]+=sign*30*t/denom
            else:
                out[loss]-=sign*30*t/denom
                out[raw]+=sign*(k-1)*t/denom
            if complement:
                for idx,j,missing,_ in shapes:
                    if j==k:out[idx]+=t*(missing if relation=='missing' else comb(k,2)-missing)
    if kind in ('direct','joint'):add(b,c,False,kind=='direct')
    if kind in ('complement','joint'):add(b2,c2,True,kind=='complement')
    if kind=='joint':
        for (idx,k,_,abs_disjoint),(j,word) in zip(shapes,SHAPES):
            assert k==j
            out[idx]-=2*(abs_disjoint if relation=='missing' else features(k,word)[1])
    return out


def append_endpoint(system,detail,n,cuts):
    import numpy as np
    from r26_conditional_verify import lower_integer
    assert detail in (36,40,41)
    if not cuts:return system
    g,rhs,blocks,tags,(prior,limits),aux=system
    width=blocks[0].shape[1]
    rows={tuple(lower_integer(x) for x in endpoint_row(width,detail,n,*c)) for c in cuts}
    table=np.asarray(sorted(rows),dtype=blocks[0].dtype)
    return g,rhs,blocks,tags,([np.vstack((block,table)) for block in prior],np.r_[limits,np.zeros(len(rows),dtype=limits.dtype)]),aux


def separate_endpoint(groups,detail,n,denominator=2048):
    """Choose global present/missing endpoint-mark cuts at a trial primal."""
    import numpy as np
    from r27_pair_graph_catalogue import SHAPES,features
    vector=np.asarray(groups,dtype=float).sum(axis=0);width=len(vector);tag,shapes=graph_layout(width,detail)
    T=float(3*F(n)/2-1);assert T>0
    all_x=sum((k-1)*vector[tag+5+k]/T for k in range(2,5))
    all_y=3*vector[tag+9]/T
    miss_x=sum(30*vector[tag+2*(k-2)]/T for k in (2,3,4))
    miss_y=30*vector[tag+4]/T
    P=vector[:5];A=sum(comb(k,2)*P[k] for k in range(5));A2=6*P[4]
    best={}
    for rel in ('missing','present'):
        if rel=='missing':
            X,Y=miss_x,miss_y
            L=sum(z*vector[idx] for idx,k,z,_ in shapes)
            H=sum(z*vector[idx] for idx,k,z,_ in shapes if k==4)
        else:
            X,Y=all_x-miss_x,all_y-miss_y
            L=sum((comb(k,2)-z)*vector[idx] for idx,k,z,_ in shapes)
            H=sum((6-z)*vector[idx] for idx,k,z,_ in shapes if k==4)
        def optimal(x,y):
            pts=[(-4.,-2.),(-4.,2.),(4.,-2.),(4.,2.),(0.,0.),(1.,0.)]
            det=6*A2-A*A
            if abs(det)>1e-12:pts.append(((6*y-A*x)/det,(A2*x-A*y)/det))
            for b in (-4.,0.,1.,4.):pts.append((b,(x-b*A)/6))
            if abs(A2)>1e-11:
                for c in (-2.,0.,2.):pts.append(((y-c*A)/A2,c))
            p=[(F(round(np.clip(b,-4,4)*denominator),denominator),F(round(np.clip(c,-2,2)*denominator),denominator)) for b,c in pts]
            return max(p,key=lambda z:2*float(z[0])*y+2*float(z[1])*x-float(z[0])**2*A2-2*float(z[0])*float(z[1])*A-6*float(z[1])**2)
        b,c=optimal(X,Y);bb,cc=optimal(L-X,H-Y)
        for kind,params in (('direct',(b,c,0,0)),('complement',(0,0,bb,cc)),('joint',(b,c,bb,cc))):
            cut=(rel,kind,*params)
            row=endpoint_row(width,detail,n,*cut)
            best[rel,kind]=sum(float(z)*v for z,v in zip(row,vector)),cut
    return best
