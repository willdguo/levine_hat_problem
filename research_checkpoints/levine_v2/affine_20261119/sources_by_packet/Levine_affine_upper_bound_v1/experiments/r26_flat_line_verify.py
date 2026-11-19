"""Exact sparse bound using a maximal line containing two high points.

The fixed line contributes no sample positions to the outside mean. Its
deficit is a parameter. Each four-point outside sample has j=0,1,2 high
points with E j=4w. All arithmetic used in the proof is integer or rational.
"""
from fractions import Fraction as F
from itertools import combinations
from pathlib import Path
import gzip
import json

import numpy as np

import r24_anchor_verify as anchor


CERTIFICATES = Path(__file__).with_name("r26_flat_line_certificates.json.gz")
TILTS = (F(1,2), F(1))
MULTIPLIER_SCALE = 2**22
COEFFICIENT_SCALE = 2**24
GRID = 550000
TARGET = F(7,11)


def deficit_planes(cuts, pair_rows, point_rows, rhs, objective, witnesses, j, t):
    n = len(cuts)
    planes = [(F(0), F(0), F(0))]
    for witness in witnesses:
        z = np.zeros(len(rhs), dtype=np.int64)
        for index, value in witness:
            assert 0 <= index < len(z) and 0 < value <= 1001*MULTIPLIER_SCALE
            z[index] = value
        assert int(sum(map(int,z))) < 2**35
        parity = -(z @ point_rows)
        signed = objective - z @ pair_rows
        assert n*sum(abs(int(c)) for c in parity) < 2**61
        # The seven signed pair scores lie in [-9,1].
        support = F(int((cuts @ parity).max(axis=1).sum()),n)
        support += int(np.maximum(signed,-9*signed).sum())
        c, m, a = (F(int(v),2*MULTIPLIER_SCALE) for v in z @ rhs)
        planes.append((F(4-j)-support/MULTIPLIER_SCALE-c,
                       j*t-F(4-j,2)-m, -a))
    return planes


def local_profiles(source=CERTIFICATES, leader=F(48,5), dual_count=12839, extended=False):
    with gzip.open(source,"rt") as file:
        database=json.load(file)
    catalogue=json.loads((anchor.ROOT/"r24_flat_certificates.json").read_text())
    original=set(catalogue)
    if extended:
        wider=json.loads((anchor.ROOT/"r25_signed_entry_certificates.json").read_text())
        catalogue.update({key:v for key,v in wider.items() if key not in original})
    group=anchor.linear_group()
    units=np.eye(15,dtype=np.int64)
    profiles={(j,t):[] for j in range(3) for t in TILTS}
    seen=set()
    for label,kind in catalogue.items():
        basis=tuple(map(int,label.split(",")))
        if kind in ("no-cover","signed") or (label in original and not anchor.physical(basis)):
            continue
        words=np.bitwise_xor.outer([anchor.lift(x) for x in anchor.span(basis)],
                                   anchor.SIMPLEX)
        cuts=1-2*((words[:,:,None] >> np.arange(15))&1)
        for a,pairs,high in anchor.flags(basis,group):
            k=len(high)
            j=k-2
            anchor_row=units[a-1]
            edges=np.array([units[u-1]+units[v-1] for u,v in pairs])
            # Each row is Cq + Ey <= (c+m M+a A)/2. Here A is the
            # fixed line's deficit from 2M+d and y are signed pair scores.
            cq=list(units-anchor_row)+[-anchor_row,anchor_row]
            ey=[np.zeros(7,dtype=np.int64) for _ in cq]
            rhs=[[0,0,0]]*15+[[0,-2,0],[0,2,0]]
            for i,z in enumerate(edges):
                sign=-1 if i in high else 1
                cq.append(sign*z)
                ey.append(np.zeros(7,dtype=np.int64))
                rhs.append([4*sign,-2*sign,0])
            for i,z in enumerate(edges):
                r=np.zeros(7,dtype=np.int64)
                r[i]=2
                cq.append(-z)
                ey.append(r)
                rhs.append([0,0,0])
            lines=[]
            for u,v in combinations(high,2):
                third=pairs[u][0]^pairs[v][0]
                l=next(i for i,e in enumerate(pairs) if third in e)
                line=[u,v,l]
                r=np.zeros(7,dtype=np.int64)
                r[line]=1
                cq.append(np.zeros(15,dtype=np.int64))
                ey.append(r)
                rhs.append([2,3,-2])
                lines.append(line)
            for line in lines:
                r=np.zeros(7,dtype=np.int64)
                r[line]=-1
                point_rows=np.asarray(cq+[np.zeros(15,dtype=np.int64)])
                pair_rows=np.asarray(ey+[r])
                param=np.asarray(rhs+[[-2,-3,2]])
                for t in TILTS:
                    key="/".join((label,str(a),",".join(map(str,high)),
                                  ",".join(map(str,line)),("1" if t==1 else "0.5")))
                    seen.add(key)
                    obj=np.full(7,MULTIPLIER_SCALE,dtype=np.int64)
                    obj[list(high)]=int(t*MULTIPLIER_SCALE)
                    obj[line]=0
                    profiles[j,t].append(deficit_planes(cuts,pair_rows,point_rows,
                                                         param,obj,database[key],j,t))
    assert seen==set(database) and len(seen)==(14648 if extended else 6760)
    assert sum(map(len,database.values()))==dual_count
    for (j,t),flags in profiles.items():
        # Every omitted syndrome has sum q <=48/5. On either signed
        # exception the sum of the fourteen signed scores is <=14(9/16).
        assert 14*F(9,16)+1 < leader
        flags.append([(0,0,0),(t*(5-leader/2-j),t*F(3*j,2),-t)])
    data={}
    for key,flags in profiles.items():
        size=max(map(len,flags))
        padded=np.zeros((len(flags),size,3),dtype=np.int64)
        # Unused slots repeat the always valid zero bound.
        for i,planes in enumerate(flags):
            scaled=[[int(v*COEFFICIENT_SCALE//1) for v in plane] for plane in planes]
            padded[i,:len(planes)]=scaled
        assert 3*GRID*int(np.abs(padded).max())<2**62
        data[key]=padded
    return data


def rectangle_deficits(profiles,m,n,a,b):
    values={}
    for key,c in profiles.items():
        z=GRID*c[...,0]+np.minimum(m*c[...,1],n*c[...,1])
        z+=np.minimum(a*c[...,2],b*c[...,2])
        values[key]=F(int(z.max(axis=1).min()),GRID*COEFFICIENT_SCALE)
    return values


def affine_sum(p,q,factor=1):
    return (p[0]+factor*q[0],p[1]+factor*q[1])


def fits(lines,lo,hi,target):
    # Is min_i(c_i+s_i w) <= target throughout the closed interval?
    left,right=lo,hi
    for c,s in lines:
        if s>0:
            left=max(left,(target-c)/s)
        elif s<0:
            right=min(right,(target-c)/s)
        elif c<=target:
            return True
    return left>right or (left==right and min(c+s*left for c,s in lines)<=target)


def prove_box(profiles,m,n,a,b,goal):
    ml,mr,al=F(m,GRID),F(n,GRID),F(a,GRID)
    dm=1-ml/2
    t0=ml-dm
    t1=3*mr/2-1
    if al>=2*t1:
        return True
    d5=max(F(0),(7*ml-5)/2)
    local=rectangle_deficits(profiles,m,n,a,b)
    intervals=(F(0),F(1,4),F(9,32),F(5,16))
    for region,(lo,hi) in enumerate(zip(intervals,intervals[1:])):
        # The elementary score d+w(M-d) is decreasing in M since w<=5/16.
        baseline=(dm,t0)
        hbounds=[(F(0),F(0))]
        if region:
            hbounds.append((-d5/4,d5))
        if region>=2:
            hbounds.append(((d5-5*t1)/16,t1))
        costs=[(F(0),al/2)]
        costs.extend(hbounds)
        for t in TILTS:
            z0,z1,z2=(local[j,t] for j in range(3))
            # The lower convex envelope at E j=4w, divided by four.
            if z0+z2<2*z1:
                q=(z0/4,(z2-z0)/2)
            elif region==0:
                q=(z0/4,z1-z0)
            else:
                q=((2*z1-z2)/4,z2-z1)
            for h in hbounds:
                costs.append(affine_sum(q,h,1-t))
            # (th+l)+(1-t)(2h+l)=(2-t)(h+l).
            costs.append((q[0]/(2-t),(q[1]+(1-t)*al)/(2-t)))
        upper=[affine_sum(baseline,c,-1) for c in costs]
        if not fits(upper,lo,hi,goal):
            return False
    return True


def verify(profiles,goal=TARGET):
    # At S>goal the maximal-plane entry bound forces M>(12/5)(goal-1/3).
    start=F(12,5)*(goal-F(1,3))
    assert start*GRID==int(start*GRID)
    assert goal>=1-start/2
    count=0
    def visit(m,n,a,b):
        nonlocal count
        if prove_box(profiles,m,n,a,b,goal):
            count+=1
            return
        if n-m>=b-a:
            v=(m+n)//2
            assert m<v<n,(m,n,a,b)
            visit(m,v,a,b)
            visit(v,n,a,b)
        else:
            v=(a+b)//2
            assert a<v<b,(m,n,a,b)
            visit(m,n,a,v)
            visit(m,n,v,b)
    visit(int(start*GRID),GRID,0,GRID)
    return count


if __name__=="__main__":
    profiles=local_profiles()
    print("Verified 3,380 flags and 12,839 rational duals.",flush=True)
    count=verify(profiles)
    print(f"Verified the sparse signed bound S<={TARGET} on {count} parameter rectangles.")
