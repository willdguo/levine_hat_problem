from pathlib import Path as _Path
from os import environ as _environ
_R3SRC = _Path(__file__).resolve().parent
_R3WORK = _Path(_environ.get("LEVINE_R3_WORK", ".rank3-work")).resolve()
_R3WORK.mkdir(parents=True, exist_ok=True)

import runpy
globals().update({k:v for k,v in runpy.run_path(str(_R3SRC / 'levine-r3-exterior.py')).items() if k[0]!='_'})
from scipy.sparse import vstack
from collections import Counter
from functools import lru_cache
PP=P/'RankThreeTerminal.lean'
S={int(i):tuple(map(int,s.split(','))) for i,s in re.findall(r'def stars(\d+).*? := \[([^\]]+)\]',PP.read_text())}
terminal={(S[int(i)],int(z)) for z,i in re.findall(r'⟨⟨(\d+), stars(\d+)⟩,',PP.read_text())}
ori=np.array([sum(((z>>i)&1)<<j for i,j in enumerate([11,9,8,7,5,4,3,2,1,0])) for z in range(1024)])
d=pathlib.Path(str(_R3WORK / 'levine-r3-orbits'))
bad={}
for row in pathlib.Path(str(_R3WORK / 'levine-r3-canonical-bad.txt')).read_text().splitlines():
    k,j,n,*zz=map(int,row.split());bad[k,j]=zz
@lru_cache(None)
def targets(k):return json.loads((d/f'chart-{k}.json').read_text())['targets']
def cn(s):
    m=len(s);inds=[[t for t,w in enumerate(s) if w&(1<<j)] for j in range(15)]
    tail=bits(np.arange(1<<(m-1)),m) # complementary local words have the same spread at every price
    end=tail[:,[p[1] for p in inds]]
    return ((end^tail[:,[p[0] for p in inds]])@(1<<np.arange(15)),end@(1<<np.arange(15)))
def solve(c,n,z,initial):
    N=len(c);score=(bits(c[:,None]&(n[:,None]^ori[z]^simplex),15)@M[1:].T)
    def check(w):
       t=score@w
       return 5*(t.max(axis=1)-t.min(axis=1)).sum()<=16*N*sum(w)
    for w in initial:
       if check(w):return w
    H=kron(eye(N),np.ones((16,1)),format='csr')
    s=score.reshape(-1,15)
    Aeq=np.r_[np.ones(15),np.zeros(2*N)][None,:]
    upper=hstack([s,-H,csr_matrix(H.shape)])
    lower=hstack([-s,csr_matrix(H.shape),H])
    mat=vstack([upper,lower],format='csr')
    res=linprog(np.r_[np.zeros(15),np.ones(N),-np.ones(N)],A_ub=mat,b_ub=np.zeros(32*N),A_eq=Aeq,b_eq=[1],method='highs')
    if res.fun>N*3.2+1.e-6:return None
    w=asweight(res.x[:15])
    if check(w):return w
    return None
if __name__=='__main__':
  vecs=Counter();results={};fails=[];goodTerm=0;n=0
  wpool={tuple((int(bool(simplex[i+1] & (1<<a)))) for i in range(15)) for a in range(15)}
  for order,((k,j),zs) in enumerate(sorted(bad.items())):
    S=tuple(targets(k)[j]);c,nc=cn(S);key=f'{k},{j}';entries={}
    for z in zs:
      if (S,z) in terminal:goodTerm+=1;entries[z]='T';continue
      init=list(set(list(wpool)+[w for w,_ in vecs.most_common(12)]+[tuple(w) for w in entries.values() if isinstance(w,tuple)]))
      w=solve(c,nc,z,init)
      if not w:fails.append((k,j,z))
      else:vecs[w]+=1;entries[z]=w
    results[key]=entries
    if order%45==0:print(order,k,j,'paid',sum(vecs.values()),'terminal',goodTerm,'failed',len(fails),flush=True)
    if order%50==0:
      pathlib.Path(str(_R3WORK / 'levine-r3-low-signedlp.json')).write_text(json.dumps(results))
  print('final',sum(vecs.values()),goodTerm,len(fails),len(vecs),'fails',fails[:12],flush=True)
  pathlib.Path(str(_R3WORK / 'levine-r3-low-signedlp.json')).write_text(json.dumps(results))
  pathlib.Path(str(_R3WORK / 'levine-r3-low-signedlp-fails.json')).write_text(json.dumps(fails))
