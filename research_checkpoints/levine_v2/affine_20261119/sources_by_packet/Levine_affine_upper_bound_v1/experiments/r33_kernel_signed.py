"""Directional-root support on actual physical minimum-kernel exceptions."""
from fractions import Fraction as F
from math import floor,lcm
from pathlib import Path
import gzip
import json
import numpy as np

from r24_flat_verify import SIMPLEX,lift,span
from r24_signed_rank4 import graphs,root_patterns
from r25_signed_dense import orientation_classes
import r26_dense_signed_marks as signed
import r27_sparse_marked_line as marked
import r31_kernel_minimum as minimum
import r33_kernel_equality as local


def components(chart,system,items,domain):
    raw,s,rhs,_=system
    z=np.full(len(raw),F(0),dtype=object)
    for i,w in items:
        assert 0<=i<len(raw) and z[i]==0
        z[i]=F(w);assert 0<z[i]<=1000
    penalty=np.full(15,F(0),dtype=object)
    for j,(a,b)in enumerate(chart[2]):
        rr=np.zeros(15,dtype=int);rr[a-1]=rr[b-1]=-1
        ss=np.zeros(7,dtype=int);ss[j]=2
        ks=[k for k in range(len(raw)) if np.array_equal(rr,raw[k]) and np.array_equal(ss,s[k]) and not any(rhs[k])]
        assert len(ks)==1
        penalty[a-1]=penalty[b-1]=8*z[ks[0]]
    obj=np.asarray([int(i not in chart[4])for i in range(7)],dtype=object)
    var=sum(max(v,-4*v)for v in obj-z@s)
    coeff=z@rhs
    constant=var+max(sum(a*b for a,b in zip(coeff,v)) for v in local.vertices(domain))
    return -z@raw,penalty,constant


def support_table(words,parity,penalty):
    site=np.asarray([k for k,z in enumerate(penalty) if z],dtype=int)
    cut=(np.asarray(words)[:,None]>>np.arange(15))&1
    sign=1-2*cut
    walsh=1-2*((np.asarray(SIMPLEX)[:,None]>>np.arange(15))&1)
    scale=lcm(*(z.denominator for z in [*parity,*penalty]))
    a=np.asarray([int(z*scale) for z in parity],dtype=np.int64)
    w=np.asarray([int(penalty[k]*scale) for k in site],dtype=np.int64)
    assert sum(abs(int(z))for z in [*a,*w])*32768<2**62
    raw=(sign*a)@walsh.T
    if not len(site):return raw.max(1)[:,None],np.zeros(32768,dtype=int),scale
    roots=root_patterns();active=np.abs(roots)
    classes=[np.nonzero(np.all(1-2*active==v,axis=1))[0] for v in walsh]
    assert all(len(c) for c in classes)
    gauges=np.asarray([*SIMPLEX,*[32767^w for w in SIMPLEX]])
    bits=1<<np.arange(len(site));num=1<<len(site)
    projected=((np.arange(32768)[:,None]>>site)&1)@bits
    reduced=np.bitwise_xor.outer(np.arange(num),projected[gauges]).min(1)
    orientations=np.unique(reduced);cls=np.searchsorted(orientations,reduced)[projected]
    weights=((np.arange(num)[:,None]>>np.arange(len(site)))&1)@w
    negative=(roots[:,site]<0)@bits;live=active[:,site]@bits
    cuts=cut[:,site]@bits
    table=np.empty((len(words),len(orientations)),dtype=np.int64)
    for i,x in enumerate(cuts):
        neg=weights[(orientations[:,None]^negative[None,:])&(live[None,:]&x)]
        expense=np.stack([neg[:,ids].min(1)for ids in classes],axis=1)
        table[i]=(raw[i]-expense).max(1)
    return table,cls,scale


def physical_graphs(basis,words):
    index={w:i for i,w in enumerate(words)};bits=1<<np.arange(15)
    for edges in graphs(basis):
        e=np.array(edges);n=int(e.max())+1
        y=(np.arange(1<<(n-1))[:,None]>>np.arange(n-1,-1,-1))&1
        cut=y[:,e[:,0]]^y[:,e[:,1]]
        ids=np.array([index[int(v)]for v in cut@bits],dtype=int)
        orientation=(cut*y[:,e[:,0]])@bits
        yield ids,orientation


def verify(flags=None,charts=None,path=None,domain=None):
    if domain is None:
        domain=local.REGIONS['all']
    if charts is None:
        import r29_maximum_line_hyperplanes as history
        _,idx,charts=marked.types_and_charts()
        marks=history.marked_flags(charts,idx)
    else:marks=flags.marks
    ch=charts[1][646];basis=ch[0];assert basis==(1,2,92) and ch[1]==2
    caps=[v for k,v in enumerate((signed.SIGNED_CAP,signed.CENTER_CAP))if 646 in marks[1,k]]
    system=minimum.system(ch,caps)
    reps,_=orientation_classes()
    words=sorted(lift(s)^w for s in span(basis)for w in SIMPLEX)
    graph_data=list(physical_graphs(basis,words));assert len(graph_data)==1271 and len(reps)==1024
    src=Path(__file__).with_suffix('.json.gz') if path is None else Path(path)
    with gzip.open(src,'rt')as f:certificates=json.load(f)
    alive=np.ones((len(graph_data),len(reps)),dtype=bool)
    for record in certificates:
        a,w,constant=components(ch,system,record,domain)
        table,cls,scale=support_table(words,a,w)
        for g,(ids,orientation)in enumerate(graph_data):
            mask=np.flatnonzero(alive[g])
            if not len(mask):continue
            index=cls[orientation[:,None]^reps[mask][None,:]]
            total=table[ids[:,None],index].sum(0)
            alive[g,mask]=total>floor((F(5,2)-constant)*scale*len(ids))
    assert not alive.any()
    return len(graph_data),len(reps),len(certificates)


if __name__=='__main__':print('Verified signed minimum-kernel singleton',verify(),flush=True)
