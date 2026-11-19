"""Conditional exterior support at low-deficit prices zero and one eighth."""
from collections import defaultdict
from functools import lru_cache
from fractions import Fraction as F
from math import lcm
from pathlib import Path
import gzip
import json
import sys

import numpy as np

import r26_conditional_verify as base
from r26_dense_conditional import SCALE,constraints,parity_rows,rounded_arrays,support_line
from r26_dense_declare_low import LAM,SIGNED_THREE,STORE,SUPPLEMENT
from r26_dense_four_central import CRITICAL_TILTS
from r26_dense_kernel_type import inner_type
from r26_half_anchor_declare import tasks
from r26_lower_declare import START,END,SIGNED_K2

DUALS=Path(__file__).with_suffix('.json.gz')
TABLE=DUALS.with_name('r27_declared_prices_table.npz')
PRICES=(F(0),F(1,8))


def replay(generate=False):
    historical=[json.loads(path.read_text()) for path in (STORE,SUPPLEMENT)]
    records=json.loads(gzip.decompress(DUALS.read_bytes()))
    buckets=defaultdict(set);used=set();counts={2:0,3:0}
    for basis,a,h,pairs,chosen,label,kind in tasks():
        k=len(chosen);counts[k]+=1
        inner=inner_type(basis,a,h)
        rows=parity_rows(basis);leader=F(int(rows.sum(2).max(1).sum()),len(rows))
        nr,rb=constraints(a,pairs,chosen);mark=label.rsplit('/',1)[0]
        for idx,lam in enumerate(PRICES):
            # C-lambda L is bounded by both the elementary and raw-leader cap.
            us=[(1-F(k,4),-F(1,2)+F(3*k,8),F(0)),(leader/8,-F(1,8),-F(3,4))]
            hs=[(base.inner_leader(inner)/6,-F(1,6))]
            if kind=='signed':
                if mark in ('1,2,92/2/8','3,5,88/2/8'):
                    us.append((F(23,16),-F(1,4),-F(1)))
                elif mark in SIGNED_THREE:
                    us.append((F(5,4),F(0),-F(1)))
                else:
                    us.append((2*SIGNED_K2,F(0),-F(1)))
            if kind=='critical':
                for t,b,s in CRITICAL_TILTS:
                    scale=F(1,2)-t
                    us.append(((b-t/2)/scale,(s-t/4)/scale,-F(1,2)/scale))
            key=f'{lam}/{label}'
            if key in records:used.add(key)
            multipliers={json.dumps(r,sort_keys=True) for r in records.get(key,[])}
            for src in historical:
                for r in src.get(f'{LAM}/{label}',[]):
                    multipliers.add(json.dumps(r,sort_keys=True))
            u,v=support_line([json.loads(r) for r in sorted(multipliers)],rows,a,h,k,
                             pairs,chosen,nr,rb,lam)
            us.extend(u);hs.extend(v)
            buckets[inner,k,idx].add((tuple(sorted(set(us))),tuple(sorted(set(hs)))))
    assert counts=={2:2230,3:497} and used==set(records)
    tables={}
    for triple,items in buckets.items():
        for axis,arr in zip(('C','H'),rounded_arrays(sorted(items))):
            tables['_'.join(map(str,(*triple,axis)))]=arr
    if generate:np.savez_compressed(TABLE,**tables)
    else:
        with np.load(TABLE) as old:
            assert set(tables)==set(old) and all(np.array_equal(a,old[k]) for k,a in tables.items())
    return tables


@lru_cache(1)
def profiles():
    with np.load(TABLE) as data:
        tables={k:data[k] for k in data}
    return {(int(i),int(k),int(l)):(u,tables['_'.join((i,k,l,'H'))])
            for key,u in tables.items()
            for i,k,l,axis in (key.split('_'),) if axis=='C'}


@lru_cache(65536)
def upper(m,n,lo,hi,types,k,idx,slope):
    """Upper bound C-lambda L+slope*H, including the omitted syndrome classes."""
    assert START<=m<=n<=END and -7<=lo<=hi<=1
    den=lcm(*(x.denominator for x in (m,n,lo,hi)))
    a,b,y,z=[int(x*den) for x in (m,n,lo,hi)]
    add=int(slope*SCALE);assert add==slope*SCALE
    raw=(F(19,2)-m)/8+max((slope-F(3,4))*v for v in (lo,hi))
    elementary=max(1-x/2+F(k,4)*(3*x/2-1) for x in (m,n))+slope*hi
    cap=min(raw,elementary)
    for kind in types:
        pair=profiles().get((kind,k,idx))
        if pair is None:continue
        exterior,kernel=pair
        assert (int(max(np.abs(kernel).max(),np.abs(exterior).max()))+abs(add))*den*10<2**62
        hmax=(den*kernel[...,0]+np.maximum(a*kernel[...,1],b*kernel[...,1])).min(1)
        live=hmax>=y*SCALE
        if not live.any():continue
        ext=exterior[live]
        c=den*ext[...,0]+np.maximum(a*ext[...,1],b*ext[...,1])
        c+=np.maximum(y*(ext[...,2]+add),z*(ext[...,2]+add))
        cap=max(cap,F(int(c.min(1).max()),den*SCALE))
    return min(cap,elementary)


def local_groups(groups,intervals,m,n):
    if not START<=m<=n<=END:return groups
    out=[]
    for (tag,matrix),(lo,hi,_,_),types in zip(groups,intervals,intervals.types):
        extra=[]
        for k in (2,3):
            for idx,lam in enumerate(PRICES):
                for slope in (F(1,2),F(3,4),F(1),F(3,2),F(2)):
                    cap=upper(m,n,lo,hi,types,k,idx,slope)
                    load=min((1+slope)*(1-x/2)+F(k,4)*(3*x/2-1) for x in (m,n))
                    row=np.zeros(matrix.shape[1],dtype=np.int64)
                    for j,c in ((k,load-cap),(5+k,-slope/3),(10+k,-F(1,4)-lam),(15+k,-F(1,4))):
                        row[j]=base.lower_integer(c)
                    extra.append(row)
        out.append((tag,np.vstack((matrix,*extra))))
    return out


if __name__=='__main__':
    table=replay('--generate' in sys.argv)
    print('Checked 2,727 original physical charts at both deficit prices:',len(table),'arrays.',flush=True)
