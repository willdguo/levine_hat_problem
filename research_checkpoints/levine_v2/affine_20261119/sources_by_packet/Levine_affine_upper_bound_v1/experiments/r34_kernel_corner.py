"""Three affine comparisons near equality at M=3/4 and p=1/2."""
from fractions import Fraction as F
from itertools import product
from pathlib import Path
import gzip
import json

import r26_dense_signed_marks as signed
import r27_sparse_marked_line as marked
import r31_kernel_minimum as kernel
import r33_kernel_equality as previous


def verify(profiles):
    # The charge is psi = 2M − 3/2 − U + lambda.
    # At j=0 the verified loss 4d−C0 is larger than 2 psi.
    den = 1_000_000
    lower = profiles.low_bounds(750000,750100,0,5000,0,5000,den)
    assert lower[0,F(1)] >= F(13,1000)
    assert 2*(2*F(7501,10000)-F(3,2)+F(1,200)) <= F(13,1000)
    # Omitted flags have C1 <= 37/10 − 2M + U + lambda.
    assert F(37,10)-F(3,2)+F(1,100)+F(13,2000) <= F(5,2)
    _, idx, charts = marked.types_and_charts()
    with gzip.open(Path(previous.__file__).with_suffix('.json.gz'),'rt') as f:
        base = json.load(f)
    with gzip.open(Path(__file__).with_suffix('.json.gz'),'rt') as f:
        changes = json.load(f)
    assert len(changes) == 37
    planes = product((F(3,4),F(7501,10000)),(F(0),F(1,200)),(F(0),F(1,200)))
    vertices = [(1,*pt) for pt in planes]
    psi = (F(-3,2),2,-1,1)
    for idx0 in idx[1][17]:
        i = int(idx0)
        ch = charts[1][i]
        name = 'center' if i in previous.EXCEPTIONS[1] else 'all'
        items = changes.get(str(i),base[name]['1'][str(i)])
        caps = [v for k,v in enumerate((signed.SIGNED_CAP,signed.CENTER_CAP))
                if i in profiles.flags.marks[1,k]]
        coeff = previous.affine(ch,kernel.system(ch,caps),items)
        assert max(sum((c+s)*x for c,s,x in zip(coeff,psi,vertex))
                   for vertex in vertices) <= F(5,2), i
    return len(idx[1][17])
