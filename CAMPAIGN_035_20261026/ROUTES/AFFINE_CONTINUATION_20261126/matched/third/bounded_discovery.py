"""Use the existing exact checker's implicit free variable bounds during LP discovery.

The saved dual is always returned on the unchanged original matrix. No extracted
or shaved row is a new mathematical premise.
"""
import numpy as np


def add(system):
    import r26_conditional_verify as native
    g,b,blocks,tags,*tail=system
    aux=system[5] if len(system)>5 else 0
    width=blocks[0].shape[1]
    scale=native.COEFFICIENT
    # These are the global residual caps charged by native.certify.
    maxima=[1]*5+[30]*5+[40]*10+[1]*(g.shape[1]-20)
    glob=np.eye(g.shape[1],dtype=np.int64)*scale
    rhs=np.asarray(maxima,dtype=np.int64)*scale
    rows=[]
    def bound(col,charges):
        a=np.zeros(width,dtype=np.int64)
        a[col]=scale
        for j,num in charges:a[j]-=scale*num
        rows.append(a)
    for k in range(5):
        bound(5+k,[(k,15)])
        bound(10+k,[(k,5*(4-k))])
        bound(15+k,[(k,5*k)])
    if width-aux>20:bound(20,[(4,1)])
    for j in range(width-aux,width):
        bound(j,[(k,1) for k in range(5)])
    extra=np.asarray(rows,dtype=np.int64)
    return np.vstack((g,glob)),np.r_[b,rhs],[np.vstack((x,extra)) for x in blocks],tags,*tail


def strip(system,certificate):
    g,b,blocks=system[:3]
    result=[[[j,w] for j,w in certificate[0] if j<len(g)],certificate[1]]
    result.extend([[[j,w] for j,w in piece if j<len(block)] for block,piece in zip(blocks,certificate[2:])])
    if len(system)>4:result.append(certificate[-1])
    return result
