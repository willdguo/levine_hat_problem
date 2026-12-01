"""Extra ordinary-line support slopes from the pinned full minimum-kernel catalogue."""
from fractions import Fraction as F
from pathlib import Path
import gzip
import json
import numpy as np


def build(charts,idx,marks):
    import r26_dense_signed_marks as sd
    import r31_kernel_minimum as minimum
    import r33_kernel_equality as orient
    import r34_kernel_range as wide
    import kernel_reuse
    ex=Path(minimum.__file__).parent
    load=lambda n:json.loads(gzip.decompress((ex/n).read_bytes()))
    low=load('r31_kernel_minimum_low.json.gz')
    high=load('r31_kernel_minimum.json.gz')
    standard=load('r33_kernel_equality.json.gz')
    replacement=load('r34_kernel_range.json.gz')
    sep=load('r33_kernel_separation.json.gz')
    corner=load('r34_kernel_corner.json.gz')
    singleton=load('r33_kernel_signed.json.gz')
    result={};signed_planes=[]
    for j in (1,2):
        ids=list(map(int,idx[j][17]))
        sets={t:[] for t in (F(1,2),F(3,4),F(1))}
        for i in ids:
            ch=charts[j][i]
            caps=[v for k,v in enumerate((sd.SIGNED_CAP,sd.CENTER_CAP)) if i in marks[j,k]]
            sys0=kernel_reuse.weakened(ch,caps)
            rec=low['1'][str(i)] if j==1 else high[str(i)]
            batch={t:[] for t in sets}
            for t in sets:
                for z in rec.get(str(t),[]):
                    h,m,u,l=minimum.plane(sys0,ch,t,z)
                    batch[t].append((h,m,l,u-l))
            # Old multipliers from each comparison remain legal regardless
            # of the parameter rectangle on which its published bound held.
            name='center' if i in orient.EXCEPTIONS[j] else 'all'
            candidates=[standard[name][str(j)][str(i)]]
            if str(i) in replacement[str(j)]:candidates.append(replacement[str(j)][str(i)])
            if j==1 and str(i) in corner:candidates.append(corner[str(i)])
            if j==2 and str(i) in sep:candidates.append(sep[str(i)][1][1])
            for z in candidates:
                hh,mm,uu,ll=orient.affine(ch,sys0,z)
                ff=(4-j-hh,F(3*j,2)-2-mm,-ll,ll-uu)
                batch[F(1)].append(tuple((F(x)*minimum.UNIT).__floor__() for x in ff))
            for t in sets:sets[t].append(batch[t])
            if j==1 and i==646:
                old=minimum.system(ch,caps)
                assert np.array_equal(old[0],sys0[0]) and np.array_equal(old[1],sys0[1])
                for z in singleton:
                    weights=np.full(len(old[0]),F(0),dtype=object)
                    for k,v in z:
                        assert weights[k]==0 and F(v)>0
                        weights[k]=F(v)
                    rhs0=weights@old[2]
                    old_peak=max(sum(c*v for c,v in zip(rhs0,vert)) for vert in orient.vertices(wide.REGION))
                    h,m,u,l=weights@sys0[2]
                    # For every physical orientation at least one archived
                    # witness has root support <=5/2-old_peak. A uniform
                    # upper therefore takes the maximum of these nine lines.
                    signed_planes.append((F(5,2)-old_peak+h,m,l,u-l))
        for t,planes in sets.items():
            ar=np.zeros((len(ids),max(1,max(map(len,planes))),4),np.int64)
            for k,pp in enumerate(planes):
                if pp:ar[k,:len(pp)]=pp
            result[j,t]=ar
    assert len(signed_planes)==9
    return [list(map(int,idx[j][17])) for j in range(3)],result,minimum.UNIT,signed_planes
