from pathlib import Path as _Path
from os import environ as _environ
_R3SRC = _Path(__file__).resolve().parent
_R3WORK = _Path(_environ.get("LEVINE_R3_WORK", ".rank3-work")).resolve()
_R3WORK.mkdir(parents=True, exist_ok=True)

import re, pathlib, numpy as np, itertools, functools, json, sys, time, os
from operator import xor
P=pathlib.Path("lean formalization/upper/Levine")
R=(P/"Quotient/Archive/Ranks.lean").read_text()
D=[int(s,16) for s in re.findall(r'\.leaf 0x(\w+)',R.split("namespace Levine.SpaceCensus.Archive.Rank3\n")[1].split("end Levine.SpaceCensus.Archive.Rank3")[0])]
def summ(a):return functools.reduce(xor,a,0)
simplex=np.array([summ([w for i,w in enumerate([21845,26214,30840,32640]) if v>>i&1]) for v in range(16)])
S=np.array([((q&1)<<2)|((q&14)<<3)|((q&2032)<<4) for q in range(2048)])
bits = lambda n,b : (n[...,None] >> np.arange(b))%2
M=bits(simplex,15)
basis=[[D[k//32]>>(33*(k%32)+11*i)&2047 for i in range(3)] for k in range(1522)]
Qs=np.array([[summ([z for i,z in enumerate(b) if t>>i&1]) for t in range(8)] for b in basis])
C=(S[Qs[...,None]]^simplex).reshape(1522,128)
pop=np.array([int(i).bit_count() for i in range(32768)])
mass=np.sum(pop[C].reshape(1522,8,16).min(axis=2),axis=1)
old=np.array(list(map(int,re.findall(r'\d+',(P/"RankThreeSingleMarks.lean").read_text().split("#[")[1].split("]")[0]))))
heavy=np.where((mass>=26)&(old==0))[0]
normals=[n for n in range(128) if n==0 or n%16]
include=(pop[np.arange(128)[:,None]&np.array(normals)[None,:]]%2==0).astype(np.int32)
def getpaid(upper,m):
    return ((16*m-5*upper) @ include)>=0
def compute():
  wtable=[summ([])] # imported arbitrary weight ints from Part00
  wtable=[int(z,16) for z in re.findall(r'\d+,\d+,⟨0x([0-9a-f]+),',(P/"RankThreeMass26Prices/Part00.lean").read_text())]
  Ws=[(1,)*15]+[tuple((int(bool(simplex[i+1] & (1<<a)))) for i in range(15)) for a in range(15)]
  for w in wtable:
    Ws.append(tuple((w>>(16*i))&65535 for i in range(15)))
  Ws=list(dict.fromkeys(Ws))
  fixed=np.full((len(heavy),len(normals)),-1)
  for j,w in enumerate(Ws):
    e=np.array(w) @ M[1:]
    cost=bits(np.arange(32768),15) @ e
    upper=cost[C[heavy,:,None]&simplex].max(axis=-1)
    ok=getpaid(upper,sum(w))
    fixed[(fixed==-1)&ok]=j
  print('heavy',len(heavy),'paid',sum((fixed!=-1).all(axis=1)),'residual spectra',np.unique(np.sum(fixed==-1,axis=1),return_counts=True),flush=True)
  return Ws,fixed
if __name__=='__main__': compute()
