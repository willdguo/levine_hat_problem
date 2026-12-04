from pathlib import Path
import runpy,sys,time,itertools,functools,collections
P=runpy.run_path('/private/tmp/levine-mask-cost-probe.py');globals().update((k,v) for k,v in P.items() if not k.startswith('_'))
@functools.lru_cache(None)
def hyper(m,k):
 s=1<<k;h=((1<<128)-1)//((1<<s)+1)
 return ((m&h)<<s)|((m>>s)&h)
@functools.lru_cache(None)
def extend(m,t):
 if (m>>t)&1:return m
 n=m
 while t:k=(t&(-t)).bit_length()-1;t-=1<<k;n=hyper(n,k)
 return m|n
def chart(k):
 B=charts(3)[k];W=span(B);E=[section(w)^d for w in W for d in D];fam=[[j for j,t in enumerate(E) if (t&-t)==1<<e] for e in range(15)];n=p=leaf=0;zs={};full=1<<E.index(32767) if 32767 in E else 0; maxDepth=0;parts=collections.Counter()
 val=[cost(t) for t in E];peaks=[slots([x[0]>>j&1 for x in val]) for j in range(4)];win=[slots([x[1]>>j&1 for x in val]) for j in range(15)]
 def classify(m):
  if any(((m>>(16*q))&65535)==0 for q in range(8)):return -1
  if full&m:return -2
  unit=sum(((w&m).bit_count()<<j) for j,w in enumerate(peaks));count=m.bit_count()
  if 5*unit<=30*count:return 0
  for j,w in enumerate(win):
   if 5*(unit+(m&w).bit_count())<=32*count:return 1+j
  return 16
 def visit(once,closed,last,lower,m,depth):
  nonlocal n,leaf,maxDepth
  n+=1;maxDepth=max(maxDepth,depth)
  if closed==32767:
   if m not in zs:zs[m]=classify(m)
   leaf+=1;parts[zs[m]]+=1;return
  v=((~closed)&(closed+1)).bit_length()-1
  for j in fam[v]:
   t=E[j]
   if t&closed==0 and (v!=last or t>=lower):visit(once^t,closed|(once&t),v,t,extend(m,j),depth+1)
 visit(0,0,15,0,1,0);counts=collections.Counter(zs.values());print(k,n,leaf,len(zs),maxDepth,counts,flush=True);return B,E,fam,zs
if __name__=='__main__':
 for k in map(int,sys.argv[1:]):chart(k)
