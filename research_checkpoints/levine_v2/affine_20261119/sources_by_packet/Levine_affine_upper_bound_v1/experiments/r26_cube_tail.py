"""Cross moments of the exterior high count and the marked kernel lines on one cube."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from math import comb
from pathlib import Path
import json

import numpy as np

from r26_conditional_verify import lower_integer, upper_integer, COEFFICIENT


@lru_cache(None)
def patterns():
    faces=[tuple(sum(1<<i for i in range(8) if (h&i).bit_count()%2==t)
                 for t in (0,1)) for h in range(1,8)]
    pasch={sum(1<<(h-1) for h in range(1,8) if (h&i).bit_count()%2)
           for i in range(1,8)}
    marks=[t for t in range(128) if t.bit_count()<=3 or t in pasch]
    assert len(marks)==71
    counts=[tuple((w&face).bit_count() for row in faces for face in row)
            for w in range(256)]
    states=set()
    for t in marks:
        normals=[h for h in range(1,8) if t>>(h-1)&1]
        kind=(len(normals),len(normals)==3 and normals[0]^normals[1]==normals[2])
        for w,ks in enumerate(counts):
            all_hits=tuple(ks.count(k) for k in range(5))
            tail_hits=tuple(sum((t>>(i//2))&1 for i,kk in enumerate(ks) if kk==k) for k in range(5))
            states.add((kind,w.bit_count(),all_hits,tail_hits))
    assert len(states)==96
    return tuple(sorted(states))


def is_tail(interval,m,n):
    lo,hi,kind,tag=interval
    # Use the bin on the strict upper side when a score equals a knot.
    return bool(kind and tag and n<=F(7,8) and (n<=F(31,40)
                or lo>min(F(43,72),F(23,36)-m/18)))


def choose(n,i):
    return comb(n,i) if n>=i else 0


def orbit_terms(p,q):
    # Return inequalities E[b(cube)] <= h; all coefficients are rational.
    states=patterns(); kinds=sorted({s[0] for s in states}); terms=[]
    def bound(fn,lo,hi):
        vals=tuple(fn(s) for s in states)
        terms.append((vals,hi));terms.append((tuple(-v for v in vals),-lo))
    bound(lambda s:1,1,1)
    for kind in kinds:
        terms.append((tuple((s[1]-8*q)*int(s[0]==kind) for s in states),0))
        terms.append((tuple((8*p-s[1])*int(s[0]==kind) for s in states),0))
    def hits(s,marked,k):
        return s[3][k] if marked else s[2][k]-s[3][k]
    for marked in (False,True):
        for k in range(5):
            # Conditional on the line generators and first exterior face,
            # the opposite face still has an independent uniform exterior
            # base and hence mean high count 4*p_actual.
            terms.append((tuple(hits(s,marked,k)*(s[1]-k-4*q) for s in states),0))
            terms.append((tuple(hits(s,marked,k)*(4*p-s[1]+k) for s in states),0))
        # An opposite-face test has expectation E[1_marked (E[test|I])^2].
        # Choosing sparse tests captures the order-two moment matrix of the
        # five conditional face masses, including negative cross terms.
        for i in range(5):
            for j in range(i):
                for z in (F(1,4),1,4):
                    f=[(1 if k==i else -z if k==j else 0) for k in range(5)]
                    terms.append((tuple(-sum(hits(s,marked,k)*f[k]*f[s[1]-k]
                                             for k in range(5) if 0<=s[1]-k<=4)
                                        for s in states),0))
    # The first three points of any distinct triple are affinely independent.
    # Centered factorial moments keep interval errors at powers of q-p.
    mid=(p+q)/2;rad=(q-p)/2
    for j in (2,3):
        def centered(s):
            r=s[1]
            return sum(choose(r,i)*comb(8-i,j-i)*(-mid)**(j-i) for i in range(j+1))
        err=comb(8,j)*rad**j
        bound(centered,-err if j%2 else 0,err)
    # Each 4-subset is one of 14 planes or one of 56 affine bases.
    # Center the 56 independent fourth moments using the moments up to three.
    def fourth(s):
        corr=sum(choose(s[1],i)*comb(8-i,4-i)*(-mid)**(4-i) for i in range(4))
        return choose(s[1],4)-s[2][4]+F(4,5)*corr
    bound(fourth,0,56*rad**4)
    # Every 5-subset consists of a unique plane and an independent fifth point.
    terms.append((tuple(choose(s[1],5)-4*q*s[2][4] for s in states),0))
    terms.append((tuple(4*p*s[2][4]-choose(s[1],5) for s in states),0))
    # A 6-subset is the union of three parallel complete pairs. Its
    # missing pair singles out the common direction h. Conditional on h
    # the other three start points are independent. If x=P(HH|h),
    # E x=p_actual^2 and E x^2=P4 while E choose(r,6)=28 E x^3.
    lower=max(F(0),2*p-1);upper=q
    for i in range(5):
        z=lower+(upper-lower)*F(i,4)
        terms.append((tuple(2*(lower+2*z)*s[2][4]-choose(s[1],6) for s in states),
                      28*((2*lower*z+z*z)*q*q-lower*z*z)))
        terms.append((tuple(choose(s[1],6)-2*(upper+2*z)*s[2][4] for s in states),
                      28*(upper*z*z-(2*upper*z+z*z)*p*p)))
    # Pairwise marks on the kernel lines have second moment E[a_h^2].
    # Tangents to E[choose(t,2)] >= 21*(E[t]/7)^2.
    for i in range(17):
        z=F(i,32)
        terms.append((tuple(6*z*s[0][0]-choose(s[0][0],2) for s in states),21*z*z))
    return terms


def augment(system, intervals, m,n,p,q):
    """Add the full 96-state lift to an existing exact conditional LP system."""
    assert 0<=p<=q<=1
    g,b,blocks,tags=system[:4]
    is_marked=[is_tail(tag,m,n) for tag in intervals]
    if not any(is_marked):
        return system
    assert len(intervals)==len(blocks)
    prior=list(system[4][0]) if len(system)>4 else None
    oldlimits=system[4][1] if prior is not None else []
    aux=system[5] if len(system)>5 else 0
    states=patterns(); dim=len(states);oldwidth=blocks[0].shape[1]
    rows=cross_rows(p,q)
    # Each conditional group can take its group mass times the same joint
    # 96-state law. Individual auxiliary variables are between zero and group
    # mass, as used in the host's residual bound; only their sums are needed.
    padded=[np.pad(v,((0,0),(0,dim))) for v in blocks]
    matrices=[]
    cube=np.asarray([[lower_integer(x) for x in vals] for vals,_,_,_ in rows],dtype=np.int64)
    for i,marked in enumerate(is_marked):
        a=np.zeros((len(rows),oldwidth+dim),dtype=np.int64)
        a[:,oldwidth:]=cube
        a[:,:5]=np.asarray([[lower_integer(F(h)+(v if marked else 0))
                            for h,v in zip(allc,markc)] for _,allc,markc,_ in rows])
        if prior is not None:
            a=np.vstack((np.pad(prior[i],((0,0),(0,dim))),a))
        matrices.append(a)
    limits=np.r_[np.asarray(oldlimits,dtype=np.int64),
                 np.asarray([upper_integer(rhs) for _,_,_,rhs in rows],dtype=np.int64)]
    return g,b,padded,tags,(matrices,limits),aux+dim


@lru_cache(32)
def cross_rows(p,q):
    states=patterns()
    lhs=orbit_terms(p,q)
    rows=[(coeff,[F(0)]*5,[F(0)]*5,rhs) for coeff,rhs in lhs]
    for k in range(5):
        for idx in (2,3):
            for sign in (1,-1):
                vals=[sign*s[idx][k] for s in states]
                allc=[0]*5;markc=[0]*5
                (allc if idx==2 else markc)[k]=-14*sign
                rows.append((vals,allc,markc,0))
    return rows


def witness(system,extended_cert):
    """Extract just the cube multiplier from a discovered full-LP dual."""
    offset=len(system[4][1]) if len(system)>4 else 0
    return [[i-offset,v] for i,v in extended_cert[-1] if i>=offset and v]


@lru_cache(None)
def witnesses():
    return json.loads(Path(__file__).with_name('r26_cube_tail_witnesses.json').read_text())


@lru_cache(256)
def _projection(p,q,duals):
    cuts=cross_rows(p,q); nstates=len(patterns())
    left=[];right=[];values=[]
    for dual in duals:
        if not dual:continue
        assert all(0<=i<len(cuts) and x>=0 for i,x in dual)
        residual=[sum(x*cuts[i][0][j] for i,x in dual) for j in range(nstates)]
        const=sum(x*cuts[i][3] for i,x in dual)-min(residual)
        un=[sum(x*cuts[i][1][j] for i,x in dual) for j in range(5)]
        ma=[sum(x*cuts[i][2][j] for i,x in dual) for j in range(5)]
        scale=max(1,*map(abs,un),*map(abs,ma))
        left.append([lower_integer(F(v,scale)) for v in un])
        right.append([lower_integer(F(x+y,scale)) for x,y in zip(un,ma)])
        values.append(upper_integer(F(const,scale)))
    return left,right,values


def project(system,intervals,m,n,p,q,duals=None):
    """Add projected cuts using integer multipliers, with no auxiliary variables."""
    g,b,blocks,tags=system[:4]
    chosen=witnesses() if duals is None else duals
    left,right,values=_projection(p,q,tuple(tuple(map(tuple,w)) for w in chosen))
    if not values:
        return system
    prior,limits=system[4] if len(system)>4 else ([None]*len(blocks),[])
    matrices=[]
    for iv,block,previous in zip(intervals,blocks,prior):
        a=np.zeros((len(values),block.shape[1]),dtype=np.int64)
        a[:,:5]=right if is_tail(iv,m,n) else left
        matrices.append(a if previous is None else np.vstack((previous,a)))
    out=(g,b,blocks,tags,(matrices,np.r_[np.asarray(limits,dtype=np.int64),np.asarray(values,dtype=np.int64)]))
    return (*out,system[5]) if len(system)>5 else out


if __name__=='__main__':
    print('96 joint states by marked Fano line orbit:',Counter(s[0] for s in patterns()))


def pair_covariance(system,iv,m,n,p,q):
    """Use E_h(a_h-u-s(c_h-v))^2>=0 on the tail frequency and high autocorrelation."""
    g,b,blocks,tags=system[:4]
    v=(p*p+q*q)/2;eq=(q*q-p*p)/2
    added=[];rhs=[]
    for u in (F(1,4),F(3,8),F(7,16),F(15,32),F(1,2)):
        for ss in (F(1,8),F(1,4),F(1,2),F(1),F(2),F(4),F(8)):
            for s in (ss,-ss):
                # E a^2 <= tau/2 and E ac = sum (k choose 2) tail_k/6.
                # E c^2 = P4, E c = p_actual^2 in [v-eq,v+eq].
                common=[-s*s if k==4 else 0 for k in range(5)]
                tail=[2*u-F(1,2)-2*s*v+2*s*F(comb(k,2),6) for k in range(5)]
                base=(u-s*v)**2+2*s*(u-s*v)*v+abs(2*s*(u-s*v))*eq
                scale=max(1,abs(s*s),*(abs(x) for x in tail))
                added.append((common,tail,scale));rhs.append(upper_integer(base/scale))
    prev,limits=system[4]if len(system)>4 else ([None]*len(blocks),[])
    out=[]
    for interval,block,pv in zip(iv,blocks,prev):
        marked=is_tail(interval,m,n)
        a=np.zeros((len(added),block.shape[1]),dtype=np.int64)
        for j,(r,t,den) in enumerate(added):
            a[j,:5]=[lower_integer(F(x+(z if marked else 0),den))for x,z in zip(r,t)]
        out.append(a if pv is None else np.vstack((pv,a)))
    value=(g,b,blocks,tags,(out,np.r_[np.asarray(limits,dtype=np.int64),np.asarray(rhs,dtype=np.int64)]))
    return (*value,system[5]) if len(system)>5 else value
