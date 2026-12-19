from pathlib import Path as _Path
from os import environ as _environ
_R3SRC = _Path(__file__).resolve().parent
_R3WORK = _Path(_environ.get("LEVINE_R3_WORK", ".rank3-work")).resolve()
_R3WORK.mkdir(parents=True, exist_ok=True)

from pathlib import Path
import json,numpy as np
P=Path('lean formalization/upper/Levine')
def write(p,l):p.parent.mkdir(parents=True,exist_ok=True);p.write_text('\n'.join(l)+'\n')
archive=json.loads((_R3WORK / 'levine-r3-low-canonical-global.json').read_text())
ids=archive['key']
used=set()
for stars in archive['targets']:
 span={0}
 for star in stars:
  span.update({x^star for x in span})
 used.update(span)
d=[None]*len(ids)
for l in open(str(_R3WORK / 'levine-r3-sparse-list')):
 k,j,W,need,n,*selected=map(int,l.split());assert n==len(selected)
 mask=sum((1<<x)|(1<<(2*W-1-x)) for x in selected)
 d[ids[f'{k},{j}']]=mask
for st in range(0,len(d),1024):
 part=st//1024
 out=['namespace Levine.RankThreeSparse','',f'def masks{part} : Array Nat := #[']
 for i in range(st,min(st+1024,len(d)),8):out.append('  '+', '.join(hex(n) for n in d[i:i+8])+',')
 out[-1]=out[-1][:-1]+']'
 out+=['','end Levine.RankThreeSparse']
 write(P/f'RankThreeSparseData/Masks{part:02d}.lean',out)
simplex=np.array([sum((((a&(e+1)).bit_count()%2))<<e for e in range(15)) for a in range(16)],np.uint16)
ori=np.array([sum(((z>>i)&1)<<j for i,j in enumerate([11,9,8,7,5,4,3,2,1,0])) for z in range(1024)],np.uint16)
pop=np.array([i.bit_count() for i in range(32768)],np.uint8);S=ori[:,None]^simplex[None,:]
caps=[]
for k in range(32768):
 # The largest possible spread equals the number of slots of this cut
 # in one simplex mask, by choosing the signs on those slots.
 caps.append(max((k&int(s)).bit_count() for s in simplex) if k in used else 15)
ps=range((len(d)+1023)//1024)
out=[*[f'import Levine.RankThreeSparseData.Masks{i:02d}' for i in ps],'','namespace Levine.RankThreeSparse','',
  'private def blocks : Array (Array Nat) := #['+', '.join(f'masks{i}' for i in ps)+']','',
  'def mask (k : Nat) := (blocks[k/1024]?.getD #[])[k%1024]?.getD 0','',
  '/-- Width 15 marks a cut outside the bank. Every used cut must have a',
  'smaller width and a certificate for that precise mask. -/',
  'private def caps : Array Nat := #[']
for k in range(0,len(caps),1024):out.append(f'  {hex(sum(w<<(4*i) for i,w in enumerate(caps[k:k+1024])))},')
out[-1]=out[-1][:-1]+']'
out+=['','def cap (c : Nat) := ((caps[c/1024]?.getD 0) >>> (4*(c%1024)))%16','','end Levine.RankThreeSparse']
write(P/'RankThreeSparseData.lean',out)
