"""Rational five-eighths comparisons on whole minimum-kernel parameter polytopes."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations
from math import lcm
from pathlib import Path
import gzip
import json
import numpy as np

import r26_dense_signed_marks as signed
import r27_sparse_marked_line as marked
import r31_kernel_minimum as minimum

REGIONS={
    'all':(F(31,40),F(17,20),F(-2,5),F(2,5),F(1,10)),
    'center':(F(39,50),F(17,20),F(-1,25),F(1,25),F(1,200)),
}
EXCEPTIONS={1:{646},2:set(range(6))|set(range(24,30))|set(range(66,72))|set(range(288,294))}


def halfspaces(region):
    m,n,a,b,l=region
    return ((-1,0,0,-m),(1,0,0,n),(0,-1,0,0),(0,0,-1,0),(0,0,1,l),
            (-1,1,1,F(-1,2)),(F(1,4),0,1,F(1,4)),
            (F(3,2),-1,0,1-a),(F(-3,2),1,0,b-1))


def determinant(a,b,c):
    return a[0]*(b[1]*c[2]-b[2]*c[1])-a[1]*(b[0]*c[2]-b[2]*c[0])+a[2]*(b[0]*c[1]-b[1]*c[0])


@lru_cache(None)
def vertices(region):
    constraints=halfspaces(region);points=set()
    for triple in combinations(constraints,3):
        cols=list(zip(*triple));a,b,c,h=cols
        d=determinant(a,b,c)
        if not d:continue
        x,y,z=(F(k,d) for k in (determinant(h,b,c),determinant(a,h,c),determinant(a,b,h)))
        if all(i*x+j*y+k*z<=r for i,j,k,r in constraints):points.add((1,x,y,z))
    assert points
    return tuple(sorted(points))


def affine(chart,data,items):
    raw,s,rhs,words=data
    obj=np.array([int(i not in chart[4])for i in range(7)],dtype=object)
    z=np.full(len(raw),F(0),dtype=object)
    for i,c in items:
        assert 0<=i<len(raw) and z[i]==0
        z[i]=F(c);assert 0<z[i]<=1000
    div=lcm(*(c.denominator for c in z))
    a=[int(x) for x in (-z@raw)*div]
    assert sum(map(abs,a))*len(words)<2**62
    parity=F(int((words@np.array(a,dtype=np.int64)).max(1).sum()),len(words)*div)
    signed_residual=sum(max(x,-4*x)for x in (obj-z@s))
    coeff=list(z@rhs)
    coeff[0]+=parity+signed_residual
    return tuple(coeff)


def support(chart,data,region,items):
    coeff=affine(chart,data,items)
    return max(sum(c*x for c,x in zip(coeff,vertex))for vertex in vertices(region))


def verify(flags=None,path=None):
    import r29_maximum_line_hyperplanes as history
    if flags is None:flags=history.Profiles()
    _,idx,charts=marked.types_and_charts()
    src=Path(__file__).with_suffix('.json.gz') if path is None else Path(path)
    with gzip.open(src,'rt')as f:records=json.load(f)
    assert set(records)==set(REGIONS)
    used=0
    for j in (1,2):
        ids=set(map(int,idx[j][17]));assert len(ids)==(1374 if j==1 else 453)
        for name in REGIONS:
            assert set(map(int,records[name][str(j)]))==(EXCEPTIONS[j] if name=='center' else ids-EXCEPTIONS[j])
        for i in sorted(ids):
            name='center' if i in EXCEPTIONS[j] else 'all'
            ch=charts[j][i]
            caps=[c for k,c in enumerate((signed.SIGNED_CAP,signed.CENTER_CAP))if i in flags.marks[j,k]]
            assert support(ch,minimum.system(ch,caps),REGIONS[name],records[name][str(j)][str(i)])<=F(5,2),(name,j,i)
            used+=1
    return used


def verify_separator(flags=None,charts=None):
    if flags is None:
        import r29_maximum_line_hyperplanes as history
        flags=history.Profiles()
    if charts is None:_,_,charts=marked.types_and_charts()
    path=Path(__file__).with_name('r33_kernel_separation.json.gz')
    with gzip.open(path,'rt')as f:records=json.load(f)
    assert set(map(int,records))==EXCEPTIONS[2]
    canonical=((F(40,11),F(-35,22),F(10,11),F(-10,11)),(F(1),F(2),F(-1),F(1)))
    for label,(weights,parts)in records.items():
        assert tuple(map(F,weights))==(F(11,21),F(10,21))
        for j,i in ((1,646),(2,int(label))):
            ch=charts[j][i];caps=[c for k,c in enumerate((signed.SIGNED_CAP,signed.CENTER_CAP))if i in flags.marks[j,k]]
            assert affine(ch,minimum.system(ch,caps),parts[j-1])==canonical[j-1]
    return len(records)


if __name__=='__main__':
    import r29_maximum_line_hyperplanes as history
    db=history.Profiles()
    print('Verified individual flag supports',verify(db),flush=True)
    print('Verified separated flag supports',verify_separator(db),flush=True)
