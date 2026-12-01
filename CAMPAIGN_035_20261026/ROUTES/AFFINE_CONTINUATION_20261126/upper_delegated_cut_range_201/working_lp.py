"""Propose exact-checkable prices using a bounded working set of local rows."""
import math
from fractions import Fraction as F

def search(mat, seeds, hp, target, *, rounds=9, seconds=45):
    import numpy as np
    import warm_lp
    from scipy.optimize._highspy._core import HighsModelStatus
    import r26_conditional_verify as base
    g,b,blocks,tags,(xs,limits),aux=mat
    scale=base.COEFFICIENT
    width=blocks[0].shape[1];used=[set() for block in blocks]
    for cert in seeds:
        if len(cert)!=len(blocks)+3:continue
        for group,block,weights in zip(used,blocks,cert[2:-1]):
            group.update(j for j,z in weights if z and j<len(block))
    # These physical caps are used in proposal generation only; their
    # multipliers are omitted on the final full-matrix rational pricing.
    local_caps=[]
    for k in range(5):
        for col,cap in ((5+k,15),(10+k,5*(4-k)),(15+k,5*k)):
            row=np.zeros(width,dtype=np.int64);row[col]=scale;row[k]=-cap*scale;local_caps.append(row)
    if width-aux>20:
        row=np.zeros(width,dtype=np.int64);row[20]=scale;row[4]=-scale;local_caps.append(row)
    for j in range(width-aux,width):
        row=np.zeros(width,dtype=np.int64);row[j]=scale;row[:5]=-scale;local_caps.append(row)
    local_caps=np.asarray(local_caps)
    record=[];best=None
    saved=warm_lp.WarmLP;solution=[]
    class ObservedLP(saved):
        def __init__(self,*args,**kwargs):
            super().__init__(*args,**kwargs)
            self.highs.setOptionValue('time_limit',float(seconds))
        def solve(self,obj):
            a=super().solve(obj)
            if self.highs.getModelStatus()==HighsModelStatus.kTimeLimit:raise TimeoutError('bounded working LP timed out')
            if a.success:solution.append(np.asarray(a.x))
            return a
    warm_lp.WarmLP=ObservedLP
    try:
        for iteration in range(rounds):
            ids=[sorted(u) for u in used];trialblocks=[np.vstack((z[ii],local_caps)) for z,ii in zip(blocks,ids)]
            compact=(g,b,trialblocks,tags,(xs,limits),aux);solution.clear()
            try:u,c,d,info=hp.solve(compact,{},target,elastic=True)
            except TimeoutError:
                record.append(dict(round=iteration,timeout=True));break
            lifted=[c[0],c[1],*[[[ii[j],v] for j,v in part if j<len(ii)] for ii,part in zip(ids,c[2:-1])],c[-1]]
            actual=hp.price(mat,lifted,d)
            item=dict(round=iteration,rows=sum(map(len,ids)),compact=str(u),full=str(actual),den=d,
                      simplex_iterations=info.get('iterations'),numeric_slack=info.get('slack'))
            record.append(item)
            if best is None or actual<best[0]:best=actual,lifted,d
            if actual<=target:break
            if not solution:break
            x=solution[-1];offset=g.shape[1]
            by_shape={};adds=0
            for j,block in enumerate(blocks):
                vec=x[offset:offset+width];offset+=width
                if max(np.abs(vec))<1e-9:continue
                violation=block@vec/scale
                # Rank by normalized violation to avoid one large row price
                # masking all other geometry; tests are only proposals.
                norm=np.maximum(1.,np.max(np.abs(block),axis=1)/scale)
                score=violation/norm
                eligible=[int(k) for k in np.flatnonzero(score>1e-9) if k not in used[j]]
                if not eligible:continue
                pts=sorted(eligible,key=lambda k:-score[k])[:16]
                by_shape.setdefault(len(block),set()).update(pts)
                used[j].update(pts);adds+=len(pts)
            if not adds:break
            for j,block in enumerate(blocks):
                used[j].update(by_shape.get(len(block),()))
    finally:
        warm_lp.WarmLP=saved
    return best,record
