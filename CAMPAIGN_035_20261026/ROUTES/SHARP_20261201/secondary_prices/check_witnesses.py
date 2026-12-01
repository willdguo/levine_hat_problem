"""Check three simple sharp-cutoff primal examples and their actual maximizing seven-word sums."""
from fractions import Fraction as F
from itertools import product
from pathlib import Path
import json
from verify import V,HIGH

def check(w):
    e,n=V.physical(w['record']);p=w['denominator'];K=w['decoder'];a=w['anchor']
    head=sorted({i for j,pair in enumerate(e,1) if j in HIGH for i in pair})
    labels=sorted({b for row in K for b,v in row})
    assert len(K)==1<<n and len(labels)==7
    m=[[0]*16 for _ in range(n+1)]
    err=bad=0
    for x,row in zip(product((-1,1),repeat=n),K):
        assert sum(v for _,v in row)==p and all(0<=j<16 and v>0 for j,v in row)
        h,k,l=(x[i] for i in head)
        target=0 if h>l else 7 if k>h else 8 if l>k else None
        for b,v in row:
            for i,xi in enumerate(x):m[i][b]+=v*xi
            if target is not None and b!=target:
                if b==(target^a):err+=v
                else:bad+=v
    den=(1<<n)*p
    E=[]
    for j,(i,k) in enumerate(e):
        col=[sum(z*V.CHARS[b][j] for b,z in enumerate(rr)) for rr in m]
        assert col[i]==max(col) and col[k]==min(col)
        E.append(F(col[i]-col[k],2*den))
    ext=[sum(E[j] for j in H) for H in V.EXTERIORS]
    assert min(ext)==ext[a-1]==F(16,5)
    assert F(err,den)==F(w['lifted']) and F(bad,den)==F(w['eta'])
    original=sum(E)-min(ext)
    heights=[]
    for mask in range(64):
        z=[1]+[1-2*((mask>>i)&1) for i in range(6)]
        col=[sum(rr[r]*t for r,t in zip(labels,z)) for rr in m]
        heights.append(max(col)-min(col))
    maximum=max(heights[x]+heights[y]+heights[z]+heights[x^y]+heights[x^z]+heights[y^z]+heights[x^y^z] for x in range(64) for y in range(64) for z in range(64))
    return original,F(maximum,2*den)
if __name__=="__main__":
    rows=json.loads((Path(__file__).resolve().parent/'sharp-witnesses.json').read_text())
    assert [(w['eta'],w['lifted']) for w in rows]==[('0','1/80'),('1/160','3/160'),('0','7/640')]
    answers=list(map(check,rows))
    assert answers==[(F(31,10),F(25,8)),(F(123,40),F(25,8)),(F(31,10),F(997,320))]
    print(answers)
