"""Six-flag and complementary supports for the physical-maximum dense chart."""
from fractions import Fraction as F
from functools import lru_cache
import json
from math import ceil,lcm

import numpy as np

import r26_conditional_verify as base
from r24_flat_verify import physical
from r25_signed_dense_four_catalogue import four_high_orbits
from r25_signed_dense_kernel import ORDINARY, REGIMES
from r25_signed_dense_upper import ORDINARY as UPPER, REGIMES as UPPER_REGIMES
from r25_inverse_dense_four import SAVE as MIDDLE, REGIMES as MIDDLE_REGIMES
from r26_dense_conditional import SCALE, constraints, parity_rows, rounded_arrays, support_line
from r26_dense_declare_low import all_failure_floor
from r26_dense_four_central import CRITICAL, CRITICAL_TILTS, critical_probability
from r26_dense_kernel_type import inner_type
from r26_flat_erasure import odd_four_floor
from r26_flat_erasure_two import rank_two_odd_four_floor
from r26_signed_anchor_four import DATA, START, END


def ordinary_cap(m,n):
    assert START<=m<=n<=END
    return max(F(5,8),F(23,32)-m/8)


def critical_cap(m,n):
    assert START<=m<=n<=END
    return min(b+max(s*m,s*n) for t,b,s in CRITICAL_TILTS)


def elementary_modes(m,n,local,deficits,width,cuts,partition=None,listed=None):
    """Build valid kernel bins when an interval crosses prior local certificate bands."""
    dmin,dmax=1-n/2,1-m/2
    knots={F(-4),dmax,*cuts}
    knots.update(dmax-i*width for i in range(1,ceil(F(13,100)/width)+1))
    knots=sorted(h for h in knots if -4<=h<=dmax)
    out=[]
    for lo,hi in zip(knots,knots[1:]):
        rows=[]
        def add(terms):
            rows.append(base.local_row(terms))
        for k in range(5):
            add([(k,3*(dmin-hi)),(5+k,-1)])
            add([(k,-3*(dmax-lo)),(5+k,1)])
        add([(15,1)])
        add([(14,1)])
        for (k,i),val in deficits.items():
            add([(k,val),(5+k,-1),(10+k,-1),(15+k,-base.global_lp.trade.TILTS[i])])
        for (t,k),val in local.items():
            need=min(base.global_lp.averaged.pre(x,k,t) for x in (m,n))-val
            weight=(F(1,2)-t)/4
            if need>0:
                add([(k,need),(5+k,-F(1,6)),(10+k,-weight),(15+k,-weight)])
        if partition is None:
            for tag in (True,False):
                out.append((lo,hi,tag,np.asarray(rows)))
        else:
            for types in partition:
                if max(base.inner_leader(t) for t in types)<m+6*lo:
                    continue
                out.append((lo,hi,types==(3855,),np.asarray(rows)))
                listed.append(types)
    return out


@lru_cache(None)
def profiles():
    """Build affine upper bounds for C from exact existing parity multipliers.

    A row (b,s,z) represents C <= b+sM+zH for that orbit. The six structural
    orbits are kept separate from the complement, also within each kernel type.
    """
    records=json.loads(ORDINARY.read_text())
    additional=json.loads(DATA.read_text())
    fixed=[(json.loads(path.read_text()),regimes) for path,regimes in
           ((UPPER,UPPER_REGIMES),(MIDDLE,MIDDLE_REGIMES))]
    pairs=[(v,v+1) for v in range(2,16,2)]
    selected=[3,4,5,6]
    normals,rhs=constraints(1,pairs,selected)
    groups={}
    counts=[0,0,0]
    for basis,kind in four_high_orbits():
        key=','.join(map(str,basis))
        prior=[records[f'{i}/{key}'] for i in range(len(REGIMES)) if f'{i}/{key}' in records]
        if 'no-cover' in prior or basis in ((13,),(1,482),(1,2,1644),(1,12)):
            assert not physical(basis)
            counts[0]+=1
            continue
        inner=inner_type(basis,1,8)
        leader=base.inner_leader(inner)
        clipped=[(leader/6,-F(1,6))]
        upper=[(F(0),F(1),F(0))]
        if kind=='new-signed':
            # The signed orientation replay includes +M/8 in the raw objective.
            upper.append((F(23,16),-F(1,4),-F(1)))
        else:
            rows=parity_rows(basis)
            total=F(int(rows.sum(2).max(1).sum()),len(rows))
            upper.append((total/8,-F(1,8),-F(3,4)))
            if kind=='old-signed':
                upper.append((F(14*9,16*8),F(0),-F(3,4)))
            certificates={json.dumps(r,sort_keys=True) for r in prior+additional.get(key,[])}
            for price_table,regimes in fixed:
                for i,regime in enumerate(regimes):
                    sparsity=price_table.get(f'{i}/{key}')
                    if isinstance(sparsity,dict):
                        certificates.add(json.dumps([str(regime[2]),sparsity],sort_keys=True))
            us,hs=support_line([json.loads(s) for s in sorted(certificates)],rows,1,8,4,
                              pairs,selected,normals,rhs,F(0))
            upper.extend(us);clipped.extend(hs)
        exceptional=basis in CRITICAL
        counts[1+exceptional]+=1
        flag=(tuple(sorted(set(upper))),tuple(sorted(set(clipped))))
        for label in (inner==3855,('kind',inner)):
            groups.setdefault((label,exceptional),set()).add(flag)
    assert counts==[22,874,6]
    return {k:rounded_arrays(sorted(sets)) for k,sets in groups.items()}


@lru_cache(32768)
def signed_bounds(m,n,lo,hi,t=F(0),tag=None,types=None,open_left=False):
    """Separate upper bounds on H/2+(1/2-t)C+tu for noncritical and six flags.

    tag=True or False selects kernel type 3855 or its complement. None uses
    all types. A tuple of allowed types may instead be supplied as types.
    An absent class has upper bound None. Score bins are closed unless
    open_left=True is supplied with the strict hypothesis lo < H.
    """
    m,n,lo,hi,t=map(F,(m,n,lo,hi,t))
    assert START<=m<=n<=END and -7<=lo<=hi<=1 and 0<=t<F(1,2)
    slope=1/(1-2*t)
    d=lcm(*(x.denominator for x in (m,n,lo,hi)))
    a,b,y,z=[int(x*d) for x in (m,n,lo,hi)]
    num,den=slope.numerator,slope.denominator
    caps=[None,None]
    for (label,exceptional),(upper,kernel) in profiles().items():
        if types is None:
            if isinstance(label,tuple) or (tag is not None and label!=tag):continue
        elif not isinstance(label,tuple) or label[1] not in types:
            continue
        assert int(np.abs(kernel).max())*d*2<2**62
        h=(d*kernel[...,0]+np.maximum(a*kernel[...,1],b*kernel[...,1])).min(1)
        alive=h>=y*SCALE
        if not np.any(alive):continue
        arr=upper[alive]
        assert (int(np.abs(arr).max())*den+SCALE*num)*d*8<2**62
        weighted=den*arr[...,2]+SCALE*num
        at=(den*(d*arr[...,0]+np.maximum(a*arr[...,1],b*arr[...,1]))
            +np.maximum(y*weighted,z*weighted)).min(1)
        cost=(F(1,2)-t)*F(int(at.max()),d*den*SCALE)+t*(F(1,2)+n/4)
        prev=caps[exceptional]
        caps[exceptional]=cost if prev is None else max(prev,cost)
    umin,umax=F(1,2)+m/4,F(1,2)+n/4
    ordinary=ordinary_cap(m,n)
    cut=2*ordinary-umin
    if caps[0] is not None and (lo>cut or (open_left and lo==cut)):
        caps[0]=min(caps[0],(1-2*t)*ordinary+t*(hi+umax))
    if caps[1] is not None:
        for z,b0,s in CRITICAL_TILTS:
            rate=(F(1,2)-t)/(F(1,2)-z)
            # Z_t = rate Z_z + (1-rate)(H+u)/2.
            caps[1]=min(caps[1],rate*(b0+max(s*m,s*n))+
                        (1-rate)*((hi+umax) if rate<=1 else (lo+umin))/2)
    return tuple(caps)


def blocks(m,n,described,types=None):
    """Attach one actual structural-mass variable to every kernel bin."""
    out=[]
    for i,(lo,hi,tag,main) in enumerate(described):
        rows=[]
        def add(terms):
            row=np.zeros(21,dtype=np.int64)
            for i,x in terms:row[i]=base.lower_integer(x)
            rows.append(row)
        add([(20,1),(4,-1)])
        for t in (F(0),F(2,15),F(1,6),F(1,4),F(3,8)):
            good,bad=signed_bounds(m,n,lo,hi,t,tag,None if types is None else tuple(types[i]),
                                   open_left=lo> -4)
            if good is None and bad is None:
                add([(4,1)])
                break
            if bad is None:
                add([(20,1)])
                bad=good
            if good is None:
                add([(4,1),(20,-1)])
                good=bad
            load=min(F(1,2)+x/4-t*(3*x/4-F(1,2)) for x in (m,n))
            add([(4,load-good),(9,-F(1,6)),(19,-(1-2*t)/8),(20,good-bad)])
        out.append((tag,np.vstack((np.pad(main,((0,0),(0,1))),*rows))))
    return out


def rare(m,n,p,q,target):
    odd=max(odd_four_floor(m,n,p,q,target),rank_two_odd_four_floor(m,n,p,q,target))
    old=critical_probability(m,n,p,target)
    rho=max(all_failure_floor(odd,q),(F(6,7)-old)*F(7,5))
    return min(F(3,4)*q**3,F(6,7)-F(3,4)*rho),odd


def jensen_rows(m,n,local,cap):
    ordinary=ordinary_cap(m,n)
    costs=[]
    for k in range(4):
        val=max(1-x/2+k*(3*x/2-1)/8 for x in (m,n))
        val=min(val,local.get((F(0),k),val))
        costs.append(max(0,val-ordinary))
    rows=[];rhs=[]
    for t,b,s in CRITICAL_TILTS:
        excess=max(F(0),b+max(s*m,s*n)-ordinary)
        row=[F(0)]*21;row[20]=1
        for k in range(4):row[k]=-costs[k]
        rows.append(row);rhs.append(ordinary+excess*cap/(1-2*t+2*t*cap))
    return rows,rhs
