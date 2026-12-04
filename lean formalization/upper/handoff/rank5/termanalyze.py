from collections import defaultdict,Counter
from functools import lru_cache
from pathlib import Path
import runpy,json,numpy as np
import os, tempfile, re
repo=Path(__file__).resolve().parents[4]
d=Path(os.environ.get('LEVINE_RANK5_WORK',str(Path(tempfile.gettempdir())/'levine-r5-signed')))
p=repo/'lean formalization/upper/Levine'
source=(p/'RawPhysical/Tables.lean').read_text()
leaves={name:[int(v,0) for line in re.findall(r'private def '+name+r'\d+[^\n]+',source)
              for v in re.findall(r'\.leaf (0x[0-9a-f]+|0)',line)]
        for name in ('sources','targets','moves')}
def lookup(name,width,i):
 return (leaves[name][i//16]>>(width*(i%16)))%(1<<width)
def signature(z):
 return z%1024, tuple((z>>(14+15*j))&32767 for j in range((z>>10)&15))
def records(name,lo,hi):
 return [(i,signature(lookup(name,194,i))) for i in range(lo,hi)]
sigs=records('targets',334,443)
G=defaultdict(dict)
for i,(z,s) in sigs:G[s][z]=i
qs=np.array([sum(((i&j).bit_count()%2)<<(j-1) for j in range(1,16)) for i in range(16)],dtype=np.int32)
O=np.array([sum(((z>>j)&1)<<b for j,b in enumerate([11,9,8,7,5,4,3,2,1,0])) for z in range(1024)],dtype=np.int32)
Z=np.empty(32768,dtype=np.int32)
for z,o in enumerate(O):
 for c in qs:
  Z[o^c]=z
  Z[o^c^32767]=z
pop=np.array([i.bit_count() for i in range(32768)],dtype=np.int16)
weights=np.loadtxt(repo/'research_checkpoints/levine_v2/physical_extensions_20261128/sources_by_packet/Levine_physical_extensions_v1/experiments/catalogue_reference/raw_weights.txt',dtype=np.int64)
M=np.array([[(v&a).bit_count()%2 for v in range(1,16)] for a in range(1,16)],dtype=np.int64)
def bits(x,n):return (x[...,None]>>np.arange(n))%2
@lru_cache(None)
def width(c):
 score=pop[(int(c)&(O[:,None]^qs))]
 return score.min(1),score.max(1),score.max(1)-score.min(1)
def local(stars):
 pairs=[tuple(t for t,m in enumerate(stars) if (m>>e)&1) for e in range(15)]
 fst,snd=map(np.array,zip(*pairs));x=bits(np.arange(1<<len(stars)),len(stars))
 cut=(x[:,fst]^x[:,snd])@(1<<np.arange(15));neg=x[:,snd]@(1<<np.arange(15))
 return fst,snd,cut,neg
def analyze(stars,expected):
 fst,snd,cut,neg=local(stars)
 total=np.zeros(1024,dtype=np.int32)
 for c,n in zip(cut,neg):total+=width(int(c))[2][np.arange(1024)^Z[n]]
 bad=np.where(total>6*len(cut))[0]
 # Least weighted exterior support certificates from the pinned bank.
 prices={};fails=[]
 for z in sorted(set(bad)-set(expected)):
  # Only one member of each antipodal pair is needed for this search.
  n=len(cut)//2
  matrix=bits(cut[:n,None]&(neg[:n,None]^O[z]^qs),15)@M.T
  for idx,w in enumerate(weights):
   vals=matrix@w
   if 5*(vals.max(1)-vals.min(1)).sum()<=16*n*w.sum():prices[int(z)]=idx;break
  else:fails.append(int(z))
 return dict(stars=stars,targets=expected,prices=prices,fails=fails,uniform=list(map(int,bad)))
if __name__=='__main__':
 d.mkdir(parents=True,exist_ok=True)
 vals=[]
 for i,(stars,targets) in enumerate(G.items()):
  vals.append(analyze(stars,targets))
 print('layouts',len(vals),'uniform-positive',sum(len(x['uniform']) for x in vals),'terminal',sum(len(x['targets']) for x in vals),'priced',sum(len(x['prices']) for x in vals),'still unaccounted',sum(len(x['fails']) for x in vals),'bank',len(weights),'cuts',width.cache_info())
 print([(v['stars'],v['fails']) for v in vals if v['fails']][:4])
 (d/'targetanalysis.json').write_text(json.dumps(vals))
