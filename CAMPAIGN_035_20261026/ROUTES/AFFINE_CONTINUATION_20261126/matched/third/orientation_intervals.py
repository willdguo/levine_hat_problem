"""Explicit closed-rectangle tests after finite pointwise orientation normalization."""
import argparse
from fractions import Fraction as F
from functools import partial
import fcntl
import json
import os
from pathlib import Path
import sys
from unittest.mock import patch
import check as state
import intervals

HERE=Path(__file__).resolve().parent
FAR=state.ROUTE/'far/middle_third'
WING=state.ROUTE/'wings/third'
EXP=HERE/'experimental'
PINS={
    'unsigned_pay':(EXP/'unsigned_pay.py','13c4986f07c6ac6caece2acac3d856263196ea9eb172683a56b4dbf320ebebab'),
    'orientation':(FAR/'oriented_rows.py','b48f4ea8057d3f893fbcdccedfe1c126ba8bb015557d3289d539f7f4f1f5cb57'),
    'kernel_pair_charge':(WING/'kernel_pair_charge.py','63cc57494488c92c40a79724d60e24d04141f09b19fc1ebd3fbbec40d5ad8a43'),
}


def oriented_local(system,detail,m,n,orient):
    import numpy as np
    from r26_conditional_verify import lower_integer
    g,b,blocks,tags,cross,aux=system
    assert detail in (40,41) and F(3,4)<=m<=n<=1
    width=blocks[0].shape[1]
    rows=[]
    for k in range(5):
        for col,cap in ((5+k,7-2*m),(10+k,(4-k)*(3-m)),(15+k,k*(1+3*n/2))):
            a=[F(0)]*width;a[col]=1;a[k]=-cap;rows.append(a)
        for weights in orient.joint_rays(k):
            a=[F(0)]*width;a[k]=-max(orient.joint_bound(k,weights,t) for t in (m,n))
            a[5+k],a[10+k],a[15+k]=weights;rows.append(a)
    raw=width-21
    assert raw>20
    for k in range(1,5):
        a=[F(0)]*width;a[15+k]=1;a[raw+k-1]=-2;a[k]=-2*k;rows.append(a)
    extra=np.asarray([[lower_integer(x) for x in row] for row in rows],dtype=g.dtype)
    return g,b,[np.vstack((a,extra)) for a in blocks],tags,cross,aux


def main(args):
    for name in ('OMP_NUM_THREADS','OPENBLAS_NUM_THREADS','HIGHS_THREADS','VECLIB_MAXIMUM_THREADS'):
        os.environ[name]='1'
    for path,sha in PINS.values():assert state.proof.sha(path.read_bytes())==sha
    ex=state.proof.verified_experiments(args.work)
    sys.path[:0]=[str(ex),str(HERE.parent),str(state.ROUTE/'dual_search'),str(EXP),str(FAR),str(WING)]
    sys.dont_write_bytecode=True
    import raw_rooted,oriented_rows,unsigned_pay,kernel_pair_charge
    import r26_conditional_verify as base
    import rational_prices
    orig=raw_rooted.augment
    def stronger(s,detail,m,n,p,q):
        z=orig(s,detail,m,n,p,q)
        z=unsigned_pay.augment(z,detail,m,n,p,q,state.TARGET)
        z=kernel_pair_charge.augment(z,detail,m,n,p,q)
        return oriented_local(z,detail,m,n,oriented_rows)
    # The immutable interval-state encoder includes these source pins.
    versions={**state.ROWS,**PINS,'orientation-wrapper':(HERE/'orientation_intervals.py',state.proof.sha(Path(__file__).read_bytes())),
              'price-denominator':(HERE/'rational_prices.py',state.proof.sha((HERE/'rational_prices.py').read_bytes())),
              'price-bits':(HERE,str(args.bits))}
    dest=HERE/f'oriented-{args.bits}'
    inherited=[]
    olddir=HERE/'intervals'
    if (olddir/'inputs.json').exists():
        basis=state.proof.sha((olddir/'inputs.json').read_bytes())
        for filename in (olddir/'receipts').glob('*.json'):
            record=json.loads(filename.read_bytes())
            assert record['source']==basis
            if record['passed']:
                l,r,p,q=record['box']
                inherited.append((l,r,F(p),F(q)))
    old_gaps=intervals.exact_gaps
    def include_old(box,known):
        return old_gaps(box,[*known,*inherited])
    with patch.object(state,'ROWS',versions),patch.object(intervals,'FILES',dest),patch.object(raw_rooted,'augment',stronger),patch.object(intervals,'exact_gaps',include_old):
        with rational_prices.denominator(base,args.bits):
            intervals.main(args)


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('stage',choices=('search','verify'))
    ap.add_argument('--work',type=Path,required=True);ap.add_argument('--box',nargs=4)
    ap.add_argument('--plan',type=Path);ap.add_argument('--retry',action='store_true')
    ap.add_argument('--cap',action='store_true')
    ap.add_argument('--bits',type=int,default=22)
    args=ap.parse_args()
    with (HERE/'worker.lock').open('a') as lk:
        fcntl.flock(lk,fcntl.LOCK_EX|fcntl.LOCK_NB)
        main(args)
