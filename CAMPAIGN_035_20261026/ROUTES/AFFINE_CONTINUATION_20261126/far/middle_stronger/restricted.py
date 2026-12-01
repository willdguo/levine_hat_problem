"""Find near-by dual supports by adding violated local inequalities.

Only base.certify on the full matrix is used to accept a certificate.
"""
import numpy as np
from fractions import Fraction as F
from scipy.optimize import linprog
from scipy.sparse import csr_matrix, eye, block_diag, hstack, vstack


def search(system, initial, target, *, rounds=14, per_block=5):
    import r26_conditional_verify as base

    g, rhs, blocks, tags = system[:4]
    cross = system[4] if len(system)>4 else None
    auxiliary = system[5] if len(system)>5 else 0
    width = blocks[0].shape[1]
    assert len(initial)==2+len(blocks)+(cross is not None)
    eq = g.shape[1]-1
    head = np.eye(eq,g.shape[1])
    head[20:,20:] = np.eye(eq-20,g.shape[1]-20,k=1)
    link_blocks = [csr_matrix(head)]
    for tag in tags:
        main, tail = tag if isinstance(tag,tuple) else (tag,None)
        link = np.zeros((eq,width))
        link[:20,:20] = -np.eye(20)
        link[20,:5] = -int(main)
        if width-auxiliary>20: link[21,20] = -1
        if tail is not None: link[-1,:5] = -int(tail)
        link_blocks.append(csr_matrix(link))
    links = hstack(link_blocks,format='csr')
    obj = np.zeros(links.shape[1]);obj[20]=-1
    extra = hstack((csr_matrix((len(cross[1]),g.shape[1])),*(csr_matrix(w) for w in cross[0])),format='csr')/base.COEFFICIENT if cross is not None else None
    active=[]
    for block,cert in zip(blocks,initial[2:]):
        active.append({len(block)-1}|{i for i,w in cert if w and i<len(block)})

    def pack(parts,positive,indices=None):
        rounded=np.rint(-parts*base.MULTIPLIER).astype(np.int64)
        assert not positive or np.all(rounded>=0)
        return [[int(i if indices is None else indices[i]),int(rounded[i])] for i in np.flatnonzero(rounded)]

    best=None
    for step in range(rounds):
        indexes=[np.array(sorted(a),dtype=int) for a in active]
        take=[block[idx] for block,idx in zip(blocks,indexes)]
        matrix=block_diag([g,*take],format='csr')/base.COEFFICIENT
        highs=np.r_[rhs/base.COEFFICIENT,np.zeros(matrix.shape[0]-len(rhs))]
        if extra is not None:
            matrix=vstack((matrix,extra),format='csr')
            highs=np.r_[highs,cross[1]/base.COEFFICIENT]
        res=linprog(obj,A_ub=matrix,b_ub=highs,A_eq=links,b_eq=np.zeros(eq),bounds=(0,None))
        if not res.success:
            slack=-np.ones((matrix.shape[0],1))
            res=linprog(np.r_[obj,100],A_ub=hstack((matrix,csr_matrix(slack))),b_ub=highs,A_eq=hstack((links,csr_matrix((eq,1)))),b_eq=np.zeros(eq),bounds=(0,None))
        if not res.success:break
        multipliers=res.ineqlin.marginals
        cert=[pack(multipliers[:len(rhs)],True),pack(res.eqlin.marginals,False)]
        i=len(rhs)
        for idx in indexes:
            cert.append(pack(multipliers[i:i+len(idx)],True,idx));i+=len(idx)
        if cross is not None:cert.append(pack(multipliers[i:],True))
        bound=base.certify(system,cert)
        if best is None or bound<best[0]:best=(bound,cert)
        if bound<=target:break
        changed=False
        for j,(block,entry) in enumerate(zip(blocks,active)):
            first=g.shape[1]+width*j
            primal=res.x[first:first+width]
            violation=block@primal
            if entry:violation[np.fromiter(entry,dtype=int)]=0
            # Discovery tolerances only determine which more inequalities
            # are admitted. Exact pricing above decides validity.
            threshold=base.COEFFICIENT*2e-9
            candidates=np.flatnonzero(violation>threshold)
            if len(candidates)>per_block:
                chosen=candidates[np.argpartition(violation[candidates],-per_block)[-per_block:]]
            else:chosen=candidates
            if len(chosen):entry.update(map(int,chosen));changed=True
        if not changed:break
    return best
