from pathlib import Path as _Path
from os import environ as _environ
_R3SRC = _Path(__file__).resolve().parent
_R3WORK = _Path(_environ.get("LEVINE_R3_WORK", ".rank3-work")).resolve()
_R3WORK.mkdir(parents=True, exist_ok=True)

import runpy
globals().update({k:v for k,v in runpy.run_path(str(_R3SRC / 'levine-r3-search.py')).items() if k[0]!='_'})
from scipy.optimize import linprog
from scipy.sparse import hstack, eye, kron, csr_matrix
from fractions import Fraction
from math import gcd,lcm
def unhex(s):return int(s,16)
selected=int(re.search(r'def selected3.*?0x(\w+)',(P/'WeightedStarData.lean').read_text())[1],16)
plane=summ(list()) # union the chart masks
for s in re.findall(r'0x(\w+)', re.search(r'private def normal3[^\n]*',(P/'PhysicalPlaneArchive.lean').read_text())[0]):
    plane |= int(s,16)
surv=[k for k in range(1522) if old[k]==0 and not ((selected|plane)>>k)&1]
heavy=np.array([k for k in surv if mass[k]>=26])
print('surv',len(surv),'eligible',len(heavy),flush=True)
def allbounds(w,k):
  edge=np.array(w)@M[1:]
  return (bits(C[k,:,None]&simplex,15)@edge).max(axis=1)
def asweight(raw):
  d=[Fraction(float(v)).limit_denominator(512) for v in raw]
  f=lcm(*[v.denominator for v in d])
  w=tuple(int(v*f) for v in d)
  if max(w)<65536:return w
  return tuple(int(v) for v in np.round(raw*8192))
class Solver:
  def __init__(self,k):
    self.k=k
    self.A=tuple(bits(C[k,:,None]&simplex,15)@M[1:].T)
  def solve(self,ni):
    use=np.where(include[:,ni]==1)[0]
    A=np.array([self.A[x] for x in use]).reshape(-1,15)
    n=len(use)
    H=hstack([A,kron(eye(n),-np.ones((16,1)))],format='csr')
    eq=np.r_[np.ones(15),np.zeros(n)][None,:]
    res=linprog(np.r_[np.zeros(15),np.ones(n)],A_ub=H,b_ub=np.zeros(16*n),A_eq=eq,b_eq=[1],method='highs')
    if res.fun>n*(16/5)+1.e-6:return None
    w=asweight(res.x[:15])
    ok=getpaid(allbounds(w,self.k),sum(w))
    if ok[ni]:return w
    return None
def run():
   d=compute.__globals__;d['heavy']=heavy
   Ws,fixed=compute()
   first=fixed.copy()
   certs={}
   for num,ix in enumerate(sorted(range(len(heavy)),key=lambda ix:sum(fixed[ix]==-1))):
     k=int(heavy[ix])
     gaps=np.where(fixed[ix]==-1)[0]
     if len(gaps):
       s=Solver(k)
       for n in gaps:
         if fixed[ix,n]!=-1:continue
         w=s.solve(n)
         if w is None:break
         if w not in Ws: Ws.append(w)
         j=Ws.index(w)
         ok=getpaid(allbounds(w,k),sum(w))
         fixed[ix,(fixed[ix]==-1)&ok]=j
     if np.all(fixed[ix]>=0):certs[k]=[Ws[j] for j in fixed[ix]]
     if num%20==0 or num==len(heavy)-1:
       print(num,len(certs),k,'gaps',len(gaps),flush=True)
       pathlib.Path(str(_R3WORK / 'levine-r3-certificates.json')).write_text(json.dumps(certs))
if __name__=='__main__':run()
