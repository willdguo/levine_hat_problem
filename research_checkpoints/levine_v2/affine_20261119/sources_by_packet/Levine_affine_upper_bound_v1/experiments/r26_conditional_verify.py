"""Exact averaging over the score and syndrome of the three kernel positions."""
import argparse
from fractions import Fraction as F
from functools import lru_cache
import gzip
import json
from math import ceil, floor, lcm
from pathlib import Path

import numpy as np

import r26_dense_conditional as conditional
import r26_dense_outer_clip as outer
import r26_uniform as global_lp
from r26_dense_kernel_type import WALSH, WORDS
from r25_signed_dense_kernel import REGIMES as BASE_REGIMES
from r26_dense_four_wide import START as WIDE_START, END as WIDE_END, CAP as WIDE_CAP


GRID = global_lp.SCALE
COEFFICIENT = 2**25
MULTIPLIER = 2**22
SAVE = Path(__file__).with_name("r26_conditional_moments.json.gz")
GOAL = F(127,200)
WIDTH = F(1,125)
REGIMES = tuple(BASE_REGIMES)+((WIDE_START,WIDE_END,WIDE_CAP),)


def lower_integer(x):
    if isinstance(x,(int,np.integer)):
        return int(x)*COEFFICIENT
    return x.numerator*COEFFICIENT//x.denominator


def upper_integer(x):
    if isinstance(x,(int,np.integer)):
        return int(x)*COEFFICIENT
    return -((-x.numerator*COEFFICIENT)//x.denominator)


@lru_cache(None)
def inner_leader(kind):
    members = [i for i in range(16) if kind>>i&1]
    return F(sum(max(7-2*(WORDS[i]^w).bit_count() for w in WALSH) for i in members),
             len(members))


def group_caps(data,kinds,m,n,lo,hi):
    eligible = [t for t in kinds if t==-1 or (inner_leader(t)-m)/6 >= lo]
    caps = []
    for k in range(5):
        values = [conditional.bounds(data,m,n,lo,hi,t,k) for t in eligible]
        caps.append(max((v for v in values if v is not None),default=None))
    return caps


def support_at_slope(data,group,m,n,lo,hi,k,slope):
    """Upper bound C-lambda L + slope H on each surviving flag."""
    lam = F(0) if k==4 else F(1,4)
    elementary = max(1-x/2+k*(3*x/2-1)/4 for x in (m,n))+slope*hi
    raw = ((F(19,2)-m)/8+max((slope-F(3,4))*h for h in (lo,hi)))
    bound = None if k==4 else min(elementary,raw)
    den = lcm(m.denominator,n.denominator,lo.denominator,hi.denominator)
    a,b,y,z = [int(x*den) for x in (m,n,lo,hi)]
    add = int(slope*conditional.SCALE)
    assert add == slope*conditional.SCALE
    for t in group:
        if t!=-1 and (inner_leader(t)-m)/6<lo:
            continue
        pair = data.get((t,k,lam))
        if pair is None:
            continue
        u,h = pair
        assert (int(max(np.abs(u).max(),np.abs(h).max()))+abs(add))*den*16 < 2**62
        H = (den*h[...,0]+np.maximum(a*h[...,1],b*h[...,1])).min(1)
        live = H >= y*conditional.SCALE
        if not np.any(live):
            continue
        u = u[live]
        v = (den*u[...,0]+np.maximum(a*u[...,1],b*u[...,1])
             +np.maximum(y*(u[...,2]+add),z*(u[...,2]+add))).min(1)
        candidate = F(int(v.max()),den*conditional.SCALE)
        bound = candidate if bound is None else max(bound,candidate)
    return bound


def local_row(entries):
    row = np.zeros(20,dtype=np.int64)
    for i,v in entries:
        row[i] = lower_integer(v)
    return row


def mode_matrices(data,m,n,local,deficits,width,with_types=False,described=False,extra_knots=(),
                  type_partition=None,listed=None,clipped_four_cap=None):
    dmax = 1-m/2
    dmin = 1-n/2
    cap4 = (min(cap for lo,hi,cap in REGIMES if lo<=m<=n<=hi)
            if clipped_four_cap is None else clipped_four_cap)
    threshold = 2*cap4-(F(1,2)+m/4)
    # Bins after the first are open on the left. Equality at the clipping
    # threshold belongs to the lower bin, where the unclipped bound is unused.
    knots = {F(-4),dmax,threshold,*extra_knots}
    for i in range(1,ceil(F(13,100)/width)+1):
        knots.add(dmax-i*width)
    knots = sorted(v for v in knots if -4<=v<=dmax)
    known = {t for t,k,lam in data}
    kinds = [(3855,),tuple(sorted(known-{3855}|{-1}))] if type_partition is None else type_partition
    result = []
    for lo,hi in zip(knots,knots[1:]):
        for group in kinds:
            bounds = group_caps(data,group,m,n,lo,hi)
            if all(z is None for z in bounds):
                continue
            rows = []
            def add(entries):
                rows.append(local_row(entries))
            for k,cap in enumerate(bounds):
                if cap is None:
                    add([(k,1)])
                    continue
                add([(k,3*(dmin-hi)),(5+k,-1)])
                add([(k,-3*(dmax-lo)),(5+k,1)])
                base = min(1-x/2+k*(3*x/2-1)/4 for x in (m,n))
                lam = F(1,4) if 1<=k<=3 else F(0)
                add([(k,base-cap),(10+k,-F(1,4)-lam),(15+k,-F(1,4))])
                if k>=1:
                    for slope in (F(3,4),F(1),F(3,2),F(2)):
                        val = support_at_slope(data,group,m,n,lo,hi,k,slope)
                        if val is not None:
                            load = min(1-x/2+k*(3*x/2-1)/4+slope*(1-x/2)
                                       for x in (m,n))
                            add([(k,load-val),(5+k,-slope/3),
                                 (10+k,-F(1,4)-lam),(15+k,-F(1,4))])
            add([(15,1)])
            add([(14,1)])
            for (k,i),val in deficits.items():
                add([(k,val),(5+k,-1),(10+k,-1),(15+k,-global_lp.trade.TILTS[i])])
            for (t,k),val in local.items():
                need = min(global_lp.averaged.pre(x,k,t) for x in (m,n))-val
                if need>0:
                    weight = (F(1,2)-t)/4
                    add([(k,need),(5+k,-F(1,6)),(10+k,-weight),(15+k,-weight)])
            if lo>=threshold:
                cost = min(1-x/2+(3*x/2-1)/2 for x in (m,n))-cap4
                add([(4,cost),(9,-F(1,6)),(14,-F(1,8)),(19,-F(1,8))])
            block = np.asarray(rows)
            if described:
                result.append((lo,hi,group==(3855,),block))
                if listed is not None:
                    listed.append(group)
            else:
                result.append((group==(3855,),block) if with_types else block)
    return result


def common_rows(m,n,p,q,target,low_range=None,total_range=None,high_only=False,high_slack=None):
    d0 = max(0,min(4*(1-x/2+p*(3*x/2-1)-(F(1,2)+x/4)) for x in (m,n)))
    d1 = max(4*(2-x+q*(3*x/2-1)-2*target) for x in (m,n))
    if total_range is not None:
        d0 = max(d0,total_range[0])
        d1 = min(d1,total_range[1])
    ranges = [((10,15),d0,d1)]
    if high_only:
        ranges.append(((15,),max(0,min(4*(1-x/2+p*(3*x/2-1)-(F(1,2)+x/4))
                                              for x in (m,n))),d1))
    if high_slack is not None:
        assert high_only and m>=F(2,3) and p>=F(1,2)
        low,high=high_slack
        base_min=4*(p-F(1,2))*(3*m/2-1)
        base_max=4*(q-F(1,2))*(3*n/2-1)
        ranges.append(((15,),base_min+low,base_max+high))
        if low_range is not None:
            ranges.append(((10,15),base_min+low+low_range[0],
                           base_max+high+low_range[1]))
    if low_range is not None:
        lo,hi = low_range
        ranges.extend([((10,),lo,hi),((15,),max(0,d0-hi),d1-lo)])
    rows = [local_row([(k,k-4*q) for k in range(5)]),
            local_row([(k,4*p-k) for k in range(5)])]
    for tags,lo,hi in ranges:
        sub = [(tag+k,1) for tag in tags for k in range(5)]
        rows.append(local_row(sub+[(k,-hi) for k in range(5)]))
        rows.append(local_row([(i,-v) for i,v in sub]+[(k,lo) for k in range(5)]))
    return np.asarray(rows)


def make_system(primary,rhs,blocks,common,fourier=None,rare=None,tail=None):
    tags = None
    if fourier is not None:
        m,n = fourier
        tags = [exceptional for exceptional,_ in blocks]
        blocks = [block for _,block in blocks]
        primary = [list(row)+[0] for row in primary]
        rhs = list(rhs)
        small_delta = (1-n)/2
        for i in range(1,17):
            x = F(i,16)
            # Tangent at q=x*delta of the cubic bound for the
            # exceptional kernel mass.  E_H s-1/2=delta-sum(R)/3.
            slope = 2*x+3*x*x
            row = [0]*22
            row[5:10] = [-slope/3]*5
            row[21] = 1
            primary.append(row)
            rhs.append(1-small_delta*(slope-x*x-2*x**3))
    if rare is not None:
        assert fourier is not None
        cap,missing = rare
        primary = [row+[0] for row in primary]
        upper = [0]*23
        upper[22] = 1
        primary.append(upper)
        rhs.append(cap)
        absent = upper.copy()
        absent[4] = -1
        primary.append(absent)
        rhs.append(-missing)
        common = np.pad(common,((0,0),(0,1)))
    if tail is not None:
        assert tags is not None and all(isinstance(tag,tuple) for tag in tags)
        primary = [row+[0] for row in primary]
        upper = [0]*len(primary[0])
        upper[-1] = 1
        primary.append(upper)
        rhs.append(tail)
    g = np.asarray([[lower_integer(v) for v in row] for row in primary],dtype=np.int64)
    b = np.asarray([upper_integer(v) for v in rhs],dtype=np.int64)
    return g,b,[np.vstack((block,common)) for block in blocks],tags


def discover(system):
    from scipy.optimize import linprog
    from scipy.sparse import block_diag, csr_matrix, eye, hstack, vstack
    g,b,blocks,tags = system[:4]
    cross = system[4] if len(system)>4 else None
    auxiliary = system[5] if len(system)>5 else 0
    groups = len(blocks)
    matrix = block_diag([g,*blocks],format='csr')/COEFFICIENT
    rhs = np.r_[b/COEFFICIENT,np.zeros(matrix.shape[0]-len(b))]
    if cross is not None:
        weights,limits=cross
        extra=hstack((csr_matrix((len(limits),g.shape[1])),
                      *(csr_matrix(w) for w in weights)),format='csr')/COEFFICIENT
        matrix=vstack((matrix,extra),format='csr')
        rhs=np.r_[rhs,limits/COEFFICIENT]
    equality = g.shape[1]-1
    modal_width = blocks[0].shape[1]
    if tags is None:
        link_blocks = [eye(20,21),*[-eye(20) for _ in blocks]]
    else:
        head = np.eye(equality,g.shape[1])
        head[20:,20:] = np.eye(equality-20,g.shape[1]-20,k=1)
        link_blocks = [csr_matrix(head)]
        for tag in tags:
            main_tag,tail_tag = tag if isinstance(tag,tuple) else (tag,None)
            link = np.zeros((equality,modal_width))
            link[:20,:20] = -np.eye(20)
            link[20,:] = [-int(main_tag)]*5+[0]*(modal_width-5)
            if modal_width-auxiliary>20:
                link[21,20] = -1
            if tail_tag is not None:
                link[-1,:] = [-int(tail_tag)]*5+[0]*(modal_width-5)
            link_blocks.append(csr_matrix(link))
    links = hstack(link_blocks,format='csr')
    obj = np.zeros(g.shape[1]+modal_width*groups)
    obj[20] = -1
    res = linprog(obj,A_ub=matrix,b_ub=rhs,A_eq=links,b_eq=np.zeros(equality),bounds=(0,None))
    if not res.success:
        slack = -np.ones((matrix.shape[0],1))
        res = linprog(np.r_[obj,100],A_ub=hstack((matrix,csr_matrix(slack))),
                      b_ub=rhs,A_eq=hstack((links,csr_matrix((equality,1)))),
                      b_eq=np.zeros(equality),bounds=(0,None))
    assert res.success,res.message
    def pack(z,positive):
        a = np.rint(-z*MULTIPLIER).astype(np.int64)
        assert not positive or np.all(a>=0)
        return [[int(i),int(a[i])] for i in np.flatnonzero(a)]
    dual = res.ineqlin.marginals
    cert = [pack(dual[:len(b)],True),pack(res.eqlin.marginals,False)]
    offset = len(b)
    for block in blocks:
        cert.append(pack(dual[offset:offset+len(block)],True))
        offset += len(block)
    if cross is not None:
        cert.append(pack(dual[offset:],True))
    return cert


def product(cert,matrix):
    if len(cert)>=4:
        ids,weight=zip(*cert)
        assert min(ids)>=0 and max(ids)<len(matrix) and min(weight)>=0
        part=matrix[list(ids)]
        # The magnitude of every intermediate partial sum is bounded
        # by this product. Larger duals use the Python integer path.
        size=max(abs(int(part.min())),abs(int(part.max())))
        if max(weight)<2**62 and size*sum(weight)<2**62:
            return (np.asarray(weight,dtype=np.int64)@part).tolist()
    out = [0]*matrix.shape[1]
    for i,z in cert:
        assert 0<=i<len(matrix) and z>=0
        for j,v in enumerate(matrix[i]):
            if v:
                out[j] += z*int(v)
    return out


def certify(system,cert):
    matrix,rhs,blocks,tags = system[:4]
    cross = system[4] if len(system)>4 else None
    auxiliary = system[5] if len(system)>5 else 0
    assert len(cert)==len(blocks)+2+(cross is not None)
    scale = MULTIPLIER*COEFFICIENT
    v = [0]*(matrix.shape[1]-1)
    for j,z in cert[1]:
        assert 0<=j<len(v)
        v[j] += z*COEFFICIENT
    gr = product(cert[0],matrix)
    score = sum(z*int(rhs[i]) for i,z in cert[0])
    if cross is not None:
        _,limits=cross
        score += sum(z*int(limits[i]) for i,z in cert[-1])
    caps = [1]*5+[30]*5+[40]*10+[1]*(matrix.shape[1]-20)
    global_link = v[:20]+[-scale]+v[20:]
    score += sum(max(0,-r-s)*c for r,s,c in zip(gr,global_link,caps))
    maximum = 0
    for ii,(block,weights) in enumerate(zip(blocks,cert[2:])):
        sums = product(weights,block)
        if cross is not None:
            sums = [a+b for a,b in zip(sums,product(cert[-1],cross[0][ii]))]
        residual = [s-r for s,r in zip(v[:20],sums)]
        if tags is not None:
            main_tag,tail_tag = tags[ii] if isinstance(tags[ii],tuple) else (tags[ii],False)
            extra = (v[20] if main_tag else 0)+(v[-1] if tail_tag else 0)
            for k in range(5):
                residual[k] += extra
        # The mode-count masses sum to one over all modes and counts.
        # Its four low/high exterior deficits and three kernel deficits
        # are each bounded by five times the applicable number of points.
        for k in range(5):
            cost = (residual[k]+15*max(0,residual[5+k])
                    +5*(4-k)*max(0,residual[10+k])+5*k*max(0,residual[15+k]))
            if k==4 and len(sums)-auxiliary>20:
                cost += max(0,v[21]-sums[20])
            if auxiliary:
                cost += sum(max(0,-a) for a in sums[-auxiliary:])
            maximum = max(maximum,cost)
    return F(score+maximum,scale)


def high_mean_rows(rows,rhs,m,n,local):
    # E_C s plus one quarter of the exterior low deficit is <= u.
    # Thus the same positive multiple of that deficit can be charged in
    # every global tilted four-high comparison.
    for t in sorted({t for t,k in local if k==4 and t>0}):
        row = [F(0)]*21
        row[20] = 1
        for k in range(5):
            row[10+k] += t/4
            if k==4:
                row[k] -= local[t,4]
            else:
                row[k] -= max(global_lp.averaged.pre(x,k,t) for x in (m,n))
                row[5+k] += F(1,6)
                row[10+k] += (F(1,2)-t)/4
                row[15+k] += (F(1,2)-t)/4
        rows.append(row)
        rhs.append(F(0))


def run(raw,marked,outer_data,cond_data,target,saved,generate,width=WIDTH,
        first=None,last=None,report=False,fourier=False,high_only=False,score_limit=None):
    limit = target if score_limit is None else score_limit
    assert limit>=target
    @lru_cache(maxsize=128)
    def context(l,r):
        m,n = F(l,GRID),F(r,GRID)
        local,deficits = global_lp.build_local(raw,marked,l,r)
        return local,deficits,mode_matrices(cond_data,m,n,local,deficits,width,with_types=fourier)
    count = 0
    worst = F(0)
    def visit(l,r,p,q):
        nonlocal count,worst
        m,n = F(l,GRID),F(r,GRID)
        key = '/'.join(map(str,(l,r,p,q)))
        if generate or key in saved:
            local,deficits,blocks = context(l,r)
            passive = outer.bounds(outer_data,m,n,p,q)
            rows,rhs = global_lp.system(m,n,p,q,local,deficits,passive)
            if high_only:
                high_mean_rows(rows,rhs,m,n,local)
            system = make_system(rows,rhs,blocks,common_rows(m,n,p,q,target,high_only=high_only),
                                 fourier=(m,n) if fourier else None)
            cert = discover(system) if generate else saved[key]
            ub = certify(system,cert)
            if ub<=limit:
                if generate:
                    saved[key]=cert
                count += 1
                worst = max(worst,ub)
                return
            assert generate,(key,ub)
        if r-l >= (q-p)*GRID/10 and r-l>1:
            mid=(l+r)//2
            visit(l,mid,p,q)
            visit(mid,r,p,q)
        else:
            assert q-p>F(1,1024),(key,float(ub) if generate else "missing")
            mid=(p+q)/2
            visit(l,r,p,mid)
            visit(l,r,mid,q)
    first = floor(F(12,5)*(target-F(1,3))*GRID) if first is None else first
    last = ceil(8*(F(3,4)-target)*GRID) if last is None else last
    knots = {first,last}
    for a,b,_ in REGIMES:
        for x in (a,b):
            if first<x*GRID<last:
                knots.add(int(x*GRID))
    knots.update(range(100*((first+99)//100),last,100))
    ordered = sorted(knots)
    for l,r in zip(ordered,ordered[1:]):
        visit(l,r,F(1,2),F(1))
        if report:
            print('Covered through',r,'on',count,'rectangles',flush=True)
    assert count==len(saved)
    return count,worst


if __name__=='__main__':
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--generate',action='store_true')
    args = ap.parse_args()
    raw,marked = global_lp.setup()
    data = {} if args.generate else json.loads(gzip.decompress(SAVE.read_bytes()))
    n,worst = run(raw,marked,outer.profiles(),conditional.profiles(),
                  GOAL,data,args.generate,report=args.generate)
    if args.generate:
        SAVE.write_bytes(gzip.compress(json.dumps(data,separators=(',',':')).encode(),mtime=0))
    print('Certified dense signed score',GOAL,'on',n,'rectangles. Worst upper',worst)
