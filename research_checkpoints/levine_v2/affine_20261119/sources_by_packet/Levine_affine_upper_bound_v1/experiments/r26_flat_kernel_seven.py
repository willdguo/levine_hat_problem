"""Exact all-seven type-3855 physical kernel check, including a witness."""

from functools import lru_cache
from itertools import combinations, product

import numpy as np
from r24_anchor_verify import linear_group
from r24_flat_verify import SIMPLEX, COORDINATES, lift, span
from r26_dense_kernel_type import inner_type


def positions_word(points):
    return sum(1<<(v-1) for v in points)


def syndrome_constraint(word):
    return sum(((word>>(v-1))&1)<<i for i,v in enumerate(COORDINATES))


def independent(members):
    basis=[]
    generated={0}
    for v in members:
        if v not in generated:
            basis.append(v)
            generated.update([u^v for u in generated])
    return basis


@lru_cache(None)
def subspaces(dim):
    if not dim:
        return [()]
    old=subspaces(dim-1)
    out=list(old)
    for basis in old:
        pivots=sum(1<<(v.bit_length()-1) for v in basis)
        for v in range(1<<(dim-1)):
            if not v&pivots:
                out.append((*basis,v+(1<<(dim-1))))
    return out


@lru_cache(None)
def matrices(dim):
    strata={}
    for b in subspaces(dim):
        if len(b)>=3:
            strata.setdefault(len(b),[]).append(b)
    return [(np.array(rows,dtype=np.int32),
             np.array([span(b) for b in rows],dtype=np.int32))
            for rows in strata.values()]


def all_checks():
    pairs=[(2*i,2*i+1) for i in range(1,8)]
    relations=[]
    triangles=[]
    for u,v in combinations(range(1,8),2):
        if u^v<=v:
            continue
        plane=sorted((1,*pairs[u-1],*pairs[v-1],*pairs[(u^v)-1]))
        checks=[positions_word(c) for k in (3,4,7)
                for c in combinations(plane,k) if np.bitwise_xor.reduce(c)==0]
        four=[positions_word(c) for c in combinations(plane,3)
              if 1 not in c and np.bitwise_xor.reduce(c)==0]
        assert len(checks)==15 and len(four)==4
        relations.append(checks)
        triangles.append(four)
    return triangles,relations


def verify():
    stars=(6666,8469,9284,18594,22521)
    assert all(sum((w>>(v-1))&1 for w in stars)==2 for v in range(1,16))
    syndromes=[]
    for w in stars:
        j=sum(((w>>(v-1))&1)*v for v in (1,2,4,8))
        syndromes.append(syndrome_constraint(w^SIMPLEX[j]))
    assert all(inner_type(tuple(syndromes),1,n)==3855 for n in range(2,16,2))
    triangles,relations=all_checks()
    flat=[w for line in triangles for w in line]
    index={w:i for i,w in enumerate(flat)}
    group=linear_group()
    group=group[group[:,1]==1]
    action=np.array([[index[positions_word([int(g[v]) for v in range(1,16)
                                            if (w>>(v-1))&1])]
                      for w in flat] for g in group])
    seen=set()
    reps=[]
    for choices in product(range(4),repeat=7):
        pick=tuple(4*i+c for i,c in enumerate(choices))
        if pick not in seen:
            reps.append(pick)
            seen.update(map(tuple,np.sort(action[:,pick],axis=1).tolist()))
    assert len(seen)==4**7 and len(reps)==26
    weights=np.array([min((lift(v)^d).bit_count() for d in SIMPLEX)
                      for v in range(2048)],dtype=np.int32)
    coherent=0
    worst=None
    for o in reps:
        selected=[flat[k] for k in o]
        # A consistent collection on one three-dimensional complement would
        # give a linear map of the whole Fano plane into nonzero physical edges.
        if any(all(all(not ((v&n).bit_count()%2) for v in range(1,16)
                           if (w>>(v-1))&1) for w in selected)
               for n in range(1,16,2)):
            coherent+=1
            continue
        eq=[syndrome_constraint(w) for w in selected]
        u=independent([v for v in range(2048) if all((v&e).bit_count()%2==0 for e in eq)])
        members=np.array(span(u),dtype=np.int32)
        forbidden=[syndrome_constraint(c) for i,w in enumerate(selected)
                   for c in relations[i] if c!=w]
        values=np.array([[(int(v)&c).bit_count()%2 for c in forbidden]
                         for v in members],dtype=np.int8)
        for bases,sets in matrices(len(u)):
            # Every unwanted formal relation has an odd pairing with at
            # least one basis member. The selected relation holds on all.
            good=values[bases].max(axis=1).min(axis=1).astype(bool)
            if np.any(good):
                denominator=sets.shape[1]
                total=int(weights[members[sets[good]]].sum(axis=1).min())
                assert 8*total>=25*denominator
                if 8*total==25*denominator:
                    worst=True
    assert coherent==1 and worst
    print("All seven type-3855 planes are physically possible; raw total <= 35/4 on all 26 triangle patterns.")


if __name__=="__main__":
    verify()
