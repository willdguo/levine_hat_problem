import numpy as np,itertools,sys,time
from fractions import Fraction as F
def check(a,changed,lim,limit=100000):
 n=9+changed;size=2**(n+1); X=np.array(list(itertools.product((-1,1),repeat=n+1)),dtype=np.int16)
 ed={};C=6
 for i,t in enumerate((1,4,5,8,9,12,13),2):ed[t]=(1,i);ed[t^6]=(0,i)
 def losses(H):
  f=np.stack([(H[:,i]-H[:,j])//2 for i,j in ed.values()],1)@np.array([[(-1)**((v&r).bit_count()&1) for r in range(16)] for v in ed],dtype=np.int16)
  return f.max(1)[:,None]-f
 l=losses(X);X2=X[:,:9].copy()
 if changed:X2[:,8 if a==1 else 0]=X[:,9]
 lp=losses(X2)
 cost=np.concatenate((l+lp,l+lp[:,np.arange(16)^a]),1)
 hats=np.column_stack((X,-X[:,-1]))
 pairs=list(itertools.permutations(range(n+2),2))
 A=np.stack([(hats[:,i]-hats[:,j])//2 for i,j in pairs],1)
 vs=[v for v in range(1,16) if not (v&a).bit_count()%2]
 sig=np.array([[(-1)**((r&v).bit_count()%2 + (r>=16)) for r in range(32)] for v in [0,*vs]],dtype=np.int16)
 levels=[]
 for row in sig:
  hit=(-cost[:,row==1]).max(1);miss=(-cost[:,row==-1]).max(1)
  caps=np.maximum(hit[:,None]+A,miss[:,None]-A).sum(0)
  order=sorted(range(len(pairs)),key=lambda j:-int(caps[j]))
  levels.append((row,caps,order))
 zero=levels.pop(0)
 levels.sort(key=lambda z:-int(z[1][z[2][0]]-z[1][z[2][1]]))
 remaining=[zero[1].max()+sum(y[1].max() for y in levels[i:]) for i in range(8)]
 nodes=leaves=0; upper=F(-100);worst=None
 def visit(i,table,stack,cap):
  nonlocal nodes,leaves,upper,worst
  nodes+=1
  if nodes>limit:raise RuntimeError(f'node cap {nodes}')
  if i==7:
   leaves+=1
   full=table-cost;plus=full[:,:16].max(1);minus=full[:,16:].max(1)
   out=np.maximum(plus[:,None]+A,minus[:,None]-A).sum(0); best=int(max(out))
   if F(best,size)>upper:upper=F(best,size);worst=stack[:]
   return best
  row,caps,order=levels[i];maximum=-100*size
  for j in order:
   bound=cap+int(caps[j])+remaining[i+1]
   if bound<=lim*size:maximum=max(maximum,bound);break
   sub=table+A[:,j,None]*row[None,:]-cost
   subtotal=int(sub.max(1).sum()); bound=subtotal+remaining[i+1]
   if bound<=lim*size:maximum=max(maximum,bound)
   else:maximum=max(maximum,visit(i+1,sub,[*stack,pairs[j]],subtotal))
  return maximum
 start=time.monotonic();actual=visit(0,np.zeros_like(cost),[],0)
 # initial -cost charges 1 extra, then 7 increments = total 8.
 print((a,changed),'threshold',lim,'bound',F(actual,size),'leaf maximum',upper,'worst',worst,'nodes',nodes,'leaves',leaves,'seconds',time.monotonic()-start,flush=True)
if __name__=='__main__':check(int(sys.argv[1]),int(sys.argv[2]),F(sys.argv[3]))
