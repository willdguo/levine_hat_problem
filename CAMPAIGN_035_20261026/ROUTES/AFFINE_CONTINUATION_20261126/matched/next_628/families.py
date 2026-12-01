"""Versioned rich global, raw cross-group, and kernel covariance additions."""
from fractions import Fraction as F
from functools import lru_cache
import model as m

SOURCE={
 'density_rows':('wings/stronger/rich/density_rows.py','b6a2244cc5596911e74a84b180439d3aa943fc734b8478cd95f368730ec48b27'),
 'tail_rows':('wings/stronger/rich/tail_rows.py','63921f5636bf2bae96c2e4e192acdd0d3b1253163500a402e5f768dd8590eb7f'),
 'raw_rows':('wings/stronger/rich/raw_rows.py','63baf01d66b2ea3fdb5fd9f546f01ddbd0bd60bd35993066616fe8bdd0fc89a1'),
 'budget_rows':('wings/stronger/rich/budget_rows.py','3db8da40f4b6f048a9897f6e5e51ff48dc53b0a44ca2eca08e9474276ac98f73'),
 'covariance':('far/third/kernel_covariance.py','7d717c5b3ca8218ed26319ee58cb86299e4cc24048cc47e995120e457f240a86')}

@lru_cache(None)
def module(key):
    path,sig=SOURCE[key]
    return m.load('central628_'+key,m.pin(m.ROUTE/path,sig))

def augment(original,box,mode,width,*,localize=True):
    import numpy as np
    import rooted_window
    l,r,p,q=box;a,b=F(l,10000),F(r,10000)
    g,y,blocks,*rest=original
    old_global_rows=len(g);lex=m.helpers['lex_counts'];count=m.helpers['kernel_count_rows']
    v=np.zeros((1,g.shape[1]),dtype=g.dtype);v[0,20]=m.base.COEFFICIENT
    for k in range(5):v[0,k]=m.base.lower_integer(-F(k,16))
    mat=(np.vstack((g,v)),np.r_[y,m.base.upper_integer(F(501,1000))],blocks,*rest)
    den,tail,raw=module('density_rows'),module('tail_rows'),module('raw_rows')
    mat=den.augment(mat,a,b,p,q,lex)
    mat=tail.augment(mat,a,b,p,q,lex)
    mat=raw.augment(mat,mode,a,b,p,q,lex,den)
    intervals=m.context(l,r,mode,str(width))[3]
    mat=module('budget_rows').augment(mat,intervals,a,b,m.TARGET)
    mat=module('covariance').augment(mat,intervals,a,b,p,q,m.TARGET)
    # The old oriented parent already added the joint support on each local group.
    # Retain the canonical routine's new global and raw cross-group comparisons.
    new=m.helpers['oriented_rows'].augment(mat,mode,a,b,p,q,count,lex,den,tail)
    mat=(new[0],new[1],mat[2],*new[3:])
    if localize:
        # Only the extra head rows need to be transferred, since the caller
        # already localized the original ones by its chosen construction.
        reduced=(mat[0][old_global_rows:],mat[1][old_global_rows:],*mat[2:])
        extra=rooted_window.append(reduced,a,b,p,q)
        mat=(mat[0],mat[1],*extra[2:])
    return mat
