"""Exact lower supports for a three-high exterior coset, by fixed inner graph type."""

from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
from math import lcm
from pathlib import Path
import gzip
import json
import sys

import numpy as np

from r24_anchor_verify import discover, linear_group
from r24_flat_verify import ROOT, physical
from r25_flat_tilt_verify import all_flags
from r26_dense_conditional import constraints, parity_rows
from r26_dense_kernel_type import inner_type
from r26_dense_outer_clip import END, SCALE, SIGNED, SIGNED_CAP, START

STORE=Path(__file__).with_name('r26_dense_asymmetric_duals.json.gz')
PRICES=((2,F(1,2)),(2,1),(4,F(1,4)),(4,F(1,2)),(4,1),(4,2))
GRID=tuple(F(i,1000) for i in (716,750,770,780,800,817,840,875,930))


def raw(leader,k,c):
    return c*(7-k-leader/2),c*(F(3*k,2)-3)


def build(generate=False):
    stored={} if generate else json.loads(gzip.decompress(STORE.read_bytes()))
    marks=set(json.loads(SIGNED.read_text()));result=defaultdict(list); used=set()
    group=linear_group()
    for key,tag in json.loads((ROOT/'r24_flat_certificates.json').read_text()).items():
        basis=tuple(map(int,key.split(',')))
        if tag in ('no-cover','signed') or not physical(basis):
            continue
        rows=parity_rows(basis);leader=F(int(rows.sum(2).max(1).sum()),len(rows))
        for a,pairs,selected in all_flags(basis,group):
            k=len(selected)
            if k!=3:continue
            normals,rhs=constraints(a,pairs,selected)
            for h in range(1,16):
                if (h&a).bit_count()%2 or any(not ((h&pairs[j][0]).bit_count()%2) for j in selected):
                    continue
                kind=inner_type(basis,a,h);mark=f'{key}/{a}/{h}'
                for i,(ell,tau) in enumerate(PRICES):
                    label=f'{mark}/{",".join(map(str,selected))}/{i}'
                    ell,tau=F(ell),F(tau)
                    w=[F(0)]*15
                    for j,(u,v) in enumerate(pairs):
                        w[u-1]=w[v-1]=1 if (h&v).bit_count()%2==0 else tau if j in selected else ell
                    intercept=3+ell*(4-k);slope=tau*k-intercept/2
                    def lower(z):
                        assert min(z)>=0 and len(z)==24
                        den=lcm(*(F(v).denominator for v in w+z))
                        coeff=np.array([int(v*den) for v in w])-np.array([int(v*den) for v in z])@normals
                        assert sum(abs(int(x)) for x in coeff)*len(rows)<2**62
                        upper=F(int((rows@coeff).max(1).sum()),len(rows)*den)+sum(x*y for x,y in zip(z,rhs))
                        return intercept-upper/2,slope-(z[16]-z[15])/2
                    lines=[(F(0),F(0)),raw(leader,k,min(1,ell,tau)),lower([F(0)]*24)]
                    if mark in marks:
                        # (H+C)/2 = d + k(M-d)/8 - R/6 - (L+A)/8.
                        c=6*min(1,4*ell/3,4*tau/3)
                        lines.append((c*(1-F(k,8)-SIGNED_CAP),c*(-F(1,2)+F(3*k,16))))
                    if generate:
                        records=[]
                        for m in GRID:
                            if max(b+s*m for b,s in lines)>=F(3,4):continue
                            v=list(rhs); v[15:17]=[-m,m]
                            z=discover(rows,normals,v,w)
                            record={str(j):str(x) for j,x in enumerate(z) if x}
                            if record not in records:
                                records.append(record);lines.append(lower(z))
                        if records:stored[label]=records
                    elif label in stored:
                        lines.extend(lower([F(rec.get(str(j),0)) for j in range(24)]) for rec in stored[label])
                    if label in stored:used.add(label)
                    result[kind,k,i].append(lines)
    assert set(stored)==used
    assert sum(len(x) for x in result.values())==497*len(PRICES)
    if generate:
        STORE.write_bytes(gzip.compress(json.dumps(stored,separators=(',',':')).encode(),mtime=0))
    data={}
    for mode,flags in result.items():
        arr=np.full((len(flags),max(map(len,flags)),2),[-50*SCALE,0],dtype=np.int64)
        for j,lines in enumerate(flags):
            arr[j,:len(lines)]=[(b*SCALE//1,s*SCALE//1) for b,s in lines]
        data[mode]=arr
    return data


@lru_cache(None)
def profiles():
    return build()


def bounds(data,m,n,kind=None):
    """Return (k,1,ell,tau,D) with R+ell L+tau A >= D, restricted to kind if given."""
    # The ten raw signed marks through the lower endpoint have a separate
    # exact physical replay in r26_lower_declare.py --signed.
    assert F(893,1250)<=m<=n<=END
    den=lcm(m.denominator,n.denominator);a,b=int(m*den),int(n*den)
    output=[]
    for i,(ell,tau) in enumerate(PRICES):
        k=3
        c,s=raw(F(19,2),k,min(F(1),F(ell),F(tau)))
        lower=max(F(0),c+min(s*m,s*n))
        for (code,j,index),arr in data.items():
            if j!=k or index!=i or (kind is not None and code!=kind):continue
            assert int(np.abs(arr).max())*den*2 < 2**62
            values=den*arr[...,0]+np.minimum(a*arr[...,1],b*arr[...,1])
            lower=min(lower,F(int(values.max(1).min()),den*SCALE))
        output.append((k,F(1),F(ell),F(tau),lower))
    return output


if __name__=='__main__':
    data=build('--generate' in sys.argv)
    for m in (F(752,1000),F(4,5),F(817,1000)):
        print(m,[(str(x[2]),str(x[3]),round(float(x[4]),5)) for x in bounds(data,m,m)],flush=True)
    print('Verified all 497 exterior three-high flags and 6 asymmetric local supports per flag.')
