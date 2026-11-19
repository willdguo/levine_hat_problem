"""Rational supports for a minimum signed kernel deficit and its least-deficit high pair."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from math import ceil,floor
from pathlib import Path
import gzip
import json
import numpy as np

import r27_sparse_marked_line as marked
import r26_dense_signed_marks as signed
import r31_weighted_flags as weighted

UNIT=2**23
ZDEN=2**21
STORE=Path(__file__).with_suffix('.json.gz')


def system(chart,caps):
    """The four RHS coefficients are in the order 1,M,U,lambda."""
    basis,anchor,pairs,high,inside=chart
    assert 2<=len(high)<=4 and len(inside)==3
    raw,s,old_rhs,cut=weighted.flag_rows(chart,F(1),caps)
    rhs=old_rhs.copy()
    rhs[:,2]=old_rhs[:,2]+old_rhs[:,3]
    rhs[:,3]=old_rhs[:,2]
    rows=[];lim=[]
    import r29_flat_fixed_difference as difference
    options=[set(mask) for _,mask in difference.admissible_normals(chart)]
    assert options
    always=set.intersection(*options)|{inside[2]}
    for i in sorted(always):
        v=[0]*7;v[i]=1;rows.append(v);lim.append([1,F(-1,2),0,-1])
    if len(high)==2:
        # The four outside positions are all low and two lie in H.
        rows.append([int(i not in inside)for i in range(7)])
        lim.append([4,-2,0,-2])
    # Every two-high line has ordinary deficit at least the kernel minimum.
    for i,j in combinations(high,2):
        w=pairs[i][0]^pairs[j][0]
        low=next(k for k,pp in enumerate(pairs) if w in pp)
        v=[0]*7
        for k in (i,j,low):v[k]=1
        rows.append(v);lim.append([1,F(3,2),0,-1])
    # The two outside highs have the same difference as the inside pair.
    if len(high)==4:
        rows.append([int(i in high and i not in inside) for i in range(7)])
        lim.append([0,2,-1,0])
    raw=np.vstack((raw,np.zeros((len(rows),15),dtype=np.int64)))
    return raw,np.vstack((s,np.asarray(rows,dtype=object))),np.vstack((rhs,np.asarray(lim,dtype=object))),cut


def plane(data,chart,price,items,charge=F(0)):
    raw,s,rhs,cut=data
    _,_,_,high,inside=chart
    obj=np.asarray([0 if i in inside else price if i in high else 1 for i in range(7)],dtype=object)
    from r29_flat_excess_line import secondary_lines
    four,lines=secondary_lines(chart) if charge else ((),())
    z=np.zeros(len(raw),dtype=np.int64)
    toll=np.zeros(len(lines),dtype=np.int64)
    for i,v in items:
        if i<len(z):
            assert 0<=i and z[i]==0 and 0<v<=1000*ZDEN
            z[i]=v
        else:
            j=i-len(raw)
            assert 0<=j<len(toll) and toll[j]==0 and 0<v<=charge*ZDEN
            toll[j]=v
    assert charge*ZDEN==int(charge*ZDEN)
    parity=-2*(z@raw)
    for v in four:parity[v-1]+=int(charge*ZDEN)
    for line,v in zip(lines,toll):
        for h in line:parity[h-1]-=v
    assert sum(abs(int(q)) for q in parity)*len(cut)<2**61
    sup=F(int((cut@parity).max(1).sum()),2*len(cut)*ZDEN)+F(int(toll.sum()),ZDEN)
    zz=np.asarray(z.tolist(),dtype=object)
    residual=obj-zz@s/F(ZDEN)
    sup+=sum(max(v,-4*v) for v in residual)
    c,m,u,lam=zz@rhs/F(ZDEN)
    j=len(high)-2
    return [floor(UNIT*z) for z in (4-j-c-sup,j*price-F(4-j,2)+2*charge-m,-u,-lam)]


class Profiles:
    def __init__(self,flags=None,path=STORE,*,low=False):
        if flags is None:
            import r29_maximum_line_hyperplanes as history
            flags=history.Profiles()
        _,indices,charts=marked.types_and_charts()
        assert np.array_equal(flags.source.idx[2][17],indices[2][17])
        self.ids=tuple(map(int,indices[2][17]));self.flags=flags
        with gzip.open(path,'rt') as file:
            records=json.load(file)
        groups={}
        paid=Path(path).with_name('r31_kernel_minimum_paid.json.gz')
        if paid.exists():
            with gzip.open(paid,'rt')as file:
                extra=json.load(file)
            for k,rows in extra.items():records.setdefault(k,{}).update(rows)
        for i in self.ids:
            chart=charts[2][i]
            caps=[v for k,v in enumerate((signed.SIGNED_CAP,signed.CENTER_CAP)) if i in flags.marks[2,k]]
            data=system(chart,caps)
            for label,duals in records.get(str(i),{}).items():
                q=label.split(':');price=F(q[0]);charge=F(q[1]) if len(q)==2 else F(0)
                assert price>=0 and charge>=0
                ix,values=groups.setdefault((price,charge),([],[]))
                for z in duals:
                    values.append(plane(data,chart,price,z,charge));ix.append(i)
        assert set(map(int,records))<=set(self.ids)
        self.banks={t:(np.array(ix,dtype=int),np.asarray(rows,dtype=np.int64))for t,(ix,rows)in groups.items()}
        self.length=max(self.ids)+1
        self.lower={}
        if low:
            path0=Path(path).with_name('r31_kernel_minimum_low.json.gz')
            with gzip.open(path0,'rt')as file:
                lowrec=json.load(file)
            for j in (0,1):
                ids=tuple(map(int,indices[j][17])); groups={}
                assert set(map(int,lowrec[str(j)]))==set(ids)
                for i in ids:
                    ch=charts[j][i]
                    caps=[v for k,v in enumerate((signed.SIGNED_CAP,signed.CENTER_CAP))if i in flags.marks[j,k]]
                    data=system(ch,caps)
                    for label,duals in lowrec[str(j)][str(i)].items():
                        t=F(label);ix,values=groups.setdefault(t,([],[]))
                        for z in duals:
                            values.append(plane(data,ch,t,z));ix.append(i)
                self.lower[j]=(ids,max(ids)+1,{t:(np.asarray(ix,dtype=int),np.asarray(vv,dtype=np.int64))for t,(ix,vv)in groups.items()})
            self.load_charged_lows(charts,indices,Path(path).with_name('r31_kernel_minimum_low_paid.json.gz'))

    def load_charged_lows(self,charts,indices,path):
        if not path.exists():return
        with gzip.open(path,'rt')as file:
            records=json.load(file)
        for j in (0,1):
            ids,length,banks=self.lower[j]
            assert tuple(map(int,indices[j][17]))==ids and set(map(int,records[str(j)]))<=set(ids)
            groups={}
            for label,options in records[str(j)].items():
                i=int(label);ch=charts[j][i]
                caps=[v for k,v in enumerate((signed.SIGNED_CAP,signed.CENTER_CAP))if i in self.flags.marks[j,k]]
                data=system(ch,caps)
                for key,duals in options.items():
                    t,c=map(F,key.split(':'))
                    assert 0<t and 0<c
                    ix,rr=groups.setdefault((t,c),([],[]))
                    for dual in duals:
                        ix.append(i)
                        rr.append(plane(data,ch,t,dual,c))
            banks.update({k:(np.asarray(ix,dtype=int),np.asarray(rr,dtype=np.int64))for k,(ix,rr)in groups.items()})

    @lru_cache(16384)
    def low_bounds(self,m,n,u,v,l,r,den):
        assert F(3,4)<=F(m,den)<=F(n,den)<=min(signed.END,F(885,1000))
        assert 0<=u<=v and 0<=l<=r and v+r<den
        out={}
        for j,(ids,length,banks)in self.lower.items():
            for key,(ix,pp)in banks.items():
                t=key[0] if isinstance(key,tuple) else key
                assert (den+n+v+r)*int(np.abs(pp).max())<2**61
                z=den*pp[:,0]+np.minimum(m*pp[:,1],n*pp[:,1])+np.minimum(u*pp[:,2],v*pp[:,2])+np.minimum(l*pp[:,3],r*pp[:,3]);base=np.zeros(length,dtype=np.int64)
                np.maximum.at(base,ix,z)
                retained=F(int(base[list(ids)].min()),den*UNIT)
                total=F(3,10)+j*(3*F(m,den)/2-1)-F(v+r,den)
                omitted=total if not j else min(t,1)*total+max(0,1-t)*2*F(l,den)
                out[j,key]=min(retained,omitted)
        return out

    @lru_cache(16384)
    def all_bounds(self,m,n,u,v,l,r,den):
        assert 0<den and F(3,4)<=F(m,den)<=F(n,den)<=min(signed.END,F(885,1000))
        assert 0<=u<=v and 0<=l<=r and v+r<den
        results={}
        for (t,charge),(ix,pp)in self.banks.items():
            assert (den+n+v+r)*int(np.abs(pp).max())<2**61
            values=den*pp[:,0]+np.minimum(m*pp[:,1],n*pp[:,1])+np.minimum(u*pp[:,2],v*pp[:,2])+np.minimum(l*pp[:,3],r*pp[:,3])
            base=np.zeros(self.length,dtype=np.int64)
            np.maximum.at(base,ix,values)
            retained=F(int(base[list(self.ids)].min()),den*UNIT)
            # The omitted 47/5 total-score class gives H'+L'>=3M-17/10-A.
            omitted=min(t,1)*(3*F(m,den)-F(17,10)-F(v+r,den))+max(0,t-1)*F(u,den)+max(0,1-t)*2*F(l,den)
            results[t,charge]=min(retained,omitted)
        return results

    def bounds(self,m,n,u,v,l,r,den):
        return {t:v for (t,c),v in self.all_bounds(m,n,u,v,l,r,den).items() if not c}



    @lru_cache(4096)
    def historical(self,m,n,u,v,l,r,den):
        # Every original two-high line has low deficit at least lambda.
        # Demoting outside highs gives an ordinary maximal line at fee at
        # most tU, and leaves all weighted raw hinges unchanged.
        grid=marked.D
        m0,n0=floor(F(m*grid,den)),ceil(F(n*grid,den))
        a0,b0=floor(F((u+l)*grid,den)),ceil(F((v+r)*grid,den))
        u0,v0=floor(F(u*grid,den)),ceil(F(v*grid,den))
        old=self.flags.global_excess().bounds(m0,n0,a0,b0,u0,v0)
        return {(j,t,c):value-(t*F(v,den) if j else 0)
                for (j,g,t,c),value in old.items() if g==1}

    @lru_cache(16384)
    def kernel_historical(self,m,n,u,v,l,r,den):
        grid=marked.D
        mm,nn=floor(F(m*grid,den)),ceil(F(n*grid,den))
        aa,bb=floor(F((u+l)*grid,den)),ceil(F((v+r)*grid,den))
        uu,vv=floor(F(u*grid,den)),ceil(F(v*grid,den))
        old=dict(self.flags.global_excess().bounds(mm,nn,aa,bb,uu,vv))
        for (j,g,t),z in self.flags.fixed_difference().bounds(mm,nn,aa,bb,uu,vv).items():
            old[j,g,t,F(0)]=z
        return {(j,g,t,c):z-(t*F(v,den) if j else 0)
                for (j,g,t,c),z in old.items() if g>1 and t<=g}

def verify_rectangle(profiles,m,n,den,p,q,target,*,depth=20,assume_type17=False,upper_A=None,excluded_box=None,initial_U=None,physical_high_cap=None,paid_high_lows=False):
    """Prove the closed M and p rectangle, or return the first undecided U,lambda box."""
    assert F(1,2)<=p<=q<=1 and target>=F(5,8)
    assert p>F(1,2) or initial_U is not None
    mr,ml=F(n,den),F(m,den)
    if not assume_type17 and (1-p)*(1-ml)>4*target-F(5,2):
        return False,'type'
    k=max(4*(1-x/2+q*(3*x/2-1)/2-target) for x in (ml,mr))
    if k<0:return True,0
    weight=2*p-1
    if initial_U is None:U=ceil(den*k/weight)
    else:
        assert initial_U>=0
        U=ceil(den*min(initial_U,k/weight)) if weight else ceil(den*initial_U)
    L=ceil(den*(F(3,2)-ml/4-2*target))
    nodes=0
    def visit(u,v,l,r,h):
        nonlocal nodes
        if excluded_box is not None and excluded_box(u,v,l,r):return None
        if upper_A is not None and F(u+l,den)>upper_A:return None
        if weight*F(u,den)+2*F(l,den)>=k:return None
        nodes+=1
        lowH=weight*max(F(u,den),3*ml/2-1)
        loL=2*F(l,den)
        if lowH+loL>=k:return None
        Ulo=F(u,den)
        # At fixed density the only possible corner inside the M interval
        # comes from equality between the high-only and marked high floors.
        mvals={ml,mr,max(ml,min(mr,(Ulo+1)*F(2,3)))}
        cases=[(z,4*(1-x/2+z*(3*x/2-1)/2-target),
                (2*z-1)*max(Ulo,3*x/2-1),3*x/2-1)
               for z in {p,q} for x in mvals]
        if physical_high_cap is not None:
            # The cap on the raw contribution of high exterior points
            # gives a second lower bound for the mean outside high loss.
            # Pick one whole bilinear formula on the entire rectangle.
            # Switching formulas separately at its corners would not suffice.
            density=(p+q)/2
            coefficient=(ml+mr)/2
            def high_mass_loss(z,x):
                return 2*z*x-2*physical_high_cap+((1-z)*(1-x) if paid_high_lows else 0)
            if high_mass_loss(density,coefficient) >= (2*density-1)*max(Ulo,3*coefficient/2-1):
                cases=[(z,k0,high_mass_loss(z,(scale+1)*F(2,3)),scale)
                       for z,k0,h0,scale in cases]
        def upper_at(t,c,k0,h0,scale):
            return (k0-(1-t)*h0 if t<=1 else t*k0-(t-1)*loL)+4*c*scale
        for (price,charge),bx in profiles.all_bounds(m,n,u,v,l,r,den).items():
            if all(loL+(2*z-1)*max(0,bx-loL)>=upper_at(price,charge,k0,h0,scale)
                   for z,k0,h0,scale in cases):return None
        direct=profiles.all_bounds(m,n,u,v,l,r,den)
        low=profiles.low_bounds(m,n,u,v,l,r,den)
        def combine(price,charge,z0,z1,z2):
            z0=max(loL,z0,low.get((0,F(1)),0),low.get((0,(price,charge)),0));z1=max(loL,z1,low.get((1,price),0),low.get((1,(price,charge)),0));z2=max(loL+price*Ulo,z2,direct.get((price,charge),0),direct.get((price,F(0)),0))
            # The two-high probability alpha is shared by the two counts
            # and by E H' >= alpha U. This slope prices its exact interval.
            scale=(1-price)*Ulo
            if scale>0:
                theta=max(0,min(1,(2*z1-z0-z2)/scale))
                def coupled(z,k0,h0,step):
                    b=z2+theta*scale
                    lower=min((1-z)*z0+z*b,2*(1-z)*z1+(2*z-1)*b)
                    return lower+(1-price)*(1-theta)*h0>=k0+4*charge*step
                if all(coupled(*case) for case in cases):return True
            def cost(density):
                return min((1-density)*z0+density*z2,2*(1-density)*z1+(2*density-1)*z2)
            return all(cost(z)>=upper_at(price,charge,k0,h0,scale) for z,k0,h0,scale in cases)
        if low and any(combine(t,c,0,0,value) for (t,c),value in direct.items()):return None
        old=profiles.historical(m,n,u,v,l,r,den)
        for price,charge in {key[1:] for key in old}:
            if combine(price,charge,*(old[j,price,charge] for j in range(3))):return None
        # The count is part of the sample. Give the one-high event and the
        # two-high event different prices, while retaining one common toll.
        tags=set(direct)|{key[1:] for key in old}
        values={}
        for t,c in tags:
            values[t,c]=(max(loL,old.get((0,t,c),0),low.get((0,F(1)),0),low.get((0,(t,c)),0)),
                         max(loL,old.get((1,t,c),0),low.get((1,t),0),low.get((1,(t,c)),0)),
                         max(loL+t*Ulo,old.get((2,t,c),0),direct.get((t,c),0),direct.get((t,F(0)),0)))
        for toll in {c for t,c in tags}:
            z0=max(z[0] for (t,c),z in values.items() if c<=toll)
            by_price={t:(max(z[1] for (s,c),z in values.items() if s<=t and c<=toll),
                         max(z[2]+(t-s)*Ulo for (s,c),z in values.items() if s<=t and c<=toll))
                      for t in {s for s,c in tags if c<=toll}}
            by_price[0]=(loL,loL)
            for t1,(z1,_) in by_price.items():
                for t2,(_,z2) in by_price.items():
                    if t2>=t1:continue
                    # (t1-t2)E[H' 1_{j=2}] >= (t1-t2)alpha U.
                    b=z2+(t1-t2)*Ulo
                    scale=(1-t1)*Ulo
                    theta=max(0,min(1,(2*z1-z0-b)/scale)) if scale>0 else 0
                    b+=theta*max(0,scale)
                    def separate(z,k0,h0,step):
                        expected=min((1-z)*z0+z*b,2*(1-z)*z1+(2*z-1)*b)
                        cap=upper_at(t1,toll,k0,h0,step)
                        return expected>=cap+(theta*(1-t1)*h0 if t1<1 else 0)
                    if all(separate(*case) for case in cases):return None
        if getattr(profiles,'kernel_weight',False):
            kernel=profiles.kernel_historical(m,n,u,v,l,r,den)
            for gamma,price,charge in {k[1:] for k in kernel}:
                extra=(gamma-1)*loL
                base=[max(gamma*loL,kernel[j,gamma,price,charge],extra+old.get((j,price,charge),0))for j in range(3)]
                base[0]=max(base[0],extra+max(low.get((0,F(1)),0),low.get((0,(price,charge)),0)))
                base[1]=max(base[1],extra+max(low.get((1,price),0),low.get((1,(price,charge)),0)))
                base[2]=max(base[2],extra+max(direct.get((price,charge),0),direct.get((price,F(0)),0)))
                def excludes(z,k0,h0,scale):
                    M=(scale+1)*F(2,3)
                    high_only=(2*z-1)*scale
                    budget=F(3,2)-M/4-2*target
                    cap=k0-(1-price)*high_only+2*(gamma-1)*budget-(gamma-price)*(h0-high_only)+4*charge*scale
                    return min((1-z)*base[0]+z*base[2],2*(1-z)*base[1]+(2*z-1)*base[2])>=cap
                if all(excludes(*c) for c in cases):return None
        if not h or max(v-u,r-l)<2:return u,v,l,r
        if v-u>=r-l:
            mid=(u+v)//2
            return visit(u,mid,l,r,h-1) or visit(mid,v,l,r,h-1)
        mid=(l+r)//2
        return visit(u,v,l,mid,h-1) or visit(u,v,mid,r,h-1)
    first=visit(0,U,0,L,depth)
    return first is None,nodes if first is None else first


def append_master(profiles,rows,rhs,m,n,u,v,l,r,den):
    """Append minimum-kernel conditional comparisons in the standard 23 coordinates.

    The distinguished line realizes the minimum lambda on H and the least
    high pair deficit U at that difference. Its physical type must be 17.
    The input coordinate units for M, U and lambda are all 1/den.
    """
    direct=profiles.all_bounds(m,n,u,v,l,r,den)
    low=profiles.low_bounds(m,n,u,v,l,r,den)
    old=profiles.historical(m,n,u,v,l,r,den)
    rate=3*F(n,den)/2-1
    row=[0]*23;row[16],row[19]=F(u,den),-1;rows.append(row);rhs.append(0)
    keys=set(direct)|{(t,c) for (j,t,c)in old}
    for price,charge in sorted(keys):
        base=[max(2*F(l,den),old.get((j,price,charge),0))for j in range(3)]
        base[0]=max(base[0],low.get((0,F(1)),0),low.get((0,(price,charge)),0))
        base[1]=max(base[1],low.get((1,price),0),low.get((1,(price,charge)),0))
        base[2]=max(base[2],direct.get((price,charge),0),direct.get((price,F(0)),0))
        if charge:
            row=[0]*23
            for j in range(3):row[14+j],row[17+j],row[20+j]=base[j],-price,-1
            rows.append(row);rhs.append(4*charge*rate)
        else:
            for j in range(3):
                row=[0]*23;row[14+j],row[17+j],row[20+j]=base[j],-price,-1
                rows.append(row);rhs.append(0)


def centered_exclusion(m,n,den,p,q,target,u,l,*,min_weighted=None,upper_z=None,beta=F(17,20)):
    """Exclude a selector box using a global two-high-line lower bound and high-surplus cap."""
    assert F(1,2)<=beta<=1 and F(1,2)<p<=q<=1 and 0<=l and 0<=u
    ml,mr=F(m,den),F(n,den)
    U,lam=F(u,den),F(l,den)
    if min_weighted is None:return False
    # A coincident high pair has kernel sum zero and L_0 >= 1-M.
    gamma=min(min_weighted,1-mr)
    ms={ml,mr}
    if upper_z is not None:
        kink=4*(F(3,2)-2*target-lam-upper_z)
        if ml<kink<mr:ms.add(kink)
    for M in ms:
        budget=F(3,2)-M/4-2*target
        surplus=budget-lam
        if upper_z is not None:surplus=min(surplus,upper_z)
        T=3*M/2-1
        for d in (p,q):
            cap=budget+beta*(2*d-1)*T+(2*beta-1)*surplus
            for alpha in (2*d-1,d):
                # Each coefficient of the actual U and lambda is nonnegative.
                if (1-d+alpha)*lam+(d-alpha)*gamma+beta*alpha*U<cap:
                    return False
    return True


def verify_atlas(profiles=None,path=None):
    """Return accepted rectangles and the status of their physical type premise."""
    source=Path(__file__).with_name('r31_kernel_minimum_atlas.json.gz') if path is None else Path(path)
    with gzip.open(source,'rt')as file:
        rows=json.load(file)
    if profiles is None:profiles=Profiles(low=True)
    accepted=[]
    for left,right,i,j,num,div,depth,lower_bank in rows:
        assert 7500<=left<right<=8850 and 128<i<j<=256
        p,q,target=F(i,256),F(j,256),F(num,div)
        assert 0<=depth<=40 and target>=F(5,8) and isinstance(lower_bank,bool)
        assert not lower_bank or profiles.lower
        ok,_=verify_rectangle(profiles,left*100,right*100,1000000,p,q,target,
                              depth=depth,assume_type17=True)
        assert ok,(left,right,i,j,target)
        universal=(1-p)*(1-F(left,10000))<=4*target-F(5,2)
        accepted.append((left,right,p,q,target,universal))
    return accepted


def verify_cap_atlas(profiles=None,path=None):
    """Check the tagged branch A<=M-1/2 using the right M endpoint on each slab."""
    source=Path(__file__).with_name('r31_kernel_minimum_cap_atlas.json.gz') if path is None else Path(path)
    with gzip.open(source,'rt') as file:
        rows=json.load(file)
    if profiles is None:profiles=Profiles(low=True)
    accepted=[]
    for left,right,i,j,num,div,depth,lower_bank in rows:
        assert 7500<=left<right<=8850 and 128<i<j<=256 and lower_bank is True
        p,q,target=F(i,256),F(j,256),F(num,div)
        assert profiles.lower and 0<=depth<=40 and target>=F(5,8)
        ok,_=verify_rectangle(profiles,left*100,right*100,1000000,p,q,target,
                              depth=depth,assume_type17=True,upper_A=F(right,10000)-F(1,2))
        assert ok,(left,right,i,j,target)
        accepted.append((left,right,p,q,target))
    return accepted


if __name__=='__main__':
    done=verify_atlas()
    print('Verified minimum-kernel rectangles',len(done),'unconditional',sum(r[-1] for r in done),flush=True)
