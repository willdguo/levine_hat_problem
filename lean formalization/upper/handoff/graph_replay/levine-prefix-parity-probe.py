from pathlib import Path
import re,sys,time
from functools import lru_cache
from itertools import accumulate
RANKS=Path('lean formalization/upper/Levine/Quotient/Archive/Ranks.lean').read_text()
D=[sum(((i&a).bit_count()%2)<<(i-1) for i in range(1,16)) for a in range(16)]
FREE=[i for i in range(1,16) if i&(i-1)]
def section(q):return sum((q>>i&1)<<(f-1) for i,f in enumerate(FREE))
def span(B):
 v=[0]
 for b in B:v += [x^b for x in v]
 return v
def charts(r):
 src=RANKS.split('namespace Levine.SpaceCensus.Archive.Rank'+str(r)+'\n')[1].split('end Levine.SpaceCensus.Archive')[0]; pages=[int(x,16) for x in re.findall(r'\(\.leaf (0x[0-9a-f]+|0)\)',src)];N=int(re.search(r'def count : ℕ := (\d+)',src).group(1));return [[(pages[k//32]>>(11*(r*(k%32)+i)))&2047 for i in range(r)] for k in range(N)]
def dual(w):
 s=section(w)
 return s|sum((1<<(a-1)) for a in (1,2,4,8) if (s&D[a]).bit_count()%2)
H=list(map(dual,range(2048)))
ALL=(1<<2048)-1
@lru_cache(None)
def ev(t):return int.from_bytes(bytes(sum(((h&t).bit_count()%2==0)<<i for i,h in enumerate(H[k:k+8])) for k in range(0,2048,8)),'little')
@lru_cache(None)
def closed_pool(m):
 if m==32767:return ALL
 t=(~m&(m+1));return closed_pool(m|t)&ev(t)
def search(B,limit=10**8,allleaves=False,rankprune=True):
 W=span(list(map(section,B)));E=[w^d for w in W for d in D];fam=[[t for t in E if (t&-t)==1<<e] for e in range(15)];nodes=0;pruned=0;leaves=0;rankleaves=0
 blocked=0
 for b in map(section,B):blocked|=ALL^ev(b)
 def visit(once,closed,last,lower,options):
  nonlocal nodes,pruned,leaves,rankleaves
  nodes+=1
  if nodes>limit:return True
  if rankprune and closed_pool(closed)&options:pruned+=1;return False
  if closed==32767:
   leaves+=1
   if closed_pool(closed)&options==0:rankleaves+=1;return not allleaves
   return False
  v=((~closed)&(closed+1)).bit_length()-1
  for t in fam[v]:
   if t&closed==0 and (v!=last or t>=lower):
    if visit(once^t,closed|(once&t),v,t,options&ev(t)):return True
  return False
 t=time.monotonic();ok=visit(0,0,15,0,blocked);return ok,nodes,pruned,leaves,rankleaves,round(time.monotonic()-t,2)
if __name__=='__main__':
 R,lo,hi=map(int,sys.argv[1:4]); C=charts(R)
 for k in range(lo,hi):
  ans=search(C[k],int(sys.argv[4]) if len(sys.argv)>4 else 10**7, len(sys.argv)>5)
  print(k,C[k],*ans,flush=True)
