"""Downward signed caps on every ordinary four-high chart."""
from fractions import Fraction as F
import argparse
import json
from pathlib import Path

import numpy as np

from r24_flat_verify import lift,physical
from r25_signed_dense_four_catalogue import four_high_orbits
from r25_signed_dense_kernel import ORDINARY,REGIMES
from r26_dense_conditional import constraints,parity_rows
from r26_dense_four_central import CRITICAL
from r26_dense_declare_low import missing,weights
from r26_dense_outer_clip import tilted_line

START,END,CAP=F(707,1000),F(95,100),F(5,8)
DATA=Path(__file__).with_suffix('.json')


def parity_low_normals(basis,anchor,pairs):
    # An unmatched anchor line obeys the stronger unsigned pair bound.
    return {17+j for j,(v,w) in enumerate(pairs) if any(
        (lift(s)&sum(1<<(i-1) for i in (anchor,v,w))).bit_count()%2 for s in basis)}


def valid(z,t,normals,anchor,hk,ck,low,lam,parity_low,alpha=F(8)):
    assert 0<alpha<=8
    w=[24*h+(24-48*t)*c for h,c in zip(hk,ck)]
    # A numerical deficit uses q-alpha*n. The score being bounded in H
    # and C instead uses q-8*n and supplies the extra nonnegative penalty.
    actual=[24*h+(24-48*t)*F(1,8)*int(c>0) for h,c in zip(hk,ck)]
    w=[v+(8/alpha-1)*u for v,u in zip(w,actual)]
    w[anchor-1]+=(24-48*t)*lam*low/2+12*t
    signed=np.asarray(normals).copy()
    for j in parity_low:
        signed[j]=0
    residual=np.asarray(w,dtype=object)-np.asarray(z,dtype=object)@signed
    return min(v for j,v in enumerate(residual) if j!=anchor-1)>=0


def discover(rs,nr,rb,a,hk,ck,k,lam,m,parity_low,alpha=F(8)):
    from scipy.optimize import linprog
    from scipy.sparse import csr_matrix,eye,hstack,kron
    # First variables choose each coset's Walsh word. The next fourteen
    # variables allow independent downward slacks at all nonanchor points.
    rows=rs.reshape(-1,15)
    count=len(rs)
    units=np.eye(15)
    anchor=units[a-1]
    other=units[np.arange(15)!=a-1,:]
    outside=np.array(ck,float)+float(lam)*(4-k)*anchor/2
    full=np.vstack((rows,-other))
    norms=(full@nr.T).T
    for j in parity_low:
        norms[j,len(rows):]=0
    matrix=np.column_stack([np.vstack((norms,-full@outside,-full@anchor/4)),[0]*len(rb)+[1,1]])
    rhs=np.array([*rb,-lam*(4-k),F(1,2)],float)
    rhs[15:17]=[-float(m),float(m)]
    cost=np.r_[-24*full@np.array(hk,float),-24]
    extra=float(8/alpha-1)
    raw_out=np.array([1/8 if c else 0 for c in ck])
    matrix[-2,len(rows):len(full)]+=extra*(other@raw_out)
    cost[len(rows):len(full)]+=24*extra*(other@np.array(hk,float))
    eq=hstack((kron(eye(count),np.ones((1,16))),csr_matrix((count,15))))
    bounds=[(0,None)]*len(full)+[(None,None)]
    result=linprog(cost,A_eq=eq,b_eq=np.ones(count)/count,A_ub=matrix,b_ub=rhs,bounds=bounds)
    if not result.success:
        assert result.status==2
        matrix=np.column_stack((matrix,np.r_[-np.ones(24),0,0]))
        eq=hstack((eq,csr_matrix((count,1))))
        result=linprog(np.r_[cost,10000],A_eq=eq,b_eq=np.ones(count)/count,
                       A_ub=matrix,b_ub=rhs,bounds=[*bounds,(0,None)])
    assert result.success
    dual=[F(max(0,-float(s))).limit_denominator(1000000) for s in result.ineqlin.marginals]
    t=dual[-1]/48
    assert dual[-1]+dual[-2]==24 and valid(dual[:-2],t,nr,a,hk,ck,4-k,lam,parity_low,alpha)
    return dual[:-2],t


def verify(generate=False,start=START,end=END):
    assert 0<=start<=end<=1
    stored=json.loads(ORDINARY.read_text());sup={} if generate else json.loads(DATA.read_text())
    counts=[0]*4;seen=set();poss=set()
    a=1;pairs=[(v,v+1) for v in range(2,16,2)];sel=[3,4,5,6]
    nr,rb=constraints(a,pairs,sel);hk,ck=weights(a,8,pairs,sel,F(0))
    for basis,kind in four_high_orbits():
        if kind=='new-signed':counts[0]+=1;continue
        key=','.join(map(str,basis))
        previous=[stored[f'{j}/{key}'] for j in range(len(REGIMES)) if f'{j}/{key}' in stored]
        if 'no-cover' in previous or basis in ((13,),(1,482),(1,2,1644),(1,12)):
            assert not physical(basis);counts[1]+=1;continue
        rows=parity_rows(basis);lead=F(int(rows.sum(2).max(1).sum()),len(rows))
        pl=parity_low_normals(basis,a,pairs)
        assert all(j<20 for j in pl)
        raw=((lead+2)/16,-F(1,8)) if kind!='old-signed' else ((14*F(9,16)+2)/16,-F(1,16))
        lines=[raw,(F(3,4),-F(1,8))]
        structural=set()
        def load(rec):
            t=F(rec[0]);z=[F(rec[1].get(str(i),0)) for i in range(24)]
            if not valid(z,t,nr,1,hk,ck,0,F(0),pl):return
            line=tilted_line(rows,nr,rb,a,hk,ck,0,F(0),z,t)
            if not any(z[20:]):
                structural.add((t,*line,sum(z[:15])/48))
            lines.append(line)
        for rec in previous:load(rec)
        if key in sup:
            seen.add(key)
            for rec in sup[key]:load(rec)
        critical=basis in CRITICAL
        if critical:
            # The raw-score tilt carries one sixth of the gap from m to
            # the actual signed pointwise maximum. The other tilt can drop
            # any such nonnegative surplus.
            need=(F(0),F(1,2),F(1,6),F(1,6))
            if need not in structural:
                assert generate
                z,t=discover(rows,nr,rb,a,hk,ck,4,F(0),F(77,100),pl)
                rec=[str(t),{str(i):str(v) for i,v in enumerate(z) if v}]
                load(rec);sup.setdefault(key,[]).append(rec);seen.add(key)
            assert need in structural and any(x[:3]==(F(1,6),F(2,3),-F(1,24)) for x in structural)
            poss.add(basis)
        else:
            while (probe:=missing(lines,start,end,CAP)) is not None:
                assert generate,(key,probe)
                z,t=discover(rows,nr,rb,a,hk,ck,4,F(0),probe,pl)
                rec=[str(t),{str(i):str(v) for i,v in enumerate(z) if v}]
                assert rec not in sup.get(key,[])
                sup.setdefault(key,[]).append(rec);load(rec);seen.add(key)
                assert min(b+s*probe for b,s in lines)<=CAP,(key,probe)
        counts[2+int(critical)]+=1
    assert sum(counts)==902 and poss==set(CRITICAL) and seen==set(sup)
    if generate:DATA.write_text(json.dumps(sup,separators=(',',':'))+'\n')
    print('Checked downward signed four-high catalogue:',counts,'supplemental:',len(sup),flush=True)

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--generate',action='store_true')
    verify(parser.parse_args().generate)
