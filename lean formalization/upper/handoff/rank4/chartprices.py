from termanalyze import *
from scipy.optimize import linprog
from scipy.sparse import csr_matrix,hstack,kron,eye
from fractions import Fraction
from math import lcm,gcd
from functools import reduce
import sys
j=int(sys.argv[1]);leafPath=d/f'layout{j}.tsv'
archive=[tuple(map(int,x.split())) for x in (d/'quotients.data').read_text().splitlines()]
_,_,*bb=archive[j]
def sections(c):
 return sum((c>>u&1)<<(x-1) for u,x in enumerate(v for v in range(1,16) if v&(v-1)))
def spans(bb):
 s=[0]
 for b in bb:s+= [v^b for v in s]
 return s
E=[sections(w)^int(v) for w in spans(bb) for v in qs]
Addr={x:i for i,x in enumerate(E)}
a=bits(np.array(E)[:,None]&qs,15)@M.T
inputrows=[tuple(map(int,s.split())) for s in leafPath.read_text().splitlines()]
toMasks={k:None for _,k,*s in inputrows}
byMask=defaultdict(list)
for _,k,*s in inputrows:
 if toMasks[k] is None:toMasks[k]=sum(1<<Addr[t] for t in set(spans(s)))
 byMask[k].append(tuple(s))
assert len(set(toMasks.values()))==len(toMasks)
maskOrder=sorted(toMasks,key=lambda k:-len(byMask[k]));maskUse=np.array([[(toMasks[k]>>i)&1 for i in range(256)] for k in maskOrder],np.int32)
def bestCover():
 hit={}
 def check(w):
  w=tuple(map(int,w));total=5*(a@w).max(1)-16*sum(w)
  covered=np.where(maskUse@total<=0)[0]
  if len(covered):hit[w]=set(covered.tolist())
  return w
 pool=[tuple(map(int,r)) for r in np.eye(15,dtype=int)]
 pool+=[tuple(x+y for x,y in zip(a,b)) for i,a in enumerate(pool[:15]) for b in pool[i+1:15]]
 pool+=list(map(tuple,(M[:,i]*M[:,k] for i in range(15) for k in range(i+1,15))))
 pool+=list(map(tuple,weights))
 for w in pool:check(w)
 paid=set().union(*hit.values())
 print('rows',len(inputrows),'masks',len(toMasks),'initial unpaid masks, layouts',len(toMasks)-len(paid),sum(len(byMask[k]) for i,k in enumerate(maskOrder) if i not in paid),flush=True)
 leftovers=[]
 for i in range(len(maskOrder)):
  if i in paid:continue
  bs=a[maskUse[i].astype(bool)];n=len(bs)
  g=kron(eye(n),-np.ones((16,1)),format='csr')
  res=linprog(np.r_[np.zeros(15),np.ones(n)], A_ub=hstack([bs.reshape(-1,15),g],format='csr'),b_ub=np.zeros(16*n),A_eq=np.r_[np.ones(15),np.zeros(n)][None,:],b_eq=[1],method='highs')
  if res.fun>3.2*n+1.e-7:continue
  p=[Fraction(float(x)).limit_denominator(2048) for x in res.x[:15]];den=lcm(*[x.denominator for x in p]);w=[int(x*den) for x in p];gcdw=reduce(gcd,w);w=[x//gcdw for x in w]
  if max(w)>65535:w=np.rint(res.x[:15]*32000).astype(int).tolist()
  key=check(w)
  if key in hit:paid.update(hit[key])
 keep=[];unpaid=set(range(len(maskOrder)))
 while hit:
  wk=max(hit,key=lambda w:len(hit[w]&unpaid));here=hit.pop(wk)&unpaid
  if not here:break
  keep.append((wk,[hex(toMasks[maskOrder[i]]) for i in sorted(here)]));unpaid-=here
 leftovers={int(k):byMask[k] for k in maskOrder if maskOrder.index(k) in unpaid}
 print('final intervals',len(keep),'unpaid masks, layouts',len(leftovers),sum(map(len,leftovers.values())),flush=True)
 return dict(prices=keep,leaves=leftovers)
(d/f'prices{j}.json').write_text(json.dumps(bestCover(),separators=(',',':')))
