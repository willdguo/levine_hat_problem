"""Affine fixed-line supports for a minimizing low deficit plus weighted high deficit."""
from fractions import Fraction as F
from math import ceil, floor

import r27_dense_sparse_transfer as transfer
import r29_flat_excess_line as excess
import r29_flat_fixed_difference as difference
import r29_flat_line_phase as phase
from r29_rooted_fano_deficits import rooted_rows

D, W = transfer.D, transfer.W


def correct(data, epsilon, family, high_fee, line_gap):
    """Outside scores decreased by at most epsilon each in the local comparison."""
    out = {}
    for key, value in data.items():
        j = key[0]
        if family in ('difference', 'excess'):
            gamma, price = key[1:3]
        else:
            gamma, price = F(1), key[1]
        uniform = epsilon*(4-j+j*price+2*(gamma-1))
        highs_only = price*min(j*line_gap, high_fee) if j else 0
        out[key] = value - min(uniform,highs_only)
    return out


def global_rows(m, n, w, v, fan, target, budget, weight):
    kwargs = dict(high_only=True, target=target)
    rows, rhs = transfer.comparisons(m, n, 0, 0, w, v, fan, None, **kwargs)
    # The only entries dependent on A in this call are the deficit-count
    # comparisons for two-high lines. Their derivation applies to the
    # weighted high deficits and the original low deficits.
    compare, limits = transfer.comparisons(m, n, budget*D, budget*D, w, v, fan, None, **kwargs)
    assert len(compare) == len(rows)
    use = [(r,b) for r,b,old,b0 in zip(compare,limits,rows,rhs)
           if r != old or b != b0]
    for row, cap in use:
        scaled = list(row)
        for i in (5, 6, 7, 8, 17, 18, 19):
            scaled[i] *= weight
        rows.append(scaled)
        rhs.append(cap)
    return rows, rhs


def assemble(profiles, m, n, a, b, w, v, ul, ur, target, eta,
             *, original_lower=None, phase_rows=True, rooted=True, heterogeneous=True):
    """Enclose the 23-coordinate master on a single closed A,U rectangle.

    original_lower is an optional proved lower bound on the unweighted
    minimizing line deficit, in score units. The base line here realizes
    the minimum of A-eta*U.
    """
    assert F(0) <= eta <= F(1,2) and w >= W//4 and v <= W//2
    assert 0 <= ul <= ur <= b and a <= b and target >= F(5,8)
    assert 2*m*m >= D*D and 1-F(m,2*D) < target
    weight = 1-eta
    budget = max(F(0), (a-eta*ur)/D)
    # All selected lines have A < M-1/2 under S>target; this exact
    # comparison also permits endpoint enclosures straddling that bound.
    lower = max(budget, F(0) if original_lower is None else original_lower)
    high_fee = eta*F(ur,D)
    line_gap = min(high_fee, max(F(0),F(b,D)-lower))
    epsilon = line_gap/2
    rows, rhs = global_rows(m,n,w,v,profiles.source.old.fano(m,n),target,budget,weight)
    def put(r, val=0):
        rows.append(r)
        rhs.append(val)
    def fresh():
        return [0]*23
    if 2*b<=3*m-2*D or n<=3*D//4:
        high = max(0, lower-1-F(n,2*D)+2*target)
        if high:
            put([0]*5+[-1]*4+[0]*14, -7*F(w,W)*high)
            if F(ur,D)<2*high:
                put(fresh(), F(ur,D)-2*high)
    r=fresh();r[9],r[13]=-3,1;put(r)
    r=fresh();r[9],r[22]=-16,7;put(r)
    for (j,price),bound in sorted(correct(profiles.bounds(m,n,a,b,ul,ur),epsilon,'ordinary',high_fee,line_gap).items()):
        r=fresh();r[14+j],r[17+j],r[20+j]=bound,-price,-1;put(r)
    for j in (1,2):
        r=fresh();r[14+j]=2*budget-weight*F(ur,D)
        r[17+j],r[20+j]=-weight*(2 if j==1 else 1),-1;put(r)
    r=fresh();r[16],r[19]=F(ul,D),-1;put(r)
    fixed = correct(profiles.fixed_difference().bounds(m,n,a,b,ul,ur),epsilon,'difference',high_fee,line_gap)
    charged = correct(profiles.global_excess().bounds(m,n,a,b,ul,ur),epsilon,'excess',high_fee,line_gap)
    difference.append_rows(rows,rhs,fixed,m,n,w,v,target)
    excess.append_rows(rows,rhs,charged,m,n,w,v,target)
    if phase_rows:
        phased = correct(profiles.common_phase().bounds(m,n,a,b,ul,ur),epsilon,'phase',high_fee,line_gap)
        phase.append_rows(rows,rhs,phased,m,n,w,v,target)
    if rooted:
        start=len(rows)
        rooted_rows(rows,rhs,F(2*w,W),F(2*v,W),budget,fixed,charged,F(m,D),F(n,D))
        for row in rows[start:]:
            # Rooted high-count identities are homogeneous in the H_k's.
            # In the three high-pair bounds their coefficients are multiplied
            # by weight. The fixed-line charge rows use their actual H'_j.
            for i in (5,6,7,8):
                row[i] *= weight
    if eta and heterogeneous:
        c0=2*budget-weight*F(ur,D)
        def full_j2(adjusted,old):
            return {k:(v if k[0]!=2 else old[k]) for k,v in adjusted.items()}
        ordinary=profiles.bounds(m,n,a,b,ul,ur)
        start=len(rows)
        for (j,price),val in sorted(ordinary.items()):
            if j!=2:continue
            r=fresh();r[16],r[19],r[22]=val,-price,-1;put(r)
        ff=full_j2(fixed,profiles.fixed_difference().bounds(m,n,a,b,ul,ur))
        ef=full_j2(charged,profiles.global_excess().bounds(m,n,a,b,ul,ur))
        difference.append_rows(rows,rhs,ff,m,n,w,v,target)
        excess.append_rows(rows,rhs,ef,m,n,w,v,target)
        if phase_rows:
            pf=full_j2(phased,profiles.common_phase().bounds(m,n,a,b,ul,ur))
            phase.append_rows(rows,rhs,pf,m,n,w,v,target)
        if rooted:
            # The first group of output rows here is independent of the
            # fixed-line banks and has already been included above.
            root_extra,rb=[],[]
            rooted_rows(root_extra,rb,F(2*w,W),F(2*v,W),budget,ff,ef,F(m,D),F(n,D))
            for root_row,cap in zip(root_extra,rb):
                if root_row[19]<0:
                    put(root_row,cap)
        for row in rows[start:]:
            assert row[19]<=0
            rate=-row[19]*eta/weight
            row[16]+=rate*c0
            row[19]-=rate*weight
            row[22]-=rate
    return rows,rhs


def maximum_deficit(m, n, v, target):
    assert 2*m*m>=D*D and 1-F(m,2*D)<target
    return ceil(D*min(2+F(n,D)-4*target,
                     max(3*x-2+(2-x-2*target)/F(v,W) for x in (F(m,D),F(n,D)))))


def verify_rectangle(profiles,l,r,p,q,target,eta,node,*,make_rows=assemble):
    assert 0<l<r<=10000 and F(1,2)<=p<q<=1
    m,n=floor(F(l*D,10000)),ceil(F(r*D,10000))
    w,v=floor(p*W/2),ceil(q*W/2)
    top=maximum_deficit(m,n,v,target)
    if top<0:
        assert node==['Amax']
        return 1
    def visit(a,b,record):
        if record[0]=='a':
            assert b-a>=2 and len(record)==3
            cut=(a+b)//2
            return visit(a,cut,record[1])+visit(cut,b,record[2])
        def use(ul,ur,sub):
            if sub[0]=='u':
                assert ur-ul>=2 and len(sub)==3
                cut=(ul+ur)//2
                return use(ul,cut,sub[1])+use(cut,ur,sub[2])
            assert sub[0]=='dual' and len(sub)==2
            rr,rs=make_rows(profiles,m,n,a,b,w,v,ul,ur,target,eta)
            assert transfer.proves(rr,rs,sub[1],m,n,v,target)
            return 1
        return use(0,b,record)
    return visit(0,top,node)


def verify_saved():
    import gzip
    import json
    from pathlib import Path
    from r29_maximum_line_hyperplanes import Profiles

    with gzip.open(Path(__file__).with_suffix('.json.gz'),'rt') as file:
        record=json.load(file)
    left,right,low,high=record['rect']
    region=(left,right,F(low),F(high))
    assert region==(7999,8000,F(8399,10000),F(21,25))
    target,eta=F(record['tar']),F(record['eta'])
    assert target==F(1259,2000) and eta==F(1,10)
    return verify_rectangle(Profiles(),*region,target,eta,record['tree'])


if __name__=='__main__':
    print('Verified weighted-line leaves',verify_saved(),flush=True)
