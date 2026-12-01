"""Polarized conditional pair-count variances; exact global cuts, no new variables."""
from fractions import Fraction as F


def mark_columns(which, width, detail, m, n, k):
    """Normalized weight f on either high or low points, 0<=f<=1.

    Output maps native column index to price in the unnormalized sum of f.
    """
    if which == 'low':
        return {10+k: 1/(5-m/2)} if k<4 else {}
    if not k:
        return {}
    if which == 'high':
        return {15+k:1/(4+n)}
    levels={28:28,29:29,30:30,31:31,33:28,34:29,35:31,36:30,40:30,41:30}
    if detail not in levels:
        raise ValueError('Unsigned mark columns absent in this native detail')
    tail=(levels[detail] in (30,31))+5*(detail in (33,34,35,36,40,41))+11*(detail in (40,41))
    unsigned=width-tail-4+k-1
    assert unsigned>20
    if which == 'raw':
        return {unsigned:2/(3*n/2-1)}
    if which == 'correction':
        return {15+k:F(1,4),unsigned:-F(1,2)}
    raise ValueError('Unknown mark')


def block_row(width, detail, m,n,p,q, mark, same, lam, z, tangent):
    """Left side <= z**2. same selects neighbor color equal to root color."""
    import numpy as np
    from r26_conditional_verify import lower_integer
    is_high=mark!='low'
    selected=(4 if is_high else 0) if same else 2
    divisor=4 if same else 12
    event_divisor=1 if same else 6
    def values(theta):
        beta=theta if same==is_high else 1-theta
        row=[F(0)]*width
        for k in range(5):
            root_total=k if is_high else 4-k
            neighbor_total=root_total if same else 4-root_total
            weight=(6*tangent*(neighbor_total-int(same))/12
                    +beta*(2*z-6*tangent)/4)
            # V and B in the proof are centered by subtracting lam*1_root.
            row[k] += -lam*root_total*weight - 3*tangent*tangent
            if k==selected:
                row[k] -= lam*lam/event_divisor
                weight -= (1-2*lam)/divisor
            for idx,c in mark_columns(mark,width,detail,m,n,k).items():
                row[idx] += c*weight
        return row
    low,high=values(p),values(q)
    return np.asarray([lower_integer(min(a,b)) for a,b in zip(low,high)],dtype=np.int64)


def augment(system,detail,m,n,p,q,cuts):
    """cuts entries are (mark, same_color, lam, z, list_of_group_tangents).

    All three scalar tangent parameters must be exact rationals. A search
    may choose them after looking at an LP point; replay freezes the values.
    """
    import numpy as np
    from r26_conditional_verify import upper_integer
    cuts=list(cuts)
    if not cuts:return system
    m,n,p,q=map(F,(m,n,p,q))
    assert F(3,4)<=m<=n<=1 and F(1,2)<=p<=q<=1
    g,b,blocks,tags,(prior,limits),aux=system
    assert len(blocks)==len(prior)
    for mark,same,lam,z,ts in cuts:
        assert type(same) is bool and len(ts)==len(blocks)
        assert all(isinstance(x,(int,F)) for x in [lam,z,*ts])
    shared=[]
    for j,(block,cross) in enumerate(zip(blocks,prior)):
        rows=[block_row(block.shape[1],detail,m,n,p,q,mark,same,F(lam),F(z),F(ts[j]))
              for mark,same,lam,z,ts in cuts]
        shared.append(np.vstack((cross,*rows)))
    rhs=np.r_[limits,np.asarray([upper_integer(F(z)**2) for _,_,_,z,_ in cuts],dtype=limits.dtype)]
    return g,b,blocks,tags,(shared,rhs),aux


def separate(solution,system,detail,m,n,p,q, mark, same, lam, denominator=2048):
    """Suggest rational tangents from local-group primal vectors (discovery only).

    Returns one cut for augment. On an exact density fiber the suggested
    tangents maximize the Jensen LHS at the provisional group means.
    """
    assert denominator>0
    theta=(float(p)+float(q))/2
    beta=theta if (mark!='low')==same else 1-theta
    ts=[];z=0
    if len(solution)!=len(system[2]):raise ValueError('Provide one local vector per group')
    for v,block in zip(solution,system[2]):
        assert len(v)==block.shape[1]
        B=V=0.
        for k in range(5):
            c=mark_columns(mark,len(v),detail,F(m),F(n),k)
            shifted=sum(float(a)*v[i] for i,a in c.items())
            s=k if mark!='low' else 4-k
            shifted-=float(lam)*s*v[k]
            B+=shifted/4
            V+=((s if same else 4-s)-int(same))*shifted/12
        mass=sum(v[:5])
        t=(V-beta*B)/mass if mass>1.e-10 else 0
        ts.append(F(round(max(-2.,min(2.,t))*denominator),denominator))
        z+=beta*B
    return (mark,same,F(lam),F(round(z*denominator),denominator),ts)


def separate_best(solution,system,detail,m,n,p,q,mark,same,*,denominator=2048,max_price=4):
    """Choose polarization and tangents numerically, return rational verifier inputs.

    The score is the unrounded density-midpoint violation for prioritization
    only. Always use the actual endpoint-rounded rows in a replay.
    """
    if len(solution)!=len(system[2]) or denominator<=0 or max_price<=0:
        raise ValueError('Invalid primal groups or separation grid')
    theta=float((F(p)+F(q))/2);high=mark!='low'
    beta=theta if high==same else 1-theta
    selected=(4 if high else 0) if same else 2
    c=4 if same else 12; d=1 if same else 6
    a=b=cost=event=zz=zy=yy=0.
    for vector,block in zip(solution,system[2]):
        assert len(vector)==block.shape[1]
        mass=sum(vector[:5])
        aw=bw=vw=vc=0.
        for k in range(5):
            s=k if high else 4-k
            fw=sum(float(x)*vector[j] for j,x in mark_columns(mark,len(vector),detail,F(m),F(n),k).items())
            sw=s*vector[k]
            ell=((s if same else 4-s)-int(same))/12
            aw+=fw/4;bw+=sw/4;vw+=ell*fw;vc+=ell*sw
            if k==selected:cost+=fw/c;event+=vector[k]/d
        a+=beta*aw;b+=beta*bw
        if mass>1.e-10:
            u,v=vw-beta*aw,vc-beta*bw
            zz+=3*u*u/mass;zy+=3*u*v/mass;yy+=3*v*v/mass
    qa=float(yy+b*b-event);qb=float(2*(cost-zy-a*b));qc=float(zz+a*a-cost)
    candidates=[-max_price,0,max_price]
    if qa<0:candidates.append(max(-max_price,min(max_price,-qb/(2*qa))))
    candidates=[F(round(v*denominator),denominator) for v in candidates]
    def value(lam):
        x=float(lam);return (qa*x+qb)*x+qc
    lam=max(candidates,key=value)
    return value(lam),separate(solution,system,detail,m,n,p,q,mark,same,lam,denominator)
