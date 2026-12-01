"""Verify the anchor exclusions, common-cell implication and orbit ceilings at 361/112."""
from pathlib import Path
from fractions import Fraction as F
import itertools,json,numpy as np
import joint_charts as jc
from paired import chart,certificate,X

def check():
    src=Path(__file__).resolve().parent
    impossible=set();full=np.array(list(itertools.product((-1,1),repeat=5)))
    for record in json.loads((src/'impossible-anchors.json').read_bytes()):
        j,a=record['chart'],record['anchor'];original=record['weights']
        assert len(original)==210 and all(type(w) is int and 0<=w<2**30 for w in original)
        prices=np.array(original,dtype=np.int64)
        # Direct physical rows, with the individual word-capacity prices dropped.
        prices=np.r_[prices[:15],prices[-15:],prices[45:195]]
        witness=dict(chart=j,anchor=a,bs=next(jc.bases(a)),ren=tuple(range(5)),eps=0,shift=0)
        A,rhs,*_=jc.data(witness,full,False)
        total=int(np.einsum('r,rxj->xj',prices,A).max(axis=1).sum())
        assert 5*total<32*16*int(prices[:15].sum())
        impossible.add((j,a))
    assert len(impossible)==10
    for j,a in itertools.product((0,1),range(1,16)):
        if (j,a) in impossible:continue
        _,labels,_,_,edges=jc.C[j]
        merged=a in {i^k for i,k in itertools.combinations(labels,2)}
        hats={s for v,edge in enumerate(edges,1) if not jc.dot(a,v) for s in edge}
        assert len(hats)==(4 if merged else 5)
        if merged:assert a in (1,9,10,12,14)
    jc.run(verify=True)
    E,K=F(15,448),F(1,56);ell=F(361,112)
    assert 2*(2*(E+K)+F(1,16))<F(12,32)
    for ties,bound in [((2,4),F(719,1792)),((4,4),F(1425,3584))]:
        vec=np.array(X);m=np.ptp(vec,axis=1)>0
        _,v=chart(ties);s=vec@np.array(v).T
        assert s[m].max(1).min()==(-s[m].min(1)).min()==12
        for merge in (None,(0,1),(0,2)):
            b,_=certificate(ties,E,K,merge);assert b==bound<ell/8
        print('Exact cycle orbit bound:',ties,bound,flush=True)
if __name__=='__main__':check()
