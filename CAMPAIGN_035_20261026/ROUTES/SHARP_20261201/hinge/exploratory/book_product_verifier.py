import sys,itertools,time
import numpy as np
from fractions import Fraction as F
from itertools import permutations
C=F(727,224)
L=F(155,48)
BUD=F(7,2)*(C-L)
EX=(2,4,6,8)
def verify(a,labels,limit=250000):
 n=max((8,*labels))+1; N=2**(n+1)
 X=np.array(list(itertools.product((-1,1),repeat=n+1)),dtype=np.int16)
 vs=[v for v in range(16) if not((a&v).bit_count()&1)]
 reps=[i for i in range(16) if i<(i^a)]
 ed={}
 for i,t in enumerate((1,4,5,8,9,12,13),2):ed[t]=(1,i);ed[t^6]=(0,i)
 def loss(x):
  chars=np.array([[(-1)**((v&r).bit_count()&1) for r in range(16)] for v in ed],dtype=np.int16)
  score=np.stack([(x[:,i]-x[:,j])//2 for i,j in ed.values()],1)@chars
  return score.max(1)[:,None]-score
 loss1=loss(X); X2=X[:,:9].copy()
 if a==1:
  for t,label in zip(EX,labels):X2[:,t]=X[:,label]
 elif a==2:X2[:,0]=X[:,labels[0]]
 loss2=loss(X2);other=np.array(reps)^a
 cplus=np.minimum((loss1+loss2)[:,reps],(loss1+loss2)[:,other])
 cminus=np.minimum((loss1[:,reps]+loss2[:,other]),(loss1[:,other]+loss2[:,reps]))
 cost=np.concatenate((cplus,cminus),1)
 minimum=F(int(cost.min(1).sum()),N)
 if minimum>=BUD: return ('excluded', a, labels, str(minimum))
 hats=np.column_stack((X,-X[:,-1]))
 pairs=list(permutations(range(n+2),2))
 A=np.stack([(hats[:,i]-hats[:,j])//2 for i,j in pairs],1)
 # 4x score scale and price numerator. Caps represented as integers in 6400*N units
 # for price k/4, cap = t_scaled_sum/(4N) + k*87/6400.
 ks=(2,3,4,6,8,12,16,24,32,64,128)
 den=4*BUD.denominator
 def cap(total,k):return total*BUD.denominator+k*BUD.numerator*N
 goal=(L*den*N).__floor__()
 levels=[]
 for v in vs:
  sign=np.array([(-1)**((v&r).bit_count()&1) for r in reps],dtype=np.int16)
  sign=np.r_[sign,-sign]
  p=cost[:,sign==1].min(1);q=cost[:,sign==-1].min(1)
  bounds=None
  for k in ks:
   score=np.maximum(4*A-k*p[:,None],-4*A-k*q[:,None]).sum(0)
   new=cap(score,k)
   bounds=new if bounds is None else np.minimum(bounds,new)
  order=np.argsort(-bounds,kind='stable')
  levels.append((int(v),sign,bounds,order))
 zero=levels.pop(0)
 levels.sort(key=lambda z:-int(z[2][z[3][0]]-z[2][z[3][1]]))
 future=[int(zero[2].max())+sum(int(z[2].max()) for z in levels[i:]) for i in range(8)]
 nodes=leaves=0;worst=0;best_choices=None
 def visit(i,table,bound,stack):
  nonlocal nodes,leaves,worst,best_choices
  nodes+=1
  if nodes>limit:raise RuntimeError((a,labels,nodes))
  if i==7:
   leaves+=1
   for k in ks:
    full=table-k*cost
    plus=full[:,:8].max(1);minus=full[:,8:].max(1)
    score=np.maximum(plus[:,None]+4*A,minus[:,None]-4*A).sum(0)
    new=cap(score,k)
    if k==ks[0]: out=new
    else:out=np.minimum(out,new)
    if out.max()<=goal:break
   val=int(out.max())
   if val>worst:worst=val;best_choices=(stack,pairs[int(out.argmax())])
   return val
  var,sign,caps,order=levels[i]
  high=-10**30
  for j in order:
   bnd=bound+int(caps[j])+future[i+1]
   if bnd<=goal:high=max(high,bnd);break
   sub=table+4*A[:,j,None]*sign[None,:]
   q=10**30
   for k in ks:
    q=min(q,cap(int((sub-k*cost).max(1).sum()),k))
    if q+future[i+1]<=goal:break
   if q+future[i+1]<=goal:high=max(high,q+future[i+1])
   else:high=max(high,visit(i+1,sub,q,[*stack,(var,pairs[j])]))
  return high
 start=time.monotonic();value=visit(0,np.zeros_like(cost),0,[])

 answer=F(value,N*den)
 assert answer<=L,(a,labels,answer,worst,best_choices)
 return ('pass',a,labels,str(answer),nodes,leaves)
def layouts():
 from itertools import combinations
 for n in range(5):
  for slots in combinations(range(4),n):
   for values in permutations(EX,n):
    old=dict(zip(slots,values));fresh=iter(range(9,13))
    yield tuple(old[j] if j in old else next(fresh) for j in range(4))
def shift_agreement(p):
 return max(sum(p[j^t]==EX[j] for j in range(4)) for t in range(4))
if __name__=='__main__':
 import argparse
 ap=argparse.ArgumentParser();ap.add_argument('--standard',action='store_true');ap.add_argument('--extra',action='store_true');ap.add_argument('--one',type=int);args=ap.parse_args()
 if args.standard or not args.extra and args.one is None:
  for a,labels in ((1,EX),(1,(2,4,6,9)),(2,(0,)),(2,(9,)),(3,())):
   print(verify(a,labels),flush=True)
 if args.extra or args.one is not None:
  for i,p in enumerate(layouts()):
   if shift_agreement(p)>=3:continue
   if args.one is None or args.one==i:print(i,verify(1,p),flush=True)
