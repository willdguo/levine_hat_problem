"""Conditional exterior support profiles from fixing the H plane, for counts zero through four."""

from collections import defaultdict
from functools import lru_cache
from fractions import Fraction as F
from math import lcm
import json

import numpy as np

from r24_anchor_verify import linear_group
from r24_flat_verify import ROOT, lift, physical, SIMPLEX, span
from r25_flat_tilt_verify import all_flags
from r25_signed_dense_four_catalogue import four_high_orbits
from r25_signed_dense_kernel import ORDINARY as FOUR_STORE, REGIMES as FOUR_REGIMES
from r26_dense_kernel_type import inner_type
from r26_dense_signed_wide import CAP as WIDE_CAP, END as WIDE_END
from r26_dense_outer_clip import START, END, SIGNED, SIGNED_CAP, STORE, SCALE, WEIGHTS, tilted_line


def parity_rows(basis):
    words=np.bitwise_xor.outer([lift(s) for s in span(basis)],SIMPLEX)
    return 1-2*((words[:,:,None]>>np.arange(15))&1)


def constraints(a,pairs,selected):
    units=np.eye(15,dtype=np.int64);anchor=units[a-1]
    normals=[*list(units-anchor),-anchor,anchor];rhs=[F(0)]*17
    for j,(v,w) in enumerate(pairs):
        sign=-1 if j in selected else 1
        normals.append(sign*(anchor+units[v-1]+units[w-1]));rhs.append(F(2*sign))
    return np.asarray(normals),rhs


def support_line(records,rows,a,h,k,pairs,selected,normals,rhs,lam):
    hw=[F(1,6) if v!=a and (v&h).bit_count()%2==0 else F(0) for v in range(1,16)]
    cw=[F(0)]*15
    for j,(v,w) in enumerate(pairs):
        if (v&h).bit_count()%2:
            cw[v-1]=cw[w-1]=F(1,8)+(lam/2 if j not in selected else 0)
    upper=[];hmax=[]
    for st,d in records:
        t=F(st);z=[F(d.get(str(i),0)) for i in range(24)]
        b,s=tilted_line(rows,normals,rhs,a,hw,cw,4-k,lam,z,t)
        if t==F(1,2):
            hmax.append((2*b-F(1,2),2*s-F(1,4)))
        else:
            scale=F(1,2)-t
            upper.append(((b-t/2)/scale,(s-t/4)/scale,-F(1,2)/scale))
    return upper,hmax


def rounded_arrays(entries):
    n=max(len(a) for a,b in entries); nh=max([1]+[len(b) for a,b in entries]);
    upper=np.full((len(entries),n,3),[8*SCALE,0,0],dtype=np.int64)
    hcap=np.full((len(entries),nh,2),[8*SCALE,0],dtype=np.int64)
    for j,(us,hs) in enumerate(entries):
        # A kernel bin lower endpoint may be negative. Rounding the H coefficient
        # downwards instead would fail when that endpoint is positive, so store
        # both its upward-rounded value and a uniform error for H >= -7.
        upper[j,:len(us)]=[[-((-b*SCALE)//1)+7,-((-s*SCALE)//1),-((-t*SCALE)//1)] for b,s,t in us]
        if hs:
            hcap[j,:len(hs)]=[[-((-b*SCALE)//1),-((-s*SCALE)//1)] for b,s in hs]
    return upper,hcap


class ConditionalProfiles(dict):
    """Mark opt-in interval coverage without changing any of the historical rows."""
    extended=False
    lower=None


@lru_cache(None)
def profiles(extended=False):
    if extended:
        # Every ordinary dual is affine in the actual M. The independent wide
        # signed replay checks all ten special marks, including both k=4 orbits.
        assert WIDE_CAP<=SIGNED_CAP
        out=ConditionalProfiles(profiles())
        out.extended=True
        return out
    cert=json.loads(STORE.read_text()); signed=set(json.loads(SIGNED.read_text()));modes=defaultdict(list);group=linear_group()
    def record(kind,k,lam,raw,us=(),hs=()):
        # C-lambda L <= C <= d + k(M-d)/4 and the raw total supplies a second bound.
        flag=[(1-F(k,4),-F(1,2)+F(3*k,8),F(0)),raw,*us]
        modes[kind,k,lam].append((flag,hs))
    for key,tag in json.loads((ROOT/'r24_flat_certificates.json').read_text()).items():
        if tag in ('signed','no-cover'):
            continue
        basis=tuple(map(int,key.split(',')))
        if not physical(basis):
            continue
        rows=parity_rows(basis);leader=F(int(rows.sum(2).max(1).sum()),len(rows))
        for a,pairs,selected in all_flags(basis,group):
            k=len(selected)
            if k not in (1,2,3):continue
            normals,rhs=constraints(a,pairs,selected)
            for h in range(1,16):
                if (h&a).bit_count()%2 or any(not ((h&pairs[j][0]).bit_count()%2) for j in selected):continue
                kind=inner_type(basis,a,h);mark='/'.join((key,str(a),str(h)))
                for lam in WEIGHTS:
                    if mark in signed:
                        record(kind,k,lam,(2*SIGNED_CAP,F(0),F(-1)))
                    else:
                        label='/'.join((str(lam),mark,','.join(map(str,selected))))
                        us,hs=support_line(cert.get(label,()),rows,a,h,k,pairs,selected,normals,rhs,lam)
                        record(kind,k,lam,(leader/8,-F(1,8),-F(3,4)),us,hs)
    four=json.loads(FOUR_STORE.read_text());a=1;h=8;pairs=[(v,v+1) for v in range(2,16,2)];selected=[3,4,5,6];normals,rhs=constraints(a,pairs,selected)
    for basis,tag in four_high_orbits():
        kind=inner_type(basis,a,h)
        if tag=='old-signed':
            record(kind,4,F(0),(F(14*9,16*8),F(0),-F(3,4)));continue
        if tag=='new-signed':
            record(kind,4,F(0),(2*SIGNED_CAP,F(0),F(-1)));continue
        key=','.join(map(str,basis));records=[four[f'{j}/{key}'] for j in range(len(FOUR_REGIMES)) if f'{j}/{key}' in four]
        if 'no-cover' in records:
            assert not physical(basis);continue
        rows=parity_rows(basis);leader=F(int(rows.sum(2).max(1).sum()),len(rows))
        us,hs=support_line(records,rows,a,h,4,pairs,selected,normals,rhs,F(0))
        record(kind,4,F(0),(leader/8,-F(1,8),-F(3,4)),us,hs)
    out=ConditionalProfiles((key,rounded_arrays(entries)) for key,entries in modes.items())
    return out


def bounds(data,m,n,hlo,hhi,kind,k,lam=F(1,4)):
    """Bound the conditional C score minus lam times total exterior low deficit.

    The box uses M in [m,n] and the local kernel score in [hlo,hhi]. The
    kernel type is the integer returned by inner_type. None excludes that mode.
    For counts below four the catalogue complement is always retained.
    """
    bound_end=getattr(data,"upper",None) or (WIDE_END if getattr(data,"extended",False) else END)
    bound_start=getattr(data,"lower",None) or START
    assert bound_start<=m<=n<=bound_end and -7<=hlo<=hhi<=1
    if k==0:
        return 1-m/2
    if k==4:lam=F(0)
    elif lam not in WEIGHTS:raise ValueError(lam)
    # Every unlisted regular syndrome has leader <= 19/2. Include the older
    # omitted-position signed exceptions here too, since M+14(9/16) <= 19/2.
    fallback=None if k==4 else min(max(1-x/2+k*(3*x/2-1)/4 for x in (m,n)),
                                   (F(19,2)-m-6*hlo)/8)
    pair=data.get((kind,k,lam))
    if pair is None:return fallback
    upper,hh=pair;den=lcm(m.denominator,n.denominator,hlo.denominator)
    a,b,c=map(int,(m*den,n*den,hlo*den)); size=max(np.abs(upper).max(),np.abs(hh).max())
    assert int(size)*den*12 < 2**62
    H=(den*hh[...,0]+np.maximum(a*hh[...,1],b*hh[...,1])).min(1)
    alive=H>=c*SCALE
    if not np.any(alive):return fallback
    # All weights of H in these upper supports are nonpositive.
    arr=upper[alive]; total=(den*arr[...,0]+np.maximum(a*arr[...,1],b*arr[...,1])+c*arr[...,2]).min(1)
    ans=F(int(total.max()),den*SCALE)
    return ans if fallback is None else max(ans,fallback)


if __name__=='__main__':
    data=profiles();print('Conditional profiles verified:',len(data), 'modes.')
