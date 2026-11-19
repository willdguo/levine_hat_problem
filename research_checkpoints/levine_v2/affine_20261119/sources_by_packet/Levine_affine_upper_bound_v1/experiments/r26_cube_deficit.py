"""Cube consistency after weighting an exterior base point by its signed deficit."""
from fractions import Fraction as F
from functools import lru_cache
from math import comb
from pathlib import Path
import json
import numpy as np

from r26_cube_tail import choose,is_tail
from r26_conditional_verify import lower_integer,upper_integer


@lru_cache(None)
def patterns(side):
    masks=[sum(1<<v for v in range(8) if (h&v).bit_count()%2==0) for h in range(1,8)]
    pasch={sum(1<<(h-1) for h in range(1,8) if (h&i).bit_count()%2) for i in range(1,8)}
    states=set()
    for t in range(128):
        if t.bit_count()>3 and t not in pasch:continue
        normals=[h for h in range(1,8) if t>>(h-1)&1]
        kind=(len(normals),len(normals)==3 and normals[0]^normals[1]==normals[2])
        for w in range(side,256,2):
            hits=[(w&z).bit_count() for z in masks]
            by=tuple(hits.count(k) for k in range(5))
            marked=tuple(sum((t>>j)&1 for j,x in enumerate(hits) if x==k) for k in range(5))
            states.add((kind,w.bit_count(),by,marked))
    assert len(states)==142
    return tuple(sorted(states))


def intervals(m,n,p,q,target,low=None,high_slack=None):
    d0=max(F(0),min(4*(1-x/2+p*(3*x/2-1)-(F(1,2)+x/4)) for x in (m,n)))
    d1=max(4*(2-x+q*(3*x/2-1)-2*target) for x in (m,n))
    left,right=low if low is not None else (F(0),max(F(0),d1-d0))
    amin,amax=d0,d1-left
    if high_slack is not None:
        amin=max(amin,4*(p-F(1,2))*(3*m/2-1)+high_slack[0])
        amax=min(amax,4*(q-F(1,2))*(3*n/2-1)+high_slack[1])
    return ((left,right),(amin,amax))


@lru_cache(32)
def rows(side,p,q,lo,hi):
    # The abstract cube mixture has mass W, the mean sum of four deficits.
    # Coefficients are arranged as (cube law, all/marked mass, all/marked W_k).
    states=patterns(side);result=[];mid=(p+q)/2;rad=(q-p)/2
    def add(f,x=None,y=None,z=None,u=None):
        def vec(v):return tuple((v or {}).get(k,0) for k in range(5))
        result.append((tuple(f(s) for s in states),vec(x),vec(y),vec(z),vec(u)))
    def ci(f,b=0):
        add(lambda s:f(s)-b)
    def eq(f):
        ci(f);ci(lambda s:-f(s))
    for sign in [-1,1]:
        add(lambda s:sign,z={k:-sign for k in range(5)})
    # The seven other points have independent high pairs conditional on b.
    for j in (1,2):
        def center(s):
            return sum(choose(s[1]-side,i)*comb(7-i,j-i)*(-mid)**(j-i)
                       for i in range(j+1))
        err=comb(7,j)*rad**j
        ci(center,err);ci(lambda s:-center(s),err if j%2 else 0)
    def three(s):
        r=s[1]-side
        corr=sum(choose(r,i)*comb(7-i,3-i)*(-mid)**(3-i) for i in range(3))
        return choose(r,3)-s[2][3+side]+F(4,5)*corr
    ci(three,28*rad**3);ci(lambda s:-three(s),28*rad**3)
    def four(s):
        far=s[1]-4
        return choose(s[1]-side,4)-(s[2][far] if 0<=far<=4 else 0)
    ci(lambda s:four(s)-4*q*s[2][3+side]);ci(lambda s:4*p*s[2][3+side]-four(s))
    for j in range(17):
        t=F(j,32)
        ci(lambda s:6*t*s[0][0]-choose(s[0][0],2),21*t*t)
    for k in range(5):
        for marked in [False,True]:
            def hits(s,kk):
                if not 0<=kk<=4:return 0
                return s[3][kk] if marked else s[2][kk]-s[3][kk]
            # The through-base histogram accounts exactly for weighted W_k.
            for sign in (1,-1):
                add(lambda s:sign*hits(s,k),z={} if marked else {k:-7*sign},
                    u={k:-7*sign} if marked else {k:7*sign})
            # Given the line, the opposite base is independent of b.
            add(lambda s:hits(s,s[1]-k),x={} if marked else {k:-7*hi},
                y={k:-7*hi} if marked else {k:7*hi})
            add(lambda s:-hits(s,s[1]-k),x={} if marked else {k:7*lo},
                y={k:7*lo} if marked else {k:-7*lo})
            ci(lambda s:hits(s,k)*(s[1]-k-4*q))
            ci(lambda s:hits(s,k)*(4*p-s[1]+k))
    return result


def augment(system,iv,m,n,p,q,target,side,low=None,high_slack=None):
    g,b,bl,tags=system[:4];oldwidth=bl[0].shape[1]
    aux=system[5] if len(system)>5 else 0
    prior,limits=system[4] if len(system)>4 else ([None]*len(bl),[])
    lo,hi=intervals(m,n,p,q,target,low,high_slack)[side];st=10+5*side
    if lo>hi or hi<=0:return system
    # Samples of mass W are rescaled by 20, as a single signed deficit is
    # at most five and its four-point sum is at most twenty.
    cuts=rows(side,p,q,lo,hi);dim=len(patterns(side));padded=[];cross=[]
    core=np.array([[lower_integer(20*x) for x in vs]for vs,*_ in cuts],dtype=np.int64)
    for interval,block,previous in zip(iv,bl,prior):
        tail=is_tail(interval,m,n)
        a=np.zeros((len(cuts),oldwidth+dim),dtype=np.int64);a[:,oldwidth:]=core
        a[:,:5]=np.array([[lower_integer(x+(y if tail else 0)) for x,y in zip(us,ms)]
                           for _,us,ms,_,_ in cuts])
        a[:,st:st+5]=np.array([[lower_integer(x+(y if tail else 0)) for x,y in zip(us,ms)]
                                for _,_,_,us,ms in cuts])
        cross.append(a if previous is None else np.vstack((np.pad(previous,((0,0),(0,dim))),a)))
        padded.append(np.pad(block,((0,0),(0,dim))))
    return g,b,padded,tags,(cross,np.r_[np.asarray(limits,dtype=np.int64),
                                        np.zeros(len(cuts),dtype=np.int64)]),aux+dim


@lru_cache(None)
def witnesses():
    return json.loads(Path(__file__).with_name('r26_cube_deficit_witnesses.json').read_text())


@lru_cache(256)
def _projection(side,p,q,lo,hi,duals):
    cuts=rows(side,p,q,lo,hi);ns=len(patterns(side));outs=[]
    for dual in duals:
        if not dual:continue
        assert all(0<=i<len(cuts) and v>=0 for i,v in dual)
        # The cube variables have total W, so the minimum achievable
        # residual coefficient is charged to each W count.
        cost=min(sum(v*cuts[i][0][k] for i,v in dual) for k in range(ns))
        row=[[sum(v*cuts[i][j][k] for i,v in dual)+(cost if j==3 else 0)
              for k in range(5)] for j in range(1,5)]
        scale=max(1,*(abs(x) for r in row for x in r))
        outs.append([[F(x,scale) for x in r] for r in row])
    out=[]
    for marked in (False,True):
        data=np.zeros((len(outs),10),dtype=np.int64)
        for j,(us,ms,uw,mw) in enumerate(outs):
            data[j,:5]=[lower_integer(x+(y if marked else 0)) for x,y in zip(us,ms)]
            data[j,5:]=[lower_integer(x+(y if marked else 0)) for x,y in zip(uw,mw)]
        out.append(data)
    return tuple(out)


def project(system,iv,m,n,p,q,target,side,duals=None,low=None,high_slack=None):
    g,b,blocks,tags=system[:4];st=10+5*side
    lo,hi=intervals(m,n,p,q,target,low,high_slack)[side]
    if lo>hi or hi<=0:return system
    chosen=witnesses()[side] if duals is None else duals
    outs=_projection(side,p,q,lo,hi,tuple(tuple(map(tuple,w)) for w in chosen))
    if not len(outs[0]):return system
    prior,limits=system[4] if len(system)>4 else ([None]*len(blocks),[])
    cross=[]
    for interval,block,pv in zip(iv,blocks,prior):
        data=outs[is_tail(interval,m,n)]
        a=np.zeros((len(data),block.shape[1]),dtype=np.int64)
        a[:,:5]=data[:,:5];a[:,st:st+5]=data[:,5:]
        cross.append(a if pv is None else np.vstack((pv,a)))
    out=(g,b,blocks,tags,(cross,np.r_[np.asarray(limits,dtype=np.int64),np.zeros(len(outs[0]),dtype=np.int64)]))
    return (*out,system[5]) if len(system)>5 else out
