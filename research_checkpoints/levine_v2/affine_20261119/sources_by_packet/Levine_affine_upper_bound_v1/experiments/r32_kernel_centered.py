"""Joint charge, kernel-mass, and singleton bounds for the minimum-kernel selector."""
from fractions import Fraction as F
from math import ceil,floor
import r27_dense_sparse_transfer as transfer
import r29_rooted_fano_deficits as rooted
import r31_kernel_fano as fano


def matrices(P,m,n,den,p,q,u,v,l,r,t,*,gamma=F(0),beta=F(17,20),upper_z=None,pair_mass=(F(0),F(1)),weighted_kernel=False):
    """Columns 23..25 carry the three kernel deficits, 26..28 the four-lift tolls."""
    M,N=F(m,den),F(n,den);U,V=F(u,den),F(v,den);lam=F(l,den)
    assert F(3,4)<=M<=N<=F(177,200) and F(1,2)<p<=q<=1 and 0<=beta<=1
    assert F(0)<=gamma and (upper_z is None or upper_z>=0)
    g=min(gamma,1-N);a=max(lam,g)
    core,rhs=fano.matrices(P,m,n,den,p,q,u,v,l,r,t,a_lower=a,weighted_lower=g,beta=beta)
    rows=[row+[0]*6 for row in core]
    def add(d,cap=0):
        row=[0]*29
        for i,z in d.items():row[i]=z
        rows.append(row);rhs.append(cap)
    if g>lam:
        rs,cs=[],[];rooted.rooted_rows(rs,cs,p,q,g-lam)
        for row,cap in zip(rs,cs):
            rr=list(row)
            for j in range(5):rr[j]-=3*lam*row[9+j]
            for j in range(3):rr[14+j]-=2*lam*row[20+j]
            for k in (*range(5,9),*range(17,20)):rr[k]*=beta
            rows.append(rr+[0]*6);rhs.append(cap+lam*row[9]/2)
    T=3*N/2-1
    add({26:1,27:1,28:1},4*T)
    lo,hi=pair_mass
    left,right=max(lo,2*p-1),min(hi,q)
    assert 0<=lo<=hi<=1
    add({16:-1},-left);add({16:1},right)
    for j in range(3):
        add({14+j:2*lam,23+j:-1});add({23+j:1,20+j:-1})
    Tmin=3*M/2-1
    add({18:-1,19:-1,15:Tmin,16:2*Tmin},Tmin)
    if upper_z is not None:add({18:1,19:1,15:-T,16:-2*T},2*upper_z-T)
    add({23:-1,24:-1,25:-1,18:-2*beta,15:g-lam},-2*lam)
    for j in (1,2):
        add({14+j:2*g-beta*V,23+j:-1,17+j:-2*beta/j})
    add({16:g-F(r,den),19:-beta})
    L_H=min(F(3,2)-M/4-2*t,F(4))
    add({23:1,24:1,25:1},2*L_H)
    add({23:1,24:1,25:1,18:1,19:1,15:-T,16:-2*T},2*L_H-T)
    maxH=max(4*(1-x/2+q*(3*x/2-1)/2-t)for x in (M,N))-2*lam
    if upper_z is not None:maxH=min(maxH,(2*q-1)*T+2*upper_z)
    if U>0:right=min(right,maxH/U)
    # A subset of density above sigma has sumset density at least 2*sigma
    # for dyadic sigma. Count-specific singleton high deficit equals 2 h_I.
    imin=p-right
    for k in range(1,8):
        sigma=F(1,2**k)
        if imin>sigma:
            ratio=sigma/(imin-sigma)
            price=2*beta*min(2*ratio,max(1,ratio))
            add({23:-1,24:-1,25:-1,18:-price},
                -2*lam-4*sigma*(g-lam))
    direct=P.all_bounds(m,n,u,v,l,r,den);low=P.low_bounds(m,n,u,v,l,r,den);old=P.historical(m,n,u,v,l,r,den)
    tags=set(direct)|{k[1:] for k in old}
    for s,c in sorted(tags):
        floor0=2*lam
        base=(max(floor0,old.get((0,s,c),0),low.get((0,F(1)),0),low.get((0,(s,c)),0)),
              max(floor0,old.get((1,s,c),0),low.get((1,s),0),low.get((1,(s,c)),0)),
              max(floor0+s*U,old.get((2,s,c),0),direct.get((s,c),0),direct.get((s,F(0)),0)))
        for j,z in enumerate(base):add({14+j:z,17+j:-s,20+j:-1,26+j:-c})
    if weighted_kernel:
        hist=P.kernel_historical(m,n,u,v,l,r,den)
        for (j,weight,s,c),z in sorted(hist.items()):
            add({14+j:z,17+j:-s,20+j:-1,23+j:1-weight,26+j:-c})
    return rows,rhs


def objective(m,n,den,p,q):
    """Keep density in the objective as the mean of the observed count."""
    left,right=F(m,den),F(n,den)
    if p+q>=F(4,3):
        M=right
        error=(right-left)*max(0,2-3*p)/4
    else:
        M=left
        error=(right-left)*max(0,3*q-2)/4
    T=3*M/2-1
    obj=transfer.OBJECTIVE+[0]*6
    obj[15],obj[16]=-7*T/4,-7*T/2
    return 1-M/2+error,obj


def bound(rows,rhs,dual,m,n,den,p,q):
    z={int(k):F(v) for k,v in dual.items()}
    assert all(0<=k<len(rows) and v>=0 for k,v in z.items())
    base,obj=objective(m,n,den,p,q)
    limits=transfer.LIMITS+[40]*3+[2]*3
    assert len(obj)==len(limits)==len(rows[0])==29
    value=-sum(v*rhs[k]for k,v in z.items())
    for i,entry in enumerate(obj):
        rem=entry+sum(v*rows[k][i]for k,v in z.items());value+=min(0,rem)*limits[i]
    return base-value/7


def calibrated_mask(cutoff,surplus,flags,m,n,a,b,u,v,t,need,eta):
    """Prove that either the weighted minimum exceeds cutoff or Z is below surplus."""
    from r32_kernel_fallback import scalar_mask
    D=transfer.D
    if max(F(a-eta*v,D),F((1-eta)*u,D))>cutoff:return need
    return scalar_mask(flags,m,n,a,b,u,v,t,need,eta,((surplus,F(0)),))


def verify_tree(P,m,n,den,p,q,t,tree,*,gamma=F(0),upper_z=None,implications=None):
    """Test one tree on the tagged, small-total-deficit branch with supplied calibrations."""
    from r31_kernel_minimum import centered_exclusion
    M,N=F(m,den),F(n,den)
    K=max(4*(1-x/2+q*(3*x/2-1)/2-t) for x in (M,N))
    U=ceil(den*K/(2*p-1));L=ceil(den*(F(3,2)-M/4-2*t))
    Ucap=None if upper_z is None else 3*N/2-1+upper_z/(p-F(1,2))
    def visit(u,v,l,r,part):
        if implications is None:
            g,z=gamma,upper_z
        else:
            g,z=sharpen(m,n,den,p,q,t,u,v,l,r,gamma,upper_z,implications)
        if part==['empty']:
            assert (F(u+l,den)>N-F(1,2) or (2*p-1)*F(u,den)+2*F(l,den)>=K or
                    (Ucap is not None and F(u,den)>Ucap) or
                    (gamma and F(r+F(17,20)*v,den)<=gamma) or
                    centered_exclusion(m,n,den,p,q,t,u,l,min_weighted=g,upper_z=z))
            return 1
        if part[0]=='dual':
            assert len(part)==2
            rows,rhs=matrices(P,m,n,den,p,q,u,v,l,r,t,gamma=g,
                             upper_z=None if z is None else max(F(0),z))
            assert bound(rows,rhs,part[1],m,n,den,p,q)<=t
            return 1
        assert len(part)==3
        if part[0]=='u':
            mid=(u+v)//2;assert u<mid<v
            return visit(u,mid,l,r,part[1])+visit(mid,v,l,r,part[2])
        mid=(l+r)//2;assert part[0]=='l' and l<mid<r
        return visit(u,v,l,mid,part[1])+visit(u,v,mid,r,part[2])
    return visit(0,U,0,L,tree)


def sharpen(m,n,den,p,q,t,u,v,l,r,gamma,upper_z,implications):
    """Propagate certified alternatives B>g or Z<z through one parameter box."""
    from r31_kernel_minimum import centered_exclusion
    ml,mr=F(m,den),F(n,den)
    U,lam=F(u,den),F(l,den)
    cap=F(3,2)-ml/4-2*t-lam
    hi_z=min(cap,upper_z) if upper_z is not None else cap
    lo_g=gamma
    hi_g=F(r+F(17,20)*v,den)
    low_z=max(F(0),(p-F(1,2))*(U-3*mr/2+1))
    for _ in range(len(implications)+1):
        old=(lo_g,hi_z)
        for g,z in implications:
            if g>lo_g and (z<=low_z or centered_exclusion(m,n,den,p,q,t,u,l,min_weighted=lo_g,upper_z=min(z,hi_z))):
                lo_g=g
            if z<hi_z and (hi_g<=g or centered_exclusion(m,n,den,p,q,t,u,l,min_weighted=max(g,lo_g),upper_z=hi_z)):
                hi_z=z
        if old==(lo_g,hi_z):break
    return lo_g,hi_z


def verify_atlas(flags=None,profiles=None,path=None,*,pick=None):
    """Replay scalar calibrations, automatic typing and every count-master leaf."""
    import gzip,json
    from functools import partial,lru_cache
    from pathlib import Path
    import r31_scalar_line as scalar
    import r31_kernel_minimum as minimum
    import r32_kernel_fallback as fallback
    from r32_unrestricted import weighted_threshold
    if flags is None:flags=scalar.source_profiles()
    if profiles is None:profiles=minimum.Profiles(flags.old,low=True)
    src=Path(__file__).with_name('r32_kernel_centered_atlas.json.gz') if path is None else Path(path)
    with gzip.open(src,'rt')as file:data=json.load(file)
    @lru_cache(None)
    def check_record(key):
        kind,a,b,i,j,depth,tar,*tail=data['calibration'][str(key)]
        t=F(tar);assert F(5,8)<=t<=1 and 0<=depth<=40
        if kind=='gamma':mask_fn=partial(weighted_threshold,F(tail[0]))
        elif kind=='z':mask_fn=partial(fallback.scalar_mask,tangents=((F(tail[0]),F(0)),))
        elif kind=='type':mask_fn=fallback.failure_mask
        else:
            assert kind=='either';mask_fn=partial(calibrated_mask,F(tail[0]),F(tail[1]))
        mask,_=scalar.verify_grid(flags,a,b,i,j,t,depth,mask_fn=mask_fn)
        return kind,a,b,t,mask,[F(x)for x in tail]
    done=[]
    for index,rec in enumerate(data['rectangles']):
        if pick is not None and index not in pick:continue
        a,b,i,j,ts,kind,zk,gk,types,implies,tree=rec
        p,q,t=F(i,256),F(j,256),F(ts)
        assert 7500<=a<b<=8850 and 128<i<j<=256 and t>=F(5,8)
        needed=sum(1<<k for k in range(i,j))
        def get(key,expected):
            cat,m,n,test,mask,values=check_record(key)
            assert cat==expected and m<=a<b<=n and test<=t and mask&needed==needed
            return values
        g=F(0)if gk is None else get(gk,'gamma')[0]
        z=None if zk is None else get(zk,'z')[0]
        ip=None if kind=='plain'else [tuple(get(k,'either'))for k in implies]
        if types is not None:get(types,'type')
        else:
            x=p-F(1,2);M,N=F(a,10000),F(b,10000)
            assert (1-p)*(1-M)<=4*t-F(5,2) or (z is not None and z<=x/(1-x)*(2*t-1-N/4))
        count=verify_tree(profiles,a*100,b*100,10**6,p,q,t,tree,gamma=g,upper_z=z,implications=ip)
        done.append((a,b,p,q,t,count))
    return done
