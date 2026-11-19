"""Conditional triangle-chart supports at a common inner probability statistic."""

import gzip
import json
from fractions import Fraction as F
from functools import lru_cache
from math import lcm
from pathlib import Path

import numpy as np

import r26_dense_kernel_triangle as triangle
from r26_dense_conditional import constraints, parity_rows
from r26_dense_signed_marks import CENTERED
from r26_dense_outer_clip import SIGNED, SIGNED_CAP

STORE = Path(__file__).with_name('r26_inner_histogram_duals.json.gz')
SINGLETONS = Path(__file__).with_name('r26_inner_histogram_singletons.json.gz')
START, END = F(3,4), F(39,50)
PRICE, SLOPE = F(1,4), F(1)
SCALE = triangle.SCALE
SIGNED_FLAGS = set(json.loads(SIGNED.read_text()))
CENTER_FLAGS = set(json.loads(CENTERED.read_text()))
HIST_KNOTS = tuple(F(i,400) for i in (0,20,35,44,52,58,64,70,76,82,88,94,104,120,150,250))


def name(mark):
    b,a,h,sel=mark
    return f'{",".join(map(str,b))}/{a}/{h}/{",".join(map(str,sel))}'


def local(mark):
    basis,a,h,sel=mark
    rows=parity_rows(basis)
    pairs=[(v,v^a) for v in range(1,16) if v<(v^a)]
    normal,rhs=constraints(a,pairs,sel)
    inn,tri=triangle.triangle(basis,a,h)
    units=np.eye(15,dtype=np.int64)
    ext=[v for v in range(1,16) if (v&h).bit_count()%2]
    lows=[v for j,pair in enumerate(pairs) if j not in sel and pair[0] in ext for v in pair]
    kernel=units[np.asarray(inn)-1].sum(0)
    complete=units[np.asarray(tri)-1].sum(0)
    outside=units[np.asarray(ext)-1].sum(0)
    low=units[np.asarray(lows,dtype=int)-1].sum(0)
    anchor=rows[:,:,a-1]
    mismatches=np.stack([anchor*rows[:,:,v-1]*rows[:,:,(v^a)-1] for v in tri],axis=2)
    bad=(mismatches<0).sum(2)
    errors=(rows[:,:,np.asarray(tri)-1]<0).sum(2)
    stat=((anchor>0)&(bad==2)&(errors==0)).astype(np.int64)
    stat+=2*((anchor>0)&(bad==0)&(errors==2))
    stem=name(mark).rsplit('/',1)[0]
    cap=F(5,8) if stem in CENTER_FLAGS else SIGNED_CAP if stem in SIGNED_FLAGS else None
    return rows,normal,rhs,kernel,complete,outside,low,stat,cap


def plane(state, k, record):
    rows,normal,rhs,ker,tri,out,low,stat,cap=state
    beta,values,cut,tri_price,hist_price=record
    beta,cut,tri_price,hist_price=map(F,(beta,cut,tri_price,hist_price))
    z=[F(values.get(str(i),0)) for i in range(len(rhs))]
    assert 0<=beta<=1 and (beta==1 or cap is not None) and min(*z,cut)>=0
    # The two numerators are eight times T and twice the low-pair sum.
    vi=[beta*F(int(o),8)+PRICE*F(int(l),2)+cut*F(int(ke),6)
        -tri_price*F(int(tr),3) for o,l,ke,tr in zip(out,low,ker,tri)]
    vi=[w-sum(y*int(normal[i,j]) for i,y in enumerate(z)) for j,w in enumerate(vi)]
    den=lcm(hist_price.denominator,*(w.denominator for w in vi))
    coef=np.asarray([int(den*w) for w in vi],dtype=np.int64)
    ph=int(den*hist_price)
    assert (sum(abs(int(x)) for x in coef)+2*abs(ph))*len(rows)<2**61
    constant=F(int((rows@coef-ph*stat).max(1).sum()),den*len(rows))
    constant+=sum(y*r for y,r in zip(z,rhs))+(1-beta)*2*(cap or 0)-PRICE*(4-k)
    return constant,z[16]-z[15]+PRICE*(4-k)/2,beta-cut,tri_price,hist_price


def discover(state,k,m,K,t,xi):
    from scipy.optimize import linprog
    from scipy.sparse import eye,kron,csr_matrix,hstack
    rows,normal,rhs,ker,tri,out,low,stat,cap=state
    R=rows.reshape(-1,15)
    v=np.vstack([normal,-ker/6,tri/3,-tri/3])
    A=np.vstack([(R@v.T).T,stat.ravel(),-stat.ravel()])
    bb=np.r_[np.asarray(rhs,float),-K,t,-t,xi,-xi]
    bb[15:17]=[-m,m]
    vals=R@(float(PRICE)*low/2)
    cand=[-R@(out/8)-vals]
    cb=[K]
    if cap is not None:
        cand.append(-vals)
        cb.append(2*float(cap))
    # Independent nonnegative slack on the parameter inequalities also
    # supplies a valid separating support where the sample is infeasible.
    matrix=np.vstack([np.column_stack([A,np.zeros(len(A)),-np.ones(len(A))]),
                      np.column_stack([np.stack(cand),np.ones(len(cand)),np.zeros(len(cand))])])
    eq=hstack([kron(eye(len(rows)),np.ones((1,16))),csr_matrix((len(rows),2))])
    obj=np.r_[np.zeros(len(R)),-1.,30.]
    sol=linprog(obj,A_ub=matrix,b_ub=np.r_[bb,cb],A_eq=eq,b_eq=np.ones(len(rows))/len(rows),
                bounds=[(0,None)]*len(R)+[(None,None),(0,None)])
    assert sol.success
    z=[F(max(0.,-float(v))).limit_denominator(10000) for v in sol.ineqlin.marginals]
    j=len(rhs)
    assert sum(z[j+5:])==1
    return [str(z[j+5]),{str(i):str(y) for i,y in enumerate(z[:j]) if y},
            str(z[j]),str(z[j+1]-z[j+2]),str(z[j+3]-z[j+4])]


def rounded(line):
    # K may be negative when these supports are evaluated in a low bin.
    z=[-((-x*SCALE)//1) for x in line]
    z[0]+=8   # K>=-7, triangle mean>=-1; all other arguments nonnegative.
    return z


@lru_cache(None)
def metadata():
    marked=triangle.build(marked=True)
    return {k:marked[k,PRICE if k<4 else F(0)] for k in (1,2,3,4)}


def generate(only=None):
    rng=np.random.default_rng(391213)
    candidates=[]
    # Local optimal duals stay valid off these discovery points.
    for m in (.75,.76,.77,.78):
        for K in (.54,.565,.58,.592,.603,.615):
            for t in (.56,.61,.65,.675,.70,.72,.745,.765):
                if 2*K-m-.02<=t<=m+.001:
                    candidates.append((m,K,t))
    meta=metadata()
    kept={}
    for k,flags in meta.items():
        if only and k not in only:continue
        points=np.asarray(candidates)
        vals=[]
        for lines,center,mark in flags:
            base=np.asarray([[float(a),float(b),float(c+1),float(d)] for a,b,c,d in lines])
            bound=(np.c_[np.ones(len(points)),points]@base.T).min(1)
            if center:bound=np.minimum(bound,1.25)
            vals.append(bound)
        allbase=np.stack(vals);peaks=allbase.max(0)
        for j,(lines,center,mark) in enumerate(flags):
            chosen=np.flatnonzero((allbase[j]>=peaks-.004)&(allbase[j]>1.227))
            if not len(chosen):continue
            state=local(mark);recs=[];newlines=[]
            # Focus discovery on the interior and boundaries of the
            # shared-histogram interval, with a deterministic permutation.
            cells=[(i,h) for i in chosen for h in (.065,.11,.14,.16,.18,.20,.225,.25,.30)]
            rng.shuffle(cells)
            for i,h in cells[:180]:
                m,K,t=points[i];w=np.asarray([1,m,K,t,h])
                if newlines and np.min(np.array(newlines)@w)<allbase[j,i]-.014:continue
                record=discover(state,k,m,K,t,h)
                if record in recs:continue
                recs.append(record);newlines.append(np.array(plane(state,k,record),float))
            if recs:kept[name(mark)]=recs
        print('Generated',k,'counts',len(kept),'duals',sum(map(len,kept.values())),flush=True)
    output=SINGLETONS if only=={1} else STORE
    output.write_bytes(gzip.compress(json.dumps(kept,separators=(',',':'),sort_keys=True).encode(),mtime=0))


@lru_cache(None)
def profiles(singletons=False):
    recs=json.loads(gzip.decompress(STORE.read_bytes()));used=set();data={}
    if singletons:
        extra=json.loads(gzip.decompress(SINGLETONS.read_bytes()))
        assert not recs.keys()&extra.keys()
        recs.update(extra)
    for k,flags in metadata().items():
        base=[]; extra=[];center=[]
        for j,(lines,hit,mark) in enumerate(flags):
            base.append([rounded((a,b,c+1,d,F(0)))[:4] for a,b,c,d in lines])
            center.append(hit)
            label=name(mark)
            if label in recs:
                used.add(label);state=local(mark)
                extra.append((j,np.asarray([rounded(plane(state,k,r)) for r in recs[label]],dtype=np.int64)))
        N=max(map(len,base))
        arr=np.broadcast_to(np.array([100*SCALE,0,0,0]),(len(base),N,4)).copy()
        for i,lines in enumerate(base):arr[i,:len(lines)]=lines
        data[k]=arr,np.array(center,dtype=bool),extra
    assert used==set(recs)
    return data

@lru_cache(128)
def aligned_profiles(m,n,hlo,hhi,singletons=False,phase_price=F(0),subtype=None):
    """Rows at common triangle and histogram bins, in the usual count order."""
    assert -7<=hlo<=hhi<=1
    if subtype is None:
        assert START<=m<=n<=END
    else:
        assert subtype in ('disjoint','intersecting','discount3','discount4') and START<=m<=n<=F(177,200)
    lower=max(-F(1),2*hlo-min(n,1-m/3))
    knots=sorted({lower,n,*[F(j,100) for j in range(0,95,2) if lower<F(j,100)<n]})
    if len(knots)<2:return ()
    den=lcm(*(v.denominator for v in (m,n,hlo,hhi,*knots,*HIST_KNOTS)))
    ml,mr,kl,kr=(int(v*den) for v in (m,n,hlo,hhi))
    t=np.asarray([int(v*den) for v in knots]);xi=np.asarray([int(v*den) for v in HIST_KNOTS])
    answers=[]
    for k in range(5):
        simple=max(1-x/2+k*(3*x/2-1)/4 for x in (m,n))+hhi
        if k==0:
            answers.append([simple]*((len(t)-1)*(len(xi)-1)))
            continue
        arr,center,extra=profiles(singletons)[k]
        bound=(F(19,2)-m)/8+hhi/4
        base=den*arr[:,:,0]+np.maximum(ml*arr[:,:,1],mr*arr[:,:,1])+np.maximum(kl*arr[:,:,2],kr*arr[:,:,2])
        upp=(base[None,:,:]+np.maximum(t[:-1,None,None]*arr[:,:,3],t[1:,None,None]*arr[:,:,3])).min(2)
        if np.any(center):
            lim=F(5,4)*den*SCALE
            upp[:,center]=np.minimum(upp[:,center],-((-lim.numerator)//lim.denominator))
        vals=np.broadcast_to(upp[:,None,:],(len(t)-1,len(xi)-1,len(center))).copy()
        if k==3 and phase_price:
            import r27_k3_monochrome as phase
            start,_=phase.verify()
            assert 0<=phase_price<=phase.MAX_PRICE
            marked=[j for j,(_,_,mark) in enumerate(metadata()[3]) if mark==phase.MARK]
            assert len(marked)==1
            bound_mark=(start-m/4-phase_price/16)*den*SCALE
            vals[:,:,marked[0]]=np.minimum(vals[:,:,marked[0]],-((-bound_mark.numerator)//bound_mark.denominator))
        for j,co in extra:
            assert int(np.abs(co).max())*den*20<2**62
            v=den*co[:,0]+np.maximum(ml*co[:,1],mr*co[:,1])+np.maximum(kl*co[:,2],kr*co[:,2])
            v=v[None,:]+np.maximum(t[:-1,None]*co[:,3],t[1:,None]*co[:,3])
            v=v[:,None,:]+np.maximum(xi[None,:-1,None]*co[:,4],xi[None,1:,None]*co[:,4])
            vals[:,:,j]=np.minimum(vals[:,:,j],v.min(2))
        if subtype is not None and k in (3,4):
            if subtype in ('discount3','discount4'):
                import r27_kernel_response as response
                response.clip(vals,k,subtype,m,n,hlo,hhi,den*SCALE)
            else:
                import r27_joint_phase as shared
                shared.clip(vals,k,subtype,phase_price,m,n,hlo,hhi,den*SCALE)
        assert int(np.abs(arr).max())*den*20<2**62
        answers.append([min(simple,max(bound,F(int(z),den*SCALE))) for z in vals.max(2).ravel()])
    return tuple(zip(*answers))


@lru_cache(192)
def mean_profiles(m,n,hlo,hhi,singletons=False,bin_range=None,phase_price=F(0)):
    rows=aligned_profiles(m,n,hlo,hhi,singletons,phase_price)
    if bin_range is not None:
        left,right=bin_range
        bands=len(HIST_KNOTS)-1
        assert left in HIST_KNOTS and right in HIST_KNOTS
        rows=[row for j,row in enumerate(rows) if left<=HIST_KNOTS[j%bands]<right]
    return tuple(dict.fromkeys(rows))


def subdivide(groups,intervals,data,m,n):
    """Split only fixed-kernel events. Exterior uniform marginals remain identical in each."""
    import r26_conditional_verify as base
    from r26_kernel_partition import Intervals
    if not START<=m<=n<=END:return groups,intervals
    output=[];parts=Intervals();parts.types=[]
    cuts=(F(0),F(64,400),F(82,400),F(5,8))
    for item,interval,types in zip(groups,intervals,intervals.types):
        tag,block,supports=item
        lo,hi,marked,_=interval
        if not marked or hi<F(57,100):
            output.append(item);parts.append(interval);parts.types.append(types)
            continue
        prior=[]
        for k in range(5):
            cap=max(1-x/2+k*(3*x/2-1)/4 for x in (m,n))+hi
            if k:
                b=base.support_at_slope(data,(3855,),m,n,lo,hi,k,F(1))
                if b is not None:cap=min(cap,b)
            prior.append(cap)
        for left,right in zip(cuts,cuts[1:]):
            rows=mean_profiles(m,n,lo,hi,True,(left,right))
            if not rows:
                output.append(item);parts.append(interval);parts.types.append(types)
                break
            tightened=tuple(tuple(min(x,y) for x,y in zip(row,prior)) for row in rows)
            supplement=(PRICE,SLOPE,triangle.mean_envelope(tightened),
                        tuple(map(max,zip(*tightened))),True)
            output.append((tag,block,supports+[supplement]))
            parts.append(interval);parts.types.append(types)
    return output,parts


if __name__=='__main__':
    import sys
    if '--generate' in sys.argv:generate({2,3,4})
    if '--singletons' in sys.argv:generate({1})
    data=profiles('--singletons' in sys.argv or '--all' in sys.argv)
    print('Inner-histogram supports',[(k,len(ex),sum(len(co) for _,co in ex)) for k,(_,_,ex) in data.items()])
    print('Example cells',len(mean_profiles(F(19,25),F(19,25),F(57,100),F(59,100))))
