"""Superhigh count augmentation using only a proved Markov cap and triple independence."""
from fractions import Fraction as F
from hashlib import sha256
from pathlib import Path
import numpy as np

PIN='6f3e2419c9fede06a5e63c317bed7720d16830e63fbae4622d3d0857e60ced0d'
def replacement(sampler):
    from r26_conditional_verify import lower_integer,upper_integer
    assert sha256(Path(sampler.__file__).read_bytes()).hexdigest()==PIN
    source=sampler.augment
    def augment(system,intervals,m,n,p,q,cut,old_cap,lower=F(0),offset=0,*,extended=False):
        assert lower==0 and F(3,4)<=m<=n and F(1,2)<=p<=q<=1 and cut>=F(1,3)+n/2
        # On the exterior the true raw positive excess is at most (M-d)/2.
        # The rational ratio (3M/2-1)/(M+2cut-2) is increasing since 3cut>2.
        upper=min(q,(3*n/2-1)/(n+2*cut-2))
        assert F(0)<upper<=min(q,F(3,4))
        raw=source(system,intervals,m,n,p,q,cut,F(1,2),0,offset,extended=extended)
        original_blocks=system[2];original_cross=len(system[4][1])
        g,b,blocks,tags,(cross,limits),aux=raw
        laws=sampler.moment_rows(p,q,F(0),upper)
        assert len(limits)==original_cross+len(laws)+1
        for block,old,cc in zip(blocks,original_blocks,cross):
            width=old.shape[1]
            # This row is the only cap-dependent new local comparison.
            assert list(block[len(old),:5])==[lower_integer(-2)]*5
            block[len(old),:5]=lower_integer(-4*upper)
            assert cc.shape[1]==width+11
            cc[original_cross:-1,width:width+10]=np.asarray([[lower_integer(x) for x in row] for row,_ in laws],dtype=cc.dtype)
        limits[original_cross:-1]=np.asarray([upper_integer(rhs) for _,rhs in laws],dtype=limits.dtype)
        # Four possible three-point subsets, each consisting of independent uniform
        # formal points. The flagged exceptional event is also contained in the full space.
        limits[-1]=upper_integer(min(F(1),4*upper**3))
        return g,b,blocks,tags,(cross,limits),aux
    return augment
