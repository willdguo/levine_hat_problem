"""An affine full-density ceiling tending to 5/8 at the unit anchor."""
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
import gzip
import json

import r26_dense_signed_marks as signed
import r26_signed_anchor_four as four
import r27_highwing_refund as refund

START,END=F(118,125),F(1)
STORE=Path(__file__).with_name('r28_signed_far_refund.json.gz')
DENSE=Path(__file__).with_name('r28_signed_dense_wing.json.gz')
TARGET=F(1257,2000)


@lru_cache(None)
def verify():
    """Reconstruct the physical catalogue and replay every rational support."""
    prior=json.loads(gzip.decompress(refund.base.STORE.read_bytes()))
    prior.update(json.loads(gzip.decompress(refund.STORE.read_bytes())))
    extra=json.loads(gzip.decompress(STORE.read_bytes()))
    count=refund.check(refund.base.flags(),START,END,extra,prior)
    assert count==201
    four.verify(start=START,end=END)
    signed.verify(m=START,n=END,cap=F(5,8),only=refund.MARKS)
    assert refund.two.verify(START,END,F(5,8))==F(119,192)
    return count


def upper(m):
    """Upper bound in the dense hyperplane branch, including all densities."""
    assert START<=m<=END
    return F(5,8)+(1-m)/16


def dense():
    """Reconstruct the 276 dense cells on [114/125,118/125] from source."""
    import r26_adaptive_dense as replay
    import r26_conditional_verify as base
    import r26_dense_asymmetric as asymmetric
    raw,marks=base.global_lp.setup()
    records=json.loads(gzip.decompress(DENSE.read_bytes()))
    count,bound=replay.run(raw,marks,base.outer.profiles(),base.conditional.profiles(extended=True),
        asymmetric.profiles(),False,records,9120,9440,premise=TARGET,limit=TARGET)
    assert count==276 and bound==F(44226702803401,70368744177664)
    return count,bound


if __name__=='__main__':
    import argparse
    cli=argparse.ArgumentParser(description=__doc__)
    group=cli.add_mutually_exclusive_group()
    group.add_argument('--dense',action='store_true',help='Replay the upper-density rectangles below 118/125.')
    group.add_argument('--all',action='store_true',help='Replay every branch for M at least 114/125.')
    args=cli.parse_args()
    if args.all or not args.dense:
        print('Verified far-wing supports',verify(),upper(START),upper(END),flush=True)
    if args.all or args.dense:
        print('Verified conditional dense cells',*dense())
    if args.all:
        import r28_flat_sparse_high as sparse
        print('Verified sparse cells',sparse.verify(sparse.transfer._profiles()))
