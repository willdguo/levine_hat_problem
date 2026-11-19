"""Verify the signed dense flags for every exterior high/low classification."""

from fractions import Fraction as F
import json

import numpy as np

from r24_anchor_verify import linear_group
from r24_flat_verify import lift, SIMPLEX, span
from r25_signed_dense import CASES, orientation_classes, signed_supports
from r25_signed_dense_kernel import physical_restrictions
from r26_dense_outer_clip import START, END, SIGNED, SIGNED_CAP


CENTERED=SIGNED.with_name('r26_dense_centered_marks.json')
CENTER_START,CENTER_END,CENTER_CAP=F(77,100),F(885,1000),F(5,8)


LOW_START,LOW_SPLIT,LOW_CAP=F(74,100),F(3,4),F(627,1000)


def centered_bound(m,n):
    if LOW_SPLIT<=m<=n<=CENTER_END:return CENTER_CAP
    if LOW_START<=m<=n<=CENTER_END:return LOW_CAP
    return None


def verify(path=SIGNED,m=START,n=END,cap=SIGNED_CAP,only=None):
    marks=json.loads(path.read_text());group=linear_group();reps,orientations=orientation_classes()
    if only is not None:
        assert only<=set(marks)
        marks={label:marks[label] for label in sorted(only)}
    for label,(count,duals) in marks.items():
        sy,aa,hh=label.split('/');basis=tuple(map(int,sy.split(',')));a,h=int(aa),int(hh)
        words=sorted(lift(s)^w for s in span(basis) for w in SIMPLEX)
        pairs=[(v,v^a) for v in range(1,16) if v<(v^a)]
        # Only the three low kernel constraints may have nonzero multipliers.
        for z in duals:
            assert all(int(i)<17 or (pairs[int(i)-17][0]&h).bit_count()%2==0 for i in z)
        tables=signed_supports(words,reps,F(0),m,n,duals,anchor=a,kernel=h)
        observed=0
        for ids,gauge in physical_restrictions(basis,words,reps,orientations,group,
                                              anchor=a,kernel=h,expected=(CASES[basis][0],count)):
            passed=np.zeros(len(reps),dtype=bool)
            for table,den,offset in tables:
                threshold=(48*cap-offset)*den*len(ids)
                passed |= table[ids[:,None],gauge].sum(axis=0,dtype=np.int64) <= threshold.numerator//threshold.denominator
            assert passed.all(),(label,observed,np.flatnonzero(~passed))
            observed+=1
        assert observed==count
        print(f'Checked all orientations of {count} marked graph classes for {label}.',flush=True)


if __name__=='__main__':
    import sys
    if '--centered' not in sys.argv:verify()
    verify(CENTERED,CENTER_START,CENTER_END,CENTER_CAP)
    verify(CENTERED,LOW_SPLIT,CENTER_START,CENTER_CAP)
    verify(CENTERED,LOW_START,LOW_SPLIT,LOW_CAP)
