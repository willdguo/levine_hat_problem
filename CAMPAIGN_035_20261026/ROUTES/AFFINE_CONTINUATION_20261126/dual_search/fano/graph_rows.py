"""Per-square signed costs of all high pairs, with extra cost on missing physical pairs."""
from fractions import Fraction as F
from functools import lru_cache
from itertools import combinations, product
from math import comb, lcm

import numpy as np

import projection


@lru_cache(None)
def packing_counts(k, missing, rho):
    """Enumerate quarter-integral pair weights. Return attainable (present,missing) totals."""
    pairs=list(combinations(range(k),2))
    weights=np.array(list(product(range(5),repeat=len(pairs))),dtype=np.int16)
    for i in range(k):
        weights=weights[weights[:,[i in e for e in pairs]].sum(axis=1)<=4]
    for direction in (1,2,3):
        weights=weights[weights[:,[i^j==direction for i,j in pairs]].sum(axis=1)
                        <=(4*rho).numerator//(4*rho).denominator]
    absent=np.array([edge in missing for edge in pairs])
    counts=np.column_stack((weights[:,~absent].sum(axis=1),weights[:,absent].sum(axis=1)))
    return np.unique(counts,axis=0)


def price(k, missing, rho, a, fail):
    counts=packing_counts(k,tuple(sorted(missing)),rho)
    den=lcm(a.denominator,fail.denominator)
    actual=F(int(np.max(counts@np.array([int(a*den),int(fail*den)],dtype=np.int64))),4*den)
    all_weight=min(F(1,k-1),rho/max(1,k-2))
    uniform=all_weight*(a*(comb(k,2)-len(missing))+fail*len(missing))
    return max(actual,uniform)


def augment(system, a, m, graph_mode=None):
    """Append group-wise rows. Modes 28,29,30,31 have the pinned physical graph columns."""
    import r26_conditional_verify as base
    from r27_pair_graph_catalogue import SHAPES, features
    from r27_pair_graph_moments import integer_row

    g,b,blocks,*rest=system
    width=blocks[0].shape[1]
    def materialize(row):
        return np.pad(np.array([base.lower_integer(x) for x in row],dtype=np.int64),(0,width-20))
    basic=[materialize(row) for row,rhs in projection.pair_rows(a)]
    if graph_mode is None:
        return (g,b,[np.vstack((block,basic)) for block in blocks],*rest)
    assert graph_mode in (28,29,30,31)
    # The caller supplies the unmodified terminal pair-graph layout. Check the
    # structural normalizations in every group before addressing those columns.
    tag_start=width-10-int(graph_mode in (30,31))
    pos={shape:tag_start-len(SHAPES)+index for index,shape in enumerate(SHAPES)}
    for k in (2,3,4):
        group=[shape for shape in SHAPES if shape[0]==k]
        witness=integer_row(width,{k:-1,**{pos[shape]:1 for shape in group}})
        unsigned=integer_row(width,{tag_start+5+k:2,15+k:-1})
        for block in blocks:
            assert np.any(np.all(block==witness,axis=1)) and np.any(np.all(block==unsigned,axis=1))
        # These are the already paid unsigned high / kernel totals on missing pairs.
        row={15+k:-(k-1),5+k:-max(1,k-2),tag_start+2*(k-2):60,tag_start+2*(k-2)+1:30}
        for shape in group:
            row[pos[shape]]=a*features(*shape)[0]
        basic.append(integer_row(width,row))
        for rho in map(F,("1/4","1/2","3/4","1","3/2","2","3")):
            values={pos[shape]:price(k,features(*shape)[4],rho,a,max(a,m-F(1,2)))
                    for shape in group}
            basic.append(integer_row(width,{15+k:-1,5+k:-rho,**values}))
    return (g,b,[np.vstack((block,basic)) for block in blocks],*rest)
