from pathlib import Path
import runpy, sys,time, functools
P=runpy.run_path('/private/tmp/levine-prefix-parity-probe.py');globals().update((k,v) for k,v in P.items() if not k.startswith('_'))
@functools.lru_cache(None)
def cost(c):
 y=[c&d for d in D]; h=max(map(int.bit_count,y)); f=0
 for m in y:
  if m.bit_count()==h:f |=m
 return [(30-5*h)]+[32-5*(h+((f>>i)&1)) for i in range(15)]
def gauss(rows,t):
 for b in rows:t=min(t,t^b)
 return tuple(sorted((*rows,t),reverse=True)) if t else rows
def search2(B,lim=1000000):
 Q=span(list(map(section,B))); E=[w^d for w in Q for d in D]; fam=[[t for t in E if (t&-t)==1<<e] for e in range(15)];n=p=leaf=0;ok=1;openlayout='';secs=time.monotonic()
 blocked=0
 for b in map(section,B):blocked|=ALL^ev(b)
 @functools.lru_cache(None)
 def budget(sp):
  words=span(sp)
  if 32767 in words:return True
  vals=list(map(cost,words));return any(sum(v)>=0 for v in zip(*vals))
 @functools.lru_cache(None)
 def insert(sp,m):return gauss(sp,m)
 def visit(once,closed,last,lower,options,sp):
  nonlocal n,p,leaf,ok
  n+=1
  if n>lim:ok=-1;return True
  if closed_pool(closed)&options:p+=1;return False
  if closed==32767:
   leaf+=1
   if not budget(sp):ok=0;return True
   return False
  v=((~closed)&(closed+1)).bit_length()-1
  for t in fam[v]:
   if t&closed==0 and (v!=last or t>=lower):
    if visit(once^t,closed|(once&t),v,t,options&ev(t),insert(sp,t)):return True
  return False
 visit(0,0,15,0,blocked,()); return ok,n,leaf,budget.cache_info().misses,round(time.monotonic()-secs,2)
if __name__=='__main__':
 R,lo,hi=map(int,sys.argv[1:4]);C=charts(R)
 for k in range(lo,hi):
  print(k,*(search2(C[k])),flush=True)
