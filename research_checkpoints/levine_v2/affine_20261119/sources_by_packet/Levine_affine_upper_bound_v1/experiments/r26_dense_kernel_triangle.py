"""Four-generator supports conditioned on the three physical triangle lifts in kernel type 3855."""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from math import lcm
from pathlib import Path
import gzip
import json
import sys

import numpy as np

from r24_anchor_verify import discover, linear_group
from r24_flat_verify import ROOT, lift, physical
from r25_flat_tilt_verify import all_flags
from r26_dense_conditional import constraints, parity_rows
from r26_dense_kernel_type import inner_type
from r26_dense_signed_marks import CENTERED, centered_bound
from r26_dense_outer_clip import END, SCALE, SIGNED, SIGNED_CAP, START

STORE=Path(__file__).with_name('r26_dense_kernel_triangle_duals.json.gz')
PRICES=(F(0),F(1,4),F(3,4))
GRID=tuple(F(i,1000) for i in (716,735,750,770,780,800,817,835,855,880))
TRIGRID=tuple(F(i,100) for i in (0,20,33,40,46,50,53,56,58,60,62,64,66,68,70,72,75,78,82,88))
V=np.eye(15,dtype=np.int64)


def triangle(basis,a,h):
    inn=[v for v in range(1,16) if v!=a and (v&h).bit_count()%2==0]
    sy=list(map(lift,basis))
    matches=[line for line in combinations(inn,3) if not (line[0]^line[1]^line[2]) and
             not any(sum((s>>(v-1))&1 for v in line)%2 for s in sy)]
    assert len(matches)==1
    rest={a}|(set(inn)-set(matches[0]))
    # The four complementary positions are a linear dependence in the
    # source and physically unmatched. Their correlations sum to at most 3.
    assert len(rest)==4 and np.bitwise_xor.reduce(tuple(rest))==0
    assert any(sum((s>>(v-1))&1 for v in rest)%2 for s in sy)
    return inn,matches[0]


def build(generate=False, marked=False):
    src={} if generate else json.loads(gzip.decompress(STORE.read_bytes()))
    centered=set(json.loads(CENTERED.read_text()));signed=set(json.loads(SIGNED.read_text()));group=linear_group();profiles=defaultdict(list);used=set()
    for key,tag in json.loads((ROOT/'r24_flat_certificates.json').read_text()).items():
        b=tuple(map(int,key.split(',')))
        if tag in ('signed','no-cover') or not physical(b):continue
        rows=parity_rows(b);leader=F(int(rows.sum(2).max(1).sum()),len(rows))
        for a,pairs,selected in all_flags(b,group):
            k=len(selected)
            if k not in ((1,2,3,4) if marked else (2,3,4)):continue
            nr,rb=constraints(a,pairs,selected)
            for h in range(1,16):
                if (h&a).bit_count()%2 or any(not ((h&pairs[j][0]).bit_count()%2) for j in selected) or inner_type(b,a,h)!=3855:continue
                inn,tri=triangle(b,a,h);iv=V[np.array(inn)-1].sum(0);tv=V[np.array(tri)-1].sum(0)
                normals=np.vstack([nr,-iv,-tv,tv]);rhs=[*rb,F(0),F(0),F(0)]
                mark=f'{key}/{a}/{h}'
                ext=[v for v in range(1,16) if (h&v).bit_count()%2]
                ci=V[np.array(ext)-1].sum(0)
                lows=[v-1 for j,pair in enumerate(pairs) if pair[0] in ext and j not in selected for v in pair]
                li=V[lows].sum(0) if lows else ci*0
                for lam in PRICES if k<4 else (F(0),):
                    label=f'{mark}/{",".join(map(str,selected))}/{lam}'
                    # Objective is eight times C-lambda L plus 8 lambda(4-k)d.
                    obj=[F(int(x))+4*lam*int(y) for x,y in zip(ci,li)]
                    lines=[(1-F(k,4),-F(1,2)+F(3*k,8),F(0),F(0)),
                           (leader/8,-F(1,8),-F(3,4),F(0))]
                    if mark in signed:lines.append((2*SIGNED_CAP,F(0),F(-1),F(0)))
                    def unpack(z):
                        assert len(z)==27 and min(z)>=0
                        den=lcm(*(v.denominator for v in z+obj))
                        vec=np.array([int(v*den) for v in obj])-np.array([int(v*den) for v in z])@normals
                        assert len(rows)*sum(abs(int(i)) for i in vec)<2**62
                        s=F(int((rows@vec).max(1).sum()),den*len(rows))+sum(v*w for v,w in zip(z,rb))
                        return s/8-lam*(4-k),(z[16]-z[15])/8+lam*(4-k)/2,-6*z[24]/8,3*(z[26]-z[25])/8
                    if generate:
                        recs=[]
                        for m in GRID:
                            d=1-m/2
                            for hh in (d-F(1,20),d-F(1,25),d-F(1,40),d-F(1,100)):
                                for tt in TRIGRID:
                                    if tt<2*hh-m-F(1,50) or tt>m+F(1,100) or min(c+s*m+r*hh+q*tt for c,s,r,q in lines)<F(675,1000):continue
                                    rr=list(rhs);rr[15:17]=[-m,m];rr[24:]=[-6*hh,-3*tt,3*tt]
                                    z=discover(rows,normals,rr,obj)
                                    rec={str(i):str(v) for i,v in enumerate(z) if v}
                                    if rec not in recs:
                                        recs.append(rec);lines.append(unpack(z))
                        if recs:src[label]=recs
                    elif label in src:
                        lines.extend(unpack([F(rec.get(str(i),0)) for i in range(27)]) for rec in src[label])
                    if label in src:used.add(label)
                    profiles[k,lam].append((lines,mark in centered,(b,a,h,tuple(selected))))
    assert used==set(src)
    if generate:
        STORE.write_bytes(gzip.compress(json.dumps(src,separators=(',',':')).encode(),mtime=0))
    if marked:
        return profiles
    data={}
    for mode,flag_records in profiles.items():
        flags=[(lines,center) for lines,center,_ in flag_records]
        arr=np.full((len(flags),max(len(lines) for lines,center in flags),4),[20*SCALE,0,0,0],dtype=np.int64)
        for j,(lines,center) in enumerate(flags):
            arr[j,:len(lines)]=[[int(-((-i*SCALE)//1)) for i in line] for line in lines]
            # H >= -7 and the triangle parity mean >= -1.
            arr[j,:len(lines),0]+=8
        data[mode]=arr,np.asarray([center for lines,center in flags],dtype=bool)
    return data


@lru_cache(None)
def profiles():
    return build()


def bounds(data,m,n,hlo,hhi,tlo,thi,k,lam=F(0),slope=F(0)):
    """Upper bound C-lambda L+slope H in kernel type 3855 and a fixed triangle-score bin."""
    assert START<=m<=n<=END and -7<=hlo<=hhi<=1 and -1<=tlo<=thi<=1
    tlo=max(tlo,2*hlo-min(n,1-m/3));thi=min(thi,n)
    if tlo>thi:return F(-100)
    dcap=max(1-x/2+k*(3*x/2-1)/4 for x in (m,n))
    dcap+=max(slope*hlo,slope*hhi)
    if k<2:return dcap
    if k==4:lam=F(0)
    assert lam in PRICES
    fallback=min(dcap,(F(19,2)-m)/8+max((slope-F(3,4))*h for h in (hlo,hhi)))
    arr,center=data[k,lam]
    den=lcm(*(v.denominator for v in (m,n,hlo,hhi,tlo,thi)))
    a,b,lo,hi,l,r=[int(x*den) for x in (m,n,hlo,hhi,tlo,thi)]
    sd=int(slope*SCALE);assert sd==slope*SCALE
    assert (int(np.abs(arr).max())+abs(sd))*den*12<2**62
    ups=den*arr[...,0]+np.maximum(a*arr[...,1],b*arr[...,1])+np.maximum(lo*(arr[...,2]+sd),hi*(arr[...,2]+sd))+np.maximum(l*arr[...,3],r*arr[...,3])
    caps=ups.min(1)
    center_cap=centered_bound(m,n)
    if center_cap is not None:
        limit=(2*center_cap+max((slope-1)*h for h in (hlo,hhi)))*den*SCALE
        caps[center]=np.minimum(caps[center],-((-limit.numerator)//limit.denominator))
    return min(dcap,max(fallback,F(int(caps.max()),den*SCALE)))

@lru_cache(2048)
def mean_profiles(m,n,hlo,hhi,lam=F(0),slope=F(0)):
    """Conditional count supports at each possible fixed triangle mean."""
    data=profiles()
    lower=max(-F(1),2*hlo-min(n,1-m/3))
    knots=sorted(set([lower,n,*[F(j,100) for j in range(0,95,2) if lower<F(j,100)<n]]))
    if len(knots)<2:return ()
    den=lcm(*(v.denominator for v in (m,n,hlo,hhi,*knots)))
    a,b,lo,hi=[int(v*den) for v in (m,n,hlo,hhi)]
    t=np.asarray([int(v*den) for v in knots],dtype=np.int64)
    sd=int(slope*SCALE);assert sd==slope*SCALE
    center_cap=centered_bound(m,n)
    raw=(F(19,2)-m)/8+max((slope-F(3,4))*h for h in (hlo,hhi))
    rows=[]
    for k in range(5):
        cap=max(1-x/2+k*(3*x/2-1)/4 for x in (m,n))+max(slope*hlo,slope*hhi)
        if k<2:
            rows.append([cap]*(len(knots)-1))
            continue
        arr,center=data[k,F(0) if k==4 else lam]
        assert (int(np.abs(arr).max())+abs(sd))*den*12<2**62
        start=den*arr[...,0]+np.maximum(a*arr[...,1],b*arr[...,1])+np.maximum(lo*(arr[...,2]+sd),hi*(arr[...,2]+sd))
        values=(start[None,:,:]+np.maximum(t[:-1,None,None]*arr[...,3],t[1:,None,None]*arr[...,3])).min(2)
        if center_cap is not None:
            bound=(2*center_cap+max((slope-1)*h for h in (hlo,hhi)))*den*SCALE
            limit=-((-bound.numerator)//bound.denominator)
            values[:,center]=np.minimum(values[:,center],limit)
        rows.append([min(cap,max(min(cap,raw),F(int(v),den*SCALE))) for v in values.max(1)])
    return tuple(zip(*rows))


def mean_bound(profile,p,q,prior=None):
    """Bound E[C-lambda L+slope H] on a type-3855 H bin, for exterior density p..q."""
    assert 0<=p<=q<=1
    lo,hi=4*p,4*q
    # Two-point distributions suffice for a fixed first moment. With a free
    # first moment in [lo,hi], also include all feasible one-point laws.
    candidates=[(j,j,F(0)) for j in range(5) if lo<=j<=hi]
    for x in set((lo,hi)):
        for i in range(4):
            for j in range(i+1,5):
                if i<x<j:candidates.append((i,j,(x-i)/(j-i)))
    assert candidates
    if prior is not None:
        profile=[tuple(min(c,d) for c,d in zip(row,prior)) for row in profile]
    return max(row[i]+f*(row[j]-row[i]) for row in profile for i,j,f in candidates)


def mean_envelope(profile):
    """Precompute the undominated two-point laws on each unit count interval."""
    pieces=[]
    for k in range(4):
        lines=set()
        for flag in set(profile):
            for i in range(k+1):
                for j in range(k+1,5):
                    slope=(flag[j]-flag[i])/(j-i)
                    left=flag[i]+(k-i)*slope
                    lines.add((left,left+slope))
        # Decreasing left value: a line with no larger right value than
        # a retained line lies below it throughout the closed interval.
        keep=[]; greatest=None
        for left,right in sorted(lines,reverse=True):
            if greatest is None or right>greatest:
                keep.append((left,right-left));greatest=right
        pieces.append(tuple(keep))
    return tuple(pieces)


def envelope_bound(pieces,p,q):
    candidates=[]
    for k,lines in enumerate(pieces):
        lo=max(F(0),4*p-k);hi=min(F(1),4*q-k)
        if lo<=hi:
            candidates.extend(left+slope*(hi if slope>=0 else lo) for left,slope in lines)
    return max(candidates)


if __name__=='__main__':
    data=build('--generate' in sys.argv)
    for j in (60,65,68,70,72,74,76,78):
        print(j,[round(float(bounds(data,F(4,5),F(4,5),F(57,100),F(58,100),F(j,100),F(j+1,100),k)),5) for k in (2,3,4)],flush=True)
    print('Verified type 3855 triangle-score conditional profiles.',flush=True)
