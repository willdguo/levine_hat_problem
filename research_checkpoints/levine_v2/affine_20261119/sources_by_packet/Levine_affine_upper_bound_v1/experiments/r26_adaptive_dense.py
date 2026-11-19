"""Exact dense bound with adaptive conditioning on the common exterior low deficit."""
import argparse
import gzip
import json
from fractions import Fraction as F
from functools import lru_cache
from math import ceil, floor
from pathlib import Path

import r26_conditional_verify as base
import r26_high_moments as cover
import r26_refined_dense as refined


PREMISE = F(79,125)
LIMIT = F(253,400)
WIDTH = F(1,125)
FINE = F(1,250)
STORE = Path(__file__).with_name('r26_adaptive_moments.json.gz')
CERTIFICATES = {
    '2253/6400': (STORE, PREMISE, LIMIT),
    '44/125': (STORE.with_name('r27_affine_632.json.gz'), PREMISE, PREMISE),
    '901/2560': (STORE.with_name('r27_affine_and_line.json.gz'), F(101,160), F(101,160)),
    '11261/32000': (STORE.with_name('r28_affine_and_line.json.gz'), F(1261,2000), F(1261,2000)),
    '563/1600': (STORE.with_name('r29_affine_and_line.json.gz'), F(63,100), F(63,100)),
}
DEFAULT_BOUND = '11257/32000'


def run(raw,marks,outer,cond,asym,generate,saved,first=None,last=None,report=False,
        limit=LIMIT,precision=1,premise=PREMISE,*,allow_overlaps=False,check_geometry=True):
    target=F(premise)
    assert target<=limit
    @lru_cache(maxsize=64)
    def context(l,r,detail,width):
        m,n=F(l,base.GRID),F(r,base.GRID)
        return refined.prepare(raw,marks,outer,cond,asym,m,n,width,detail)

    def certify(l,r,p,q,detail,record):
        m,n=F(l,base.GRID),F(r,base.GRID)
        if isinstance(detail,list):
            assert len(detail)==2
            detail,width=detail
            width=F(width)
            assert 0<width<=1 and (base.GRID*width).denominator==1
        else:
            width=F(3,250) if detail in (14,25) else WIDTH if detail in (0,4,5) else FINE
        parts=refined.rows_at(context(l,r,detail,width),outer,m,n,p,q,target)
        top=4*(F(3,2)-m/4-2*target)
        assert top>=0
        def visit(i,ld,j,hd,node):
            low=None if ld==0 else (top*i/2**ld,top*(i+1)/2**ld)
            high=None if hd==0 else (top*j/2**hd,top*(j+1)/2**hd)
            def child(axis,bit,record):
                if axis in ('split','L'):
                    return visit(2*i+bit,ld+1,j,hd,record)
                assert axis=='H'
                return visit(i,ld,2*j+bit,hd+1,record)
            if not generate and node[0] in ('split','L','H'):
                assert len(node)==3
                vl,_=child(node[0],0,node[1])
                vr,_=child(node[0],1,node[2])
                return max(vl,vr),node
            mat=refined.matrix(parts,m,n,p,q,target,low,high)
            cert=base.discover(mat) if generate else node[1]
            upper=base.certify(mat,cert)
            if not generate:
                assert node[0]=='dual'
                return upper,node
            if upper<=limit or not detail:
                return upper,['dual',cert]
            if detail==1:
                axis='split' if ld<5 else None
            elif ld<3 or (ld<5 and hd>=2):
                axis='L'
            else:
                axis='H' if hd<4 else None
            if axis is None:
                return upper,['dual',cert]
            left,lc=child(axis,0,None)
            if left>limit:
                return upper,['dual',cert]
            right,rc=child(axis,1,None)
            if right>limit:
                return upper,['dual',cert]
            return max(left,right),[axis,lc,rc]
        return visit(0,0,0,0,record)

    if not generate:
        cells={cover.rectangle(key):node for key,node in saved.items()}
        if check_geometry:
            cover.check_cover(cells,target,first,last,allow_overlaps=allow_overlaps)
        worst=F(0)
        for (l,r,p,q),(detail,node) in sorted(cells.items()):
            if detail=='transfer':
                import r27_dense_sparse_transfer as transfer
                assert node is None and transfer.grid_covered(l,r,p,q)
                upper=transfer.TARGET
            elif detail=='halfstep':
                import r27_dense_sparse_halfstep as transfer
                assert node is None and transfer.grid_covered(l,r,p,q)
                upper=transfer.TARGET
            elif detail=='priced':
                import r27_highwing_extension as priced
                assert node is None and priced.grid_covered(l,r,p,q)
                upper=F(1261,2000)
            elif detail=='typed17':
                import r28_flat_typed_line as typed
                assert node is None
                regions=typed.dense_coverage(target,F(l,base.GRID),F(r,base.GRID))
                assert any(lo<=p<q<=hi for lo,hi in regions)
                upper=target
            elif detail=='marked-line':
                import r29_maximum_line_hyperplanes as lines
                assert node is None and lines.verify_saved(l,r,p,q,target)>0
                upper=target
            elif detail=='farwing':
                import r28_signed_farwing as wing
                assert node is None and (l,r)==(9120,10000)
                assert wing.verify()==201 and wing.upper(wing.START)<=wing.TARGET
                assert wing.dense()[1]<=wing.TARGET
                upper=wing.TARGET
            else:
                upper,_=certify(l,r,p,q,detail,node)
            assert upper<=limit,(l,r,p,q,float(upper))
            worst=max(worst,upper)
        return len(cells),worst

    worst=F(0)
    def box(l,r,p,q):
        nonlocal worst
        key='/'.join(map(str,(l,r,p,q)))
        upper,cert=certify(l,r,p,q,False,None)
        mode=False
        if upper>limit and r-l<=20 and q-p<=F(1,32) and (l<8150 or precision>1):
            mode=precision
            upper,cert=certify(l,r,p,q,mode,None)
        if upper<=limit:
            saved[key]=[mode,cert];worst=max(worst,upper)
            return
        if r-l >= (q-p)*base.GRID/10 and r-l>1:
            mid=(l+r)//2
            box(l,mid,p,q);box(mid,r,p,q)
        elif q-p>F(1,2048):
            mid=(p+q)/2
            box(l,r,p,mid);box(l,r,mid,q)
        elif r-l>1:
            mid=(l+r)//2
            box(l,mid,p,q);box(mid,r,p,q)
        else:
            raise AssertionError((key,float(upper)))
    if first is None: first=floor(F(12,5)*(target-F(1,3))*base.GRID)
    if last is None: last=ceil(8*(F(3,4)-target)*base.GRID)
    knots={first,last}
    for a,b,_ in base.REGIMES:
        knots.update(int(x*base.GRID) for x in (a,b) if first<x*base.GRID<last)
    for x in (7700,8800):
        if first<x<last:knots.add(x)
    knots.update(range(100*((first+99)//100),last,100))
    knots=sorted(knots)
    for l,r in zip(knots,knots[1:]):
        box(l,r,F(1,2),F(1))
        if report:print('Covered',r,'on',len(saved),'rectangles.',flush=True)
    return len(saved),worst


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--bound',choices=(*CERTIFICATES, DEFAULT_BOUND),default=DEFAULT_BOUND)
    args=parser.parse_args()
    if args.bound == DEFAULT_BOUND:
        import r32_unrestricted as current
        current.run((*current.KINDS, 'fallback', 'sparse', 'east'))
        raise SystemExit(0)
    path,premise,limit=CERTIFICATES[args.bound]
    saved=json.loads(gzip.decompress(path.read_bytes()))
    raw,marks=base.global_lp.setup()
    groups=base.conditional.profiles(extended=True)
    asym=refined.asymmetric.profiles()
    n,upper=run(raw,marks,base.outer.profiles(),groups,asym,False,saved,
                limit=limit,premise=premise,allow_overlaps=args.bound in ('11261/32000','563/1600'))
    print(f'Covered {n} rectangles with signed score at most {limit}. Largest exact upper {upper}.')
