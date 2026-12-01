"""Small unsigned 3-versus-4 neighborhood check; not a verification of the full game."""
from itertools import combinations,product

import numpy as np


def marks(states):
    cols=[(states[:,i]!=0)&(states[:,i]!=s) for i in range(states.shape[1]) for s in (1,2,3)]
    return np.stack(cols,axis=1).astype(np.int16)


def main():
    x=np.array(list(product(range(4),repeat=3)))
    y=np.array(list(product(range(4),repeat=4)))
    A,B=marks(x),marks(y)
    bob=[]
    for word in x:
        active=np.flatnonzero(word)
        bob.append(3*active[0]+word[active[0]]-1 if len(active) else 0)
    base=B[:,bob]@A
    initial=int(base.max(axis=1).sum())
    edits=[]
    best_single=0
    for row,old in enumerate(bob[1:],1):
        shifts=(B.T-B[:,old])[:,:,None]*A[row][None,None,:]
        totals=(base[None]+shifts).max(axis=2).sum(axis=1)
        for edge,value in enumerate(totals):
            if edge==old:
                continue
            best_single=max(best_single,int(value))
            if value>=initial-10:
                edits.append((row,shifts[edge]))
    tested=0
    best_pair=0
    for (r,dr),(s,ds) in combinations(edits,2):
        if r!=s:
            tested+=1
            best_pair=max(best_pair,int((base+dr+ds).max(axis=1).sum()))
    assert (initial,best_single,len(edits),tested,best_pair)==(6552,6550,69,2127,6552)
    print("16384 ordered state pairs. Priority 6552; all 693 single changes at most 6550;")
    print("2127 distinct-row pairs among 69 single changes costing <=10: at most 6552.")


if __name__=="__main__":
    main()
