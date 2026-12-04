import runpy,sys,itertools,time
P=runpy.run_path('/private/tmp/levine-prefix-parity-probe.py');globals().update((k,v) for k,v in P.items() if not k.startswith('_'))
@lru_cache(None)
def leaders(x):return min((section(x)^d).bit_count() for d in D)
def slots(vals,n=128):return int.from_bytes(bytes(sum((vals[i+k]<<i) for i in range(8)) for k in range(0,n,8)),'little')
@lru_cache(None)
def cost(c):
 vals=[c&d for d in D]; h=max(map(int.bit_count,vals)); f=0
 for v in vals:
  if v.bit_count()==h:f|=v
 return h,f
def data(r):
 d=r+4;n=1<<d;sub={1:[]}
 for x in range(1,16):
  for ss,b in list(sub.items()):
   v=ss|sum(1<<(a^x) for a in range(16) if ss>>a&1);sub.setdefault(v,b+[x])
 norms=[slots([(c&x).bit_count()%2==0 for c in range(n)],n) for x in range(n)]; arr=[]
 for bs in sub.values():
  for tails in itertools.product(range(1<<r),repeat=len(bs)):
   m=(1<<n)-1
   for a,u in zip(bs,tails):m&=norms[a+(u<<4)]
   arr.append((d-len(bs),m))
 return arr
rs=data(3)
def study(B):
 W=span(B);mass=sum(map(leaders,W));E=[section(w)^d for w in W for d in D];val=[cost(t) for t in E];P=[slots([x[0]>>j&1 for x in val]) for j in range(4)];win=[slots([x[1]>>j&1 for x in val]) for j in range(15)];cols=[slots([t>>j&1 for t in E]) for j in range(15)];full=1<<E.index(32767) if 32767 in E else 0;unpaid=[];legal=[]
 for p,m in rs:
  n=1<<p
  if 2*((1<<(p-3))*mass+8+max(0,8*(p+1)-60))>=7*n:continue
  raw=sum(((w&m).bit_count()<<j) for j,w in enumerate(P))
  if 5*raw<=30*n or any(5*(raw+(m&w).bit_count())<=32*n for w in win):continue
  unpaid.append(m)
  if m&full or any(not(m&w) for w in cols):continue
  legal.append(m)
 return mass,len(unpaid),len(legal)
if __name__=='__main__':
 R,lo,hi=map(int,sys.argv[1:4]);C=charts(R)
 for k in range(lo,hi):print(k,*study(C[k]),flush=True)
