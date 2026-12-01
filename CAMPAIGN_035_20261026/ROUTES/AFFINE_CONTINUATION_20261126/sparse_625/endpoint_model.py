"""Normalized sparse Fano and maximal two-high line rows near M=1."""
from fractions import Fraction as F
from functools import lru_cache
from math import comb
import numpy as np


GRID=4096


class Slopes:
    def __init__(self, source, eps_inv, small=None, lower_inv=None, flags=None,total=None,relative=False,kernel=None,rich=None):
        import r27_sparse_marked_line as marked
        import r25_flat_trade_verify as trade
        self.eps_inv=eps_inv
        self.lower_inv=lower_inv
        self.flags={}
        self.cap={}
        self.low_max={}
        self.total={}
        self.rtables={}
        self.rnew={}
        self.use_relative=relative
        self.kernel=None
        self.krich={};self.ksingle=None
        assert not relative or (lower_inv and flags is not None)
        self.fano={}
        self.ordinary={}
        self.packing={}
        self.extra={}
        self.ids={}
        self.unit=marked.UNIT
        self.small={price:self.prep(arr,eps_inv,lower_inv) for price,arr in (small or {}).items()}
        for (j,ti),arr in source.old.fan.items():
            pairs=self.prep(arr,eps_inv,lower_inv)
            vals=self.evaluate(pairs,0,0,0,0)
            self.fano[j,trade.TILTS[ti]]=F(max(0,int(vals.max(1).min())),GRID*trade.SCALE)
        for key,(arr,bad,bonus,packed) in source.pack.items():
            factor=self.unit//marked.sparse.previous.line.MULTIPLIER_SCALE
            assert factor*int(np.abs(bonus).max(initial=0))+int(np.abs(arr).max(initial=0))<2**62
            bonus=bonus*factor
            # The unique-line theorem gives A<M-1/2 for every hypothetical
            # counterexample. This is the source's failed-triangle bonus.
            assert not (bonus%2).any()
            coeff=arr.copy()
            coeff[:,:,0]-=bonus//2
            coeff[:,:,1]+=bonus
            coeff[:,:,2]-=bonus
            self.ordinary[key]=self.prep(coeff,eps_inv,lower_inv)
            self.packing[key]=self.prep(packed,eps_inv,lower_inv)
            ix,rows=source.extra[key]
            self.extra[key]=(ix,self.prep(rows,eps_inv,lower_inv))
            if relative and key[1]==1:
                j=key[0]
                def shifted(array,unit):
                    a=array.copy()
                    a[...,0]-=(3-2*j)*(unit//2)
                    a[...,1]-=(3*j-4)*(unit//2)
                    return self.prep(a,eps_inv,lower_inv)
                self.rtables[j]=(shifted(coeff,self.unit),shifted(packed,8),ix,shifted(rows,self.unit))
            keep=[int(i) for i in source.idx[key[0]][17] if not bad[i]]
            keep.append(len(arr)-1)
            self.ids[key]=np.asarray(keep,dtype=int)
        if flags is not None:
            import r26_dense_signed_marks as signed
            marks,exceptions=flags
            ml=1-1/F(eps_inv);mr=1-1/F(lower_inv) if lower_inv else F(1)
            self.cap={0:(signed.SIGNED_CAP if signed.START<=ml<=mr<=signed.END else None),
                      1:signed.centered_bound(ml,mr)}
            for j in range(3):
                ids=self.ids[j,F(1)]
                for k in (0,1):
                    self.flags[j,k]=np.isin(ids,marks[j,k])
                if F(7,10)<=ml<=mr<=F(3,4):
                    self.low_max[j]=~np.isin(ids,exceptions[j])
        if total is not None and lower_inv is not None:
            for (j,i),parts in total.items():
                idx=np.where(self.ids[j,F(1)]==i)[0]
                if len(idx)!=1:continue
                bank={}
                for price,planes in parts.items():
                    out=[]
                    for c,m,a,u in planes:
                        intercept=c+m
                        h=(eps_inv if intercept>=0 else lower_inv)*intercept-m
                        # Lower affine coefficients in units of the original
                        # integer support scale. alpha,u remain nonnegative.
                        out.append([(F(t)*self.unit).__floor__() for t in (h,a,u)])
                    if out:bank[price]=np.array(out,dtype=np.int64)
                self.total[j,int(idx[0])]=bank
                if relative:
                    rr=[]
                    for c,m,a,u in parts.get(F(1),()):
                        b0=(c+m)-F(j-1,2)
                        tilt=(eps_inv if b0>=0 else lower_inv)*b0-m-2+F(3*j,2)
                        rr.append([(F(x)*self.unit).__floor__() for x in (tilt,a,u)])
                    if rr:self.rnew[j,int(idx[0])]=np.asarray(rr,dtype=np.int64)
        if kernel is not None:
            ids,banks,ku=kernel
            idx={i:k for k,i in enumerate(ids)}
            use=[idx[int(i)] for i in self.ids[0,F(1)][:-1]]
            ml,mr=1-1/F(eps_inv),1-1/F(lower_inv) if lower_inv else F(1)
            mode=2 if F(3,4)<=ml<=mr<=F(885,1000) else 1 if F(74,100)<=ml<=mr<=F(885,1000) else 0
            assert self.unit%ku==0 and int(np.abs(banks[mode]).max())*(self.unit//ku)<2**62
            plain=banks[mode][use]*(self.unit//ku)
            normal=self.prep(plain,eps_inv,lower_inv)
            plain[:,:,0]-=3*(self.unit//2)
            plain[:,:,1]+=2*self.unit
            self.kernel=(normal,self.prep(plain,eps_inv,lower_inv))
        if rich is not None:
            assert lower_inv and F(3,4)<=1-1/F(eps_inv)<=1-1/F(lower_inv)<=F(177,200)
            ids,banks,unit,trial=rich
            for (j,t),arr in banks.items():
                ix={v:l for l,v in enumerate(ids[j])}
                subset=[ix[int(v)] for v in self.ids[j,F(1)][:-1]]
                ar=arr[subset]*(self.unit//unit)
                assert self.unit%unit==0 and int(np.abs(arr).max(initial=0))*(self.unit//unit)<2**62
                normal=self.prep(ar,eps_inv,lower_inv)
                ar[:,:,0]-=(3-2*j)*(self.unit//2)
                ar[:,:,1]-=(3*j-4)*(self.unit//2)
                self.krich[j,t]=normal,self.prep(ar,eps_inv,lower_inv)
            idx=np.where(self.ids[1,F(1)]==646)[0];assert len(idx)==1
            planes=[]
            for h,m,a,u in trial:
                ff=(3-h,-F(1,2)-m,-a,-u)
                planes.append([(v*self.unit).__floor__() for v in ff])
            ar=np.asarray(planes,np.int64)
            normal=self.prep(ar,eps_inv,lower_inv)
            ar[:,0]-=self.unit//2;ar[:,1]+=self.unit//2
            self.ksingle=(int(idx[0]),normal,self.prep(ar,eps_inv,lower_inv))

    @staticmethod
    def prep(arr,eps_inv,lower_inv=None):
        import numpy as np
        assert eps_inv>=3
        assert (2*max(eps_inv,lower_inv or 0)+10)*GRID*int(np.abs(arr).max(initial=0))<2**60
        coeff=arr.copy()
        intercept=arr[...,0]+arr[...,1]
        def scaled(vals,f):
            f=F(f);a,b=f.numerator,f.denominator
            assert a*b<2**60
            v=GRID*vals
            return (v//b)*a+((v%b)*a)//b-GRID*arr[...,1]
        coeff[...,0]=np.where(intercept>=0,scaled(intercept,eps_inv),
                              scaled(intercept,lower_inv) if lower_inv is not None else -(2**60))
        return coeff

    @staticmethod
    def evaluate(arr,al,ar,ul,ur):
        v=arr[...,0].copy()
        if arr.shape[-1]>=3:v+=np.minimum(al*arr[...,2],ar*arr[...,2])
        if arr.shape[-1]>=4:v+=np.minimum(ul*arr[...,3],ur*arr[...,3])
        return v

    @lru_cache(8192)
    def line(self,al,ar,ul,ur):
        import numpy as np
        out={}; per_flag={}
        for key,arr in self.ordinary.items():
            original=self.evaluate(arr,al,ar,ul,ur).max(1)
            pack=self.evaluate(self.packing[key],al,ar,ul,ur).max(1)
            # Each entry is a normalized signed deficit with positive
            # price, so zero is a separate rigorous lower bound.
            assert int(np.maximum(pack,0).max(initial=0))*(self.unit//8)<2**62
            scores=np.maximum(np.maximum(original,0),np.maximum(pack,0)*(self.unit//8))
            idx,extra=self.extra[key]
            np.maximum.at(scores,idx,self.evaluate(extra,al,ar,ul,ur))
            out[key]=F(int(scores[self.ids[key]].min()),GRID*self.unit)
            per_flag[key]=scores[self.ids[key]]
            if key in self.krich:
                extra=self.evaluate(self.krich[key][0],al,ar,ul,ur).max(1)
                per_flag[key][:-1]=np.maximum(per_flag[key][:-1],extra)
                j,t=key
                removed=t*((F(3,10)+F(j,2))*self.eps_inv-F(3*j,2)-F(ar,GRID))
                per_flag[key][-1]=max(per_flag[key][-1],(removed*self.unit*GRID).__floor__())
            if key==(1,F(1)) and self.ksingle is not None:
                ix0,sc,_=self.ksingle
                per_flag[key][ix0]=max(per_flag[key][ix0],int(self.evaluate(sc,al,ar,ul,ur).min()))
            if key[0]==0 and self.kernel is not None:
                add=self.evaluate(self.kernel[0],al,ar,ul,ur).max(1)
                per_flag[key][:-1]=np.maximum(per_flag[key][:-1],add)
                omitted=(F(3,10)*self.eps_inv-F(ar,GRID))*self.unit*GRID
                per_flag[key][-1]=max(per_flag[key][-1],omitted.__floor__())
        for j in range(3):
            half=per_flag[j,F(1,2)]
            full=per_flag[j,F(1)]
            assert np.array_equal(self.ids[j,F(1,2)],self.ids[j,F(1)])
            emin=1/F(self.lower_inv) if self.lower_inv else F(0)
            emax=1/F(self.eps_inv)
            if self.total and (1-emin<=F(3,4) or F(ar,GRID)*emax<=(3*(1-emax)/2-1)):
                for (count,k),bank in self.total.items():
                    if count!=j:continue
                    lower={}
                    for t,arr in bank.items():
                        assert (GRID+ar+ur)*int(np.abs(arr).max(initial=0))<2**62
                        vals=GRID*arr[:,0]+np.minimum(al*arr[:,1],ar*arr[:,1])+np.minimum(ul*arr[:,2],ur*arr[:,2])
                        lower[t]=int(vals.max())
                    low=lower.get(F(0),0)
                    for t,vec in ((F(1,2),half),(F(1),full)):
                        floor=low+(int(t*ul*self.unit) if j==2 else 0)
                        vec[k]=max(vec[k],floor,lower.get(t,0))
            assert 8*(max(int(half.max()),int(full.max()))+ur*self.unit)<2**62
            for price in (F(1,2),F(4,7),F(5,8),F(3,4),F(7,8),F(1)):
                # Interpolate on each flag before minimizing. At j=2,
                # increasing the high price also pays on H_2>=u.
                d=price.denominator;i=(2*price-1)*d;assert i.denominator==1;i=int(i)
                mixed=(d-i)*half+i*full
                if price==F(3,4) and (j,price) in self.krich:
                    vv=self.evaluate(self.krich[j,price][0],al,ar,ul,ur).max(1)
                    assert d*int(np.maximum(vv,0).max(initial=0))<2**62
                    mixed[:-1]=np.maximum(mixed[:-1],d*np.maximum(vv,0))
                if j==2:
                    better=d*half+int(d*(price-F(1,2))*ul*self.unit)
                    mixed=np.maximum(mixed,better)
                def intercept(value):
                    inv=self.eps_inv if value>=0 else self.lower_inv
                    return None if inv is None else inv*value
                for kind,cap in self.cap.items():
                    if cap is None:continue
                    c=intercept(3-6*cap+F(3,8)*(j+2))
                    if c is None:continue
                    floor=(c+3-F(9,8)*(j+2)-F(ar,GRID)+F(ul,4*GRID))*min(1,4*price/3)
                    if j==2:floor+=max(0,price-F(3,4))*F(ul,GRID)
                    idx=self.flags[j,kind]
                    v=(floor*d*GRID*self.unit).__floor__()
                    mixed[idx]=np.maximum(mixed[idx],v)
                if j in self.low_max:
                    c=intercept(F(j-1,2))
                    assert c is not None
                    floor=(c+2-F(3*j,2))*(price if j else 1)
                    idx=self.low_max[j]
                    v=(floor*d*GRID*self.unit).__floor__()
                    mixed[idx]=np.maximum(mixed[idx],v)
                out[j,price]=F(int(mixed.min()),d*GRID*self.unit)
        for p,arr in self.small.items():
            values=self.evaluate(arr,al,ar,ul,ur).max(1)
            ordinary=F(max(0,int(values.min())),GRID*self.unit)
            # Source omitted-chart lower bound is p(3M-A-17/10),
            # with positive constant intercept 13/10.
            omitted=p*(F(13,10)*self.eps_inv-3-F(ar,GRID))
            out[2,p]=min(ordinary,max(0,omitted))
        return out

    @lru_cache(2048)
    def relative(self,al,ar,ul,ur):
        """Lower bounds on (5/2 minus the four signed outside scores)/epsilon."""
        out=[]
        for j in range(3):
            a,p,ix,v=self.rtables[j]
            # Zero deficit remains a valid support before subtracting
            # jM+(4-j)d-5/2; use this to clamp the negative sentinels.
            c=F(j-1,2)
            cap=c*(self.lower_inv if c>=0 else self.eps_inv)+2-F(3*j,2)
            floor=(-cap*GRID*8).__floor__()
            packed=np.maximum(self.evaluate(p,al,ar,ul,ur).max(1),floor)
            assert max(abs(int(packed.min())),abs(int(packed.max())))*(self.unit//8)<2**62
            scores=np.maximum(self.evaluate(a,al,ar,ul,ur).max(1),packed*(self.unit//8))
            np.maximum.at(scores,ix,self.evaluate(v,al,ar,ul,ur))
            vals=scores[self.ids[j,F(1)]]
            if (j,F(1)) in self.krich:
                more=self.evaluate(self.krich[j,F(1)][1],al,ar,ul,ur).max(1)
                vals[:-1]=np.maximum(vals[:-1],more)
                omitted=(F(4,5)*self.eps_inv-2-F(ar,GRID))*self.unit*GRID
                vals[-1]=max(vals[-1],omitted.__floor__())
            if j==1 and self.ksingle is not None:
                ix0,_,sc=self.ksingle
                vals[ix0]=max(vals[ix0],int(self.evaluate(sc,al,ar,ul,ur).min()))
            if j==0 and self.kernel is not None:
                add=self.evaluate(self.kernel[1],al,ar,ul,ur).max(1)
                vals[:-1]=np.maximum(vals[:-1],add)
                omitted=(F(4,5)*self.eps_inv-2-F(ar,GRID))*self.unit*GRID
                vals[-1]=max(vals[-1],omitted.__floor__())
            if j in self.low_max:
                vals[self.low_max[j]]=np.maximum(vals[self.low_max[j]],0)
            et=1/F(self.eps_inv);el=1/F(self.lower_inv)
            if 1-el<=F(3,4) or F(ar,GRID)*et<=F(1,2)-3*et/2:
                for (k,key),rows in self.rnew.items():
                    if k!=j:continue
                    assert (GRID+ar+ur)*int(np.abs(rows).max(initial=0))<2**62
                    vv=GRID*rows[:,0]+np.minimum(al*rows[:,1],ar*rows[:,1])+np.minimum(ul*rows[:,2],ur*rows[:,2])
                    vals[key]=max(vals[key],int(vv.max()))
            out.append(F(int(vals.min()),GRID*self.unit))
        return out


def matrix(slopes,box,emax,emin=F(0),coupled=False,joint=False,density=None,balanced=False):
    al,ar,ul,ur,zl,zr=box
    assert 0<=al<=ar<=2*GRID and 0<=ul<=ur<=2*GRID and zl<=zr
    ur=min(ur,ar)
    if ul>ur:return None
    a,u0,u1,z0,z1=[F(i,GRID) for i in (al,ul,ur,zl,zr)]
    if density is not None:
        assert emin>0
        wl,wh=density
        if wh<F(1,4):
            emin=max(emin,(F(1,4)-wh)/(1-3*wh))
        if wl>F(1,4):
            emin=max(emin,(4*wl-1)/(16*wl-3))
        if emin>emax:return None
        z0=min((w-F(1,4))/e for w in density for e in (emin,emax))
        z1=max((w-F(1,4))/e for w in density for e in (emin,emax))
    if coupled:
        if z1<-F(1,4):emin=max(emin,(1+1/(4*z1))/3)
        if z1<0:emax=min(emax,-1/(4*z1))
        if z0>F(1,4):emin=max(emin,(1-1/(4*z0))/4)
        if z0>0:emax=min(emax,1/(16*z0))
        if emin>emax:return None
    products=[e*z for z in (z0,z1) for e in (emin,emax)]
    if density is None:
        wl=max(F(0),F(1,4)+min(products));wh=min(F(5,16),F(1,4)+max(products))
    if wl>wh:return None
    baseline=F(1,8)+max(z*(1-3*e)/2 for z in (z0,z1) for e in (emin,emax))
    if density is not None:
        baseline=F(1,8)+max((w-F(1,4))*(1/e-3)/2 for w in density for e in (emin,emax))
    if baseline<=0 or wl*a>2*baseline:return None
    if slopes.kernel is not None and emin and emax<=F(1,4) and a-u1/2>=1/(2*emin)-F(3,2):
        return None
    if joint:
        if min(a/4-F(1,4)-z+(3+a)*e*z
               for z in (z0,z1) for e in (emin,emax))>=0:
            return None
        if density is not None and min(a*w-F(1,4)-(w-F(1,4))*(1/e-3)
                                       for w in density for e in (emin,emax))>=0:
            return None
    bounds=[F(1)]*5+[7*baseline]*9+[F(1)]*3+[4*baseline]*6
    rows=[];rhs=[]
    def add(weights,value=0):
        row=[F(0)]*23
        for i,x in weights:
            assert isinstance(x,(int,F));row[i]+=x
        assert isinstance(value,(int,F))
        rows.append(row);rhs.append(value)
    def block(start,values):return list(enumerate(values,start))
    def iv(weights,lo,hi):
        add(weights,hi);add([(i,-x) for i,x in weights],-lo)
    for j,c in enumerate((1,7,21,28)):
        iv([(k,comb(k,j)) for k in range(5)],c*wl**j,c*wh**j)
    add([(4,1)],7*wh**3)
    add([(4,-1)],-7*wl**4/(1-wl))
    if z0>=0:add([(4,1)],F(455,4096))
    for (k,t),g in slopes.fano.items():
        add([(k,g),(4+k,-t),(9+k,-1)])
    if emin>0:
        m,n=1-emax,1-emin
        # The maximum signed line dominates the mean of all lines through
        # a fixed high, either by the low-coefficient theorem or by A<=M-d.
        total_line=(n<=F(3,4) or F(ar,GRID)*emax<=(3*m/2-1))
        if total_line:
            hh=max(0,a+F(1,2)-1/(4*emin))
            if u1<2*hh:return None
            add([(k,-1) for k in range(5,9)],-7*wl*hh)
            lowfloor=max(0,a+2-F(3,4)/emin)
            add([(k,-1) for k in range(9,14)],-7*(1-wh)*lowfloor)
            if coupled:
                for k in range(3):
                    # Pair the four outside positions in the direction of
                    # the better inner high, or sum the six other lines.
                    b1=F(k-2,2)/emin+3-F(3*k,2)+2*a-u1
                    b2=(F(k,2)-F(4,3))/emin+4-F(3*k,2)+4*a/3
                    add([(14+k,max(0,b1,b2)),(17+k,-1),(20+k,-1)])
        if n<=F(3,4) and a>F(5,8)/emin-F(3,2):
            return None
        if F(71,100)<=m and n<=F(37,50):
            f0=max(0,7*(F(1,2)+(F(1,2)-F(313,500))/emin))
            add([(0,f0),(9,-1)])
        import r25_flat_sparse_verify as old
        pieces={1:((F(71,100),F(9,10),(F(127,200),0)),),**old.PIECES}
        for k,spans in pieces.items():
            if m<spans[0][0] or n>spans[-1][1]:continue
            # A proved raw local mean <= a+bM yields a deficit >=
            # kM+(7-k)d-7(a+bM). Divide by 1-M before bounding each piece.
            floor=min((k*x+(7-k)*(1-x/2)-7*(ip+sl*x))/(1-x)
                      for ll,rr,(ip,sl) in spans if max(m,ll)<=min(n,rr)
                      for x in (max(m,ll),min(n,rr)))
            add([(k,max(0,floor)),(4+k,-1),(9+k,-1)])
        if wl>F(19,64):add([(4,-1)],-7*F(208,125)*wl**4)
    H=range(5,9);L=range(9,14)
    for ids,fun,lo,hi in [
        (H,lambda k:k-1,6*wl,6*wh),
        (L,lambda k:k,6*wl,6*wh),
        (H,lambda k:comb(k-1,2),12*wl*wl,12*wh*wh),
        (L,lambda k:comb(k,2),12*wl*wl,12*wh*wh+3*wh)]:
        st=4 if ids==H else 9
        add([(i,fun(i-st)-hi) for i in ids]);add([(i,lo-fun(i-st)) for i in ids])
    from rooted import initial
    ceil_grid=lambda v:F(-(-v.numerator*16384//v.denominator),16384)
    hc=initial(3,ceil_grid(wh))
    add([(i,int(i==8)-4*hc) for i in H])
    add([(i,int(i==5)-initial(3,ceil_grid(1-2*wl))) for i in H])
    # X=7 E[l_x a_x], Y=7 E[l_x a_x^2], Z=7 E[l_x t_x].
    # Coefficientwise enclosures below are only on nonnegative variables.
    ixlo=[F(comb(k,2),3)-4*wh**2 for k in range(5)]
    ixhi=[F(comb(k,2),3)-4*wl**2 for k in range(5)]
    iy=[0,0,0,0,F(1,3)]
    def mullo(lo,hi):
        return min(wl*lo,wh*lo,wl*hi,wh*hi)
    def mulhi(lo,hi):
        return max(wl*lo,wh*lo,wl*hi,wh*hi)
    wxlo=[mullo(x,y) for x,y in zip(ixlo,ixhi)]
    wxhi=[mulhi(x,y) for x,y in zip(ixlo,ixhi)]
    izlo=[F(comb(k,3),4)-3*x for k,x in enumerate(wxhi)]
    izhi=[F(comb(k,3),4)-3*x for k,x in enumerate(wxlo)]
    add(block(9,[y-x for x,y in zip(wxhi,iy)]))
    for t in (wl/4,wl/2,3*wl/4,wl):
        add(block(9,[2*t*x-t*t-y for x,y in zip(ixlo,iy)]))
    add(block(9,[-x for x in izhi]))
    add(block(9,[x-hc for x in izlo]))
    add(block(9,[z-wh**2+2*x-y for z,x,y in zip(izlo,wxlo,iy)]))
    add([(8,-F(1,2)),(4,a)]+block(9,[-y for y in iy]))
    add([(i,-2*wh**2) for i in H]+[(8,F(1,2)),(4,-a)]+
        block(9,[y-x for x,y in zip(wxhi,iy)]),-7*a*wl**3)
    if coupled and emin>0:
        # Bob may optimize the two orientations of each fixed unordered
        # pair. This preserves all raw scores and makes q-s<=2, s>=-2.
        ch=F(5,2)/emin-F(3,2)
        cl=F(5,2)/emin+F(1,2)
        def high_comp(co):
            add([(k+1,(k+1)*ch*t) for k,t in enumerate(co)]+block(5,[-t for t in co]))
        def low_comp(co,extra=(),bound=0):
            add([(k,(7-k)*cl*t) for k,t in enumerate(co)]+block(9,[-t for t in co])+list(extra),bound)
        for k in range(5):
            if k:add([(4+k,1),(k,-k*ch)])
            add([(9+k,1),(k,-(7-k)*cl)])
        for k in range(3):
            add([(17+k,1),(14+k,-k*ch)])
            add([(20+k,1),(14+k,-(4-k)*cl)])
        high_comp([int(k==4)-4*hc for k in range(1,5)])
        high_comp([int(k==1)-initial(3,ceil_grid(1-2*wl)) for k in range(1,5)])
        low_comp([y-x for x,y in zip(wxhi,iy)])
        low_comp([-x for x in izhi]);low_comp([x-hc for x in izlo])
        low_comp([z-wh**2+2*x-y for z,x,y in zip(izlo,wxlo,iy)])
        for t in (wl/4,wl/2,3*wl/4,wl):
            low_comp([2*t*x-t*t-y for x,y in zip(ixlo,iy)])
        add(block(9,izlo)+[(4,cl)],7*cl*wh**3)
        low_comp(izlo,[(4,cl)],7*cl*wh**3)
    if z0>=0:
        add([(i,-1) for i in H],-7*z0*(1-F(7,2)*emax))
        # The same delta*z occurs in the line-count expectation and in
        # the high five-circuit penalty: 4*delta*z=E(j-1).
        add([(i,-1) for i in H]+[(14+j,-F(49,8)*(j-1)) for j in range(3)],-7*z0)
        # Remove precisely |E|-|G|/4 full five-point fibers (none
        # when w=1/4). Their high mass is 5 delta*z and their normalized
        # deficit is at least z(1-7 delta/2). The line lower A also
        # applies to pairs drawn from the surviving high set.
        add([(i,-2) for i in H]+[(i,-1) for i in L]+
            [(14+j,-7*(4*a+7)*F(j-1,4)) for j in range(3)],
            -7*(a/4+2*z0))
        if wl>F(9,32):
            add([(i,-1) for i in H]+[(14+j,-F(21,8)*(j-1)) for j in range(3)],
                -7*(1/(32*emax)-F(1,8)+z0/2))
    add([(i,-2) for i in H]+[(i,-1) for i in L],-7*wl*a)
    add([(i,-6*wh) for i in H]+[(9+k,12*wl**2-comb(k,2)) for k in range(5)],-21*wl**2*a)
    iv([(i,1) for i in (14,15,16)],1,1)
    iv([(15,1),(16,2)],4*wl,4*wh)
    if slopes.kernel is not None:
        # Translate all highs by the better of the two fixed high points.
        add([(k,-1) for k in (*H,*L)]+[(14+j,F(7,4)*max(0,a-u1/2)*j) for j in range(3)])
    if slopes.use_relative:
        rho=slopes.relative(al,ar,ul,ur)
        # All distributions on outside counts with the indicated mean
        # are bounded by the lower polygon through the three price points.
        worst=[]
        for mean in {4*wl,4*wh,F(1)}:
            if not 4*wl<=mean<=4*wh:continue
            for i in range(3):
                for j in range(i+1,3):
                    if i<=mean<=j:
                        worst.append(((j-mean)*rho[i]+(mean-i)*rho[j])/(j-i))
        if min(worst)>=0:return None
        for mask in range(1,8):
            terms=[]
            for j in range(3):
                if mask&(1<<j):terms.append((14+j,rho[j]))
                else:
                    c=F(j-1,2)
                    threshold=c/(emin if c>=0 else emax)+2-F(3*j,2)
                    terms.extend(((14+j,-threshold),(17+j,1),(20+j,1)))
            add(terms)
    if joint and emin:
        # Both samplers use the very same w. Keep the shared first
        # moment especially when the possible w is close to zero.
        iv([(k,4*k) for k in range(5)]+[(14+j,-7*j) for j in range(3)],0,0)
        for k,fac in ((2,21),(3,28)):
            for t in (wl,(wl+wh)/2,wh):
                add([(j,-comb(j,k)) for j in range(5)]+
                    [(14+j,fac*k*t**(k-1)*j/4)for j in range(3)],fac*(k-1)*t**k)
            sec=sum(wl**h*wh**(k-1-h) for h in range(k))
            add([(j,comb(j,k)) for j in range(5)]+
                [(14+j,-fac*sec*j/4)for j in range(3)],fac*(wl**k-sec*wl))
        add([(i,-2) for i in H]+[(i,-1) for i in L]+
            [(14+j,F(7,4)*a*j) for j in range(3)])
        # On the strict score premise the next two upper bounds hold
        # simultaneously. The second is also the second closing objective.
        cc=F(7,8)*(1/(emin if z0>=0 else emax)-3)
        add([(i,1) for i in (*H,*L)]+[(14+j,-cc*(j-1)) for j in range(3)],F(7,8))
        add([(i,1) for i in (*H,*L)]+[(14+j,F(21,8)*(j-1)) for j in range(3)],
            F(7,8)+F(7,2)*z1)
        if z0>=0:
            rate=1/emax-F(7,2)
            add([(i,-1) for i in H]+[(14+j,F(7,4)*rate*(j-1)) for j in range(3)])
            add([(i,-2) for i in H]+[(i,-1) for i in L]+
                [(14+j,7*(F(1,2)*rate*(j-1)-a*j)) for j in range(3)],-F(35,4)*a)
    for ids,group in ((H,17),(L,20)):
        iv([(i,-F(4,7)) for i in ids]+[(group+k,1) for k in range(3)],0,0)
    add([(17,1)])
    for (j,t),val in slopes.line(al,ar,ul,ur).items():
        add([(14+j,val),(17+j,-t),(20+j,-1)])
    for j in (1,2):
        add([(14+j,2*a-u1),(17+j,-(2 if j==1 else 1)),(20+j,-1)])
    add([(16,u0),(19,-1)])
    # Every two-high line has normalized ordinary deficit >=a, and
    # the total cost variables are bounded independently on this premise.
    for j in (1,2):
        add([(14+j,j*a),(17+j,-2),(20+j,-j)])
    add([(16,2*a),(19,-2),(22,-1)])
    # The score target uses that same identity, without relaxing the
    # delta*z term separately in the objective and five-circuit row.
    target=F(1,8)+z1/2
    alt=None
    if joint and emin:
        c2=[0]*5+[1]*9+[0]*9
        for j in range(3):c2[14+j]=-cc*(j-1)
        alt=c2,F(7,8)
    if balanced:
        assert emin and coupled and joint
        # Use finite pointwise caps and exact count factorial moments
        # before pricing rational residuals, including the rare groups.
        for j in range(1,5):
            bounds[j]=min([bounds[j]]+
                          [c*wh**k/comb(j,k) for k,c in ((1,7),(2,21),(3,28)) if k<=j])
        bounds[4]=min(bounds[4],7*wh**3)
        for j in range(5):
            if j:bounds[4+j]=min(bounds[4+j],j*ch*bounds[j])
            bounds[9+j]=min(bounds[9+j],(7-j)*cl*bounds[j])
        for j in range(3):
            if j:bounds[14+j]=min(bounds[14+j],4*wh/j)
            bounds[17+j]=min(bounds[17+j],j*ch*bounds[14+j])
            bounds[20+j]=min(bounds[20+j],(4-j)*cl*bounds[14+j])
        shifts={0:max(F(0),1-7*wh),14:max(F(0),1-4*wh),16:max(F(0),4*wl-1)}
        for j,y in shifts.items():bounds[j]-=y
        assert min(bounds)>=0
        rhs=[q-sum(row[j]*y for j,y in shifts.items()) for row,q in zip(rows,rhs)]
        target-=F(3,8)*(shifts[16]-shifts[14])
        alt=(alt[0],alt[1]-sum(alt[0][j]*y for j,y in shifts.items()))
    return rows,rhs,bounds,target,alt
