"""Threshold-marked structural comparisons with only the general high-only bound."""
from fractions import Fraction as F

def augment(system,intervals,m,n,p,q,lo=F(0),hi=None):
    import numpy as np
    import r27_superhigh_sampler as sup
    from r26_conditional_verify import lower_integer,upper_integer
    assert F(3,4)<=m<=n<=F(19,20) and F(1,2)<=p<=q<=1
    cap=min(q,F(3,4))
    if hi is None:hi=cap
    assert 0<=lo<hi<=cap
    cut=F(1,3)+n/2
    assert cut>=F(1,2)+n/4
    g,rhs,old_blocks,tags,(old_cross,old_lims),aux=system
    # The intermediate 1/2 bound is a placeholder. Replace every density row
    # of the template before returning any matrix that may be checked.
    raw=sup.augment(system,intervals,m,n,p,q,cut,F(1,2),extended=True)
    ng,nrhs,blocks,ntags,(cross,limits),naux=raw
    assert ng is g and nrhs is rhs and ntags is tags and naux==aux+11
    old_laws=sup.moment_rows(p,q,F(0),F(1,2))
    new_laws=sup.moment_rows(p,q,lo,hi)
    assert len(old_laws)==len(new_laws) and len(limits)==len(old_lims)+len(old_laws)+1
    new_limits=np.r_[old_lims,[upper_integer(y) for _,y in new_laws],upper_integer(min(F(1),4*hi**3))]
    blocks2=[];cross2=[]
    for old,block,prior,marked in zip(old_blocks,blocks,old_cross,cross,strict=True):
        w=old.shape[1];j0=len(old)
        assert block.shape[1]==w+11 and np.array_equal(block[:j0,:w],old)
        assert np.array_equal(marked[:len(prior),:w],prior)
        def count_row(bound,sign):
            v=np.zeros(w+11,dtype=block.dtype)
            v[:5]=lower_integer(-sign*4*bound)
            for idx,(_,j) in enumerate(sup.SHAPES):v[w+idx]=lower_integer(sign*j)
            return v
        assert np.array_equal(block[j0],count_row(F(1,2),1))
        block[j0]=count_row(hi,1)
        tail=marked[len(prior):].copy()
        assert not tail[:,:w].any() and not tail[:-1,w+10].any()
        assert np.array_equal(tail[:-1,w:w+10],np.array([[lower_integer(v) for v in coeff] for coeff,_ in old_laws]))
        assert tail[-1,-1]==lower_integer(1) and not tail[-1,:-1].any()
        tail[:-1,w:w+10]=[[lower_integer(v) for v in coeff] for coeff,_ in new_laws]
        cross2.append(np.vstack((marked[:len(prior)],tail)))
        extra=[]
        if lo:extra.append(count_row(lo,-1))
        fee=min(max(F(0),z-cut) for z in (m,n))
        # The k-j ordinary, unmarked exterior highs have Q<=cut and s<=Q.
        for k in range(1,5):
            v=np.zeros(w+11,dtype=block.dtype);v[k]=lower_integer(k*fee);v[15+k]=lower_integer(-1)
            for idx,(h,j) in enumerate(sup.SHAPES):
                if h==k:v[w+idx]=lower_integer(-j*fee)
            extra.append(v)
            raw_index=w-10+k-1
            lower=v.copy();lower[15+k]=0;lower[raw_index]=lower_integer(-2)
            extra.append(lower)
            top=np.zeros(w+11,dtype=block.dtype)
            top[raw_index]=lower_integer(2);top[k]=lower_integer(-k*(3*n/2-1))
            for idx,(h,j) in enumerate(sup.SHAPES):
                if h==k:top[w+idx]=lower_integer(j*(cut-1+m/2))
            extra.append(top)
        blocks2.append(np.vstack((block,extra)))
    return ng,nrhs,blocks2,ntags,(cross2,new_limits),naux

def build(s,l,r,p,q,width,weighted):
    m,n=F(l,10000),F(r,10000);ctx=s.context(l,r,36,width)
    raw=s.native.refined.rows_at(ctx,s.profiles[2],m,n,p,q,s.T)
    pre=s.native.refined.matrix(raw,m,n,p,q,s.T)
    marked=augment(pre,ctx[3],m,n,p,q)
    # 40 names only the layout of the eleven appended columns in M05 helpers.
    # No native mode-40 cap or any use of sup.threshold enters this construction.
    comparison=s.extend(marked,ctx,40,m,n,p,q,'common-window')
    return weighted.augment(comparison,ctx[3],m,n,p,q)
