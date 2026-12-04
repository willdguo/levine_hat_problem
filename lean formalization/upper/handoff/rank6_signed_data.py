"""Regenerate rank-six signed profile and layout data, or inspect the integer evidence.

Run with one of generate, verify, or splits. Generation only rewrites CutsNN,
Bank, and TerminalNNN under Levine/RankSixSigned. Generated numbers become
proofs only after the corresponding Lean checks pass.
"""
from pathlib import Path
import re, math, collections, sys
p=Path(__file__).resolve().parents[1]/'Levine'
out=p/'RankSixSigned'
tn=(p/'RawPhysical/Tables.lean').read_text()
def tree(name,width,i):
 return (leaves[name][i//16]>>(width*(i%16)))%2**width
leaves={d:[int(x,0) for line in re.findall(r'private def '+d+r'\d+[^\n]+',tn) for x in re.findall(r'\.leaf (0x[0-9a-f]+|0)',line)] for d in ('sources','targets','moves')}
def signature(t):return t%1024,tuple(t>>(14+15*j)&32767 for j in range((t>>10)&15))
targets=[signature(tree('targets',194,i)) for i in range(443,477)]
orients=[sum(((z>>j)&1)<<b for j,b in enumerate([11,9,8,7,5,4,3,2,1,0])) for z in range(1024)]
characters=[sum(((i&j).bit_count()%2)<<(j-1) for j in range(1,16)) for i in range(16)]
key={o^h^c:z for z,o in enumerate(orients) for h in characters for c in (0,32767)}
def words(s):
 e=[tuple(j for j,a in enumerate(s) if a>>v&1) for v in range(15)]
 assert all(len(es)==2 for es in e)
 a,b=zip(*e)
 A=sum(x<<(4*j) for j,x in enumerate(a));B=sum(x<<(4*j) for j,x in enumerate(b))
 for r in range(1<<len(s)):
  yield(sum(((r>>x^r>>y)&1)<<j for j,(x,y) in enumerate(e)),sum((r>>y&1)<<j for j,y in enumerate(b)),A,B)
from functools import lru_cache
@lru_cache(None)
def limits(cut):
 entries=[(cut&o).bit_count() for o in range(32768)]
 lo=[];hi=[]
 for o in orients:
  a=[entries[o^h] for h in characters];lo.append(min(a));hi.append(max(a))
 return lo,hi,[h-l for l,h in zip(lo,hi)]
def cert(i):
 target,stars=targets[i-443]
 tab=[0]*1024
 for cut,neg,a,b in words(stars):
  prof=limits(cut)[2];k=key[neg]
  tab=[s+prof[z^k] for z,s in enumerate(tab)]
 bad=[(j,w) for j,w in enumerate(tab) if w>6*2**len(stars)]
 assert [j for j,_ in bad]==[target],(i,bad,target)
 return bad[0]
if __name__=='__main__' and sys.argv[1]=='verify':
 for i in range(443,477):print(i,cert(i),flush=True)

def planes(vals):
 w=max(vals).bit_length()
 return [sum(((a>>i)&1)<<j for j,a in enumerate(vals)) for i in range(w)]
def pl(vals): return '['+','.join(hex(x) if x else '0' for x in planes(vals))+']'
def fmt(ls):return '['+','.join(map(str,ls))+']'
def write_data():
 out.mkdir(exist_ok=True)
 old={}
 for f in sorted((p/'LowSignedSheets').glob('Part*.lean')):
  a=f.read_text().split(' := #[')[-1];cutnames=[int(x) for x in re.findall(r'entry(\d+)',a)]
  assert cutnames
  old.update((c,256*int(f.stem[4:])+j) for j,c in enumerate(cutnames))
 cuts=sorted({c for c,_,_,_ in words(targets[0][1])})
 new=[c for c in cuts if c not in old]
 print('Existing cuts:',len(cuts)-len(new),'new:',len(new),flush=True)
 tags={c:2048+j for j,c in enumerate(new)}|old
 size=64
 for start in range(0,len(new),size):
  part=f'{start//size:02d}';cs=new[start:start+size]
  ss=['import Levine.LowSignedBracketMachine','import Levine.Quotient.CensusBoolean','','/-! Character bounds for the active cuts of the rank-six terminal graphs. -/','namespace Levine.RankSixSigned.Data','open LowSigned.Sheets','set_option maxRecDepth 65536','set_option exponentiation.threshold 32768','set_option maxHeartbeats 0','set_option Elab.async false','']
  for c in cs:
   lo,hi,width=limits(c)
   ss.append(f'private def cut{c} : Bracket := ⟨{c},{pl(lo)},{pl(hi)},{pl(width)},by kernel_check_true⟩')
  ss+=['',f'def block{part} : Array Bracket := #[','  '+', '.join(f'cut{c}' for c in cs)+']','','end Levine.RankSixSigned.Data','']
  (out/f'Cuts{part}.lean').write_text('\n'.join(ss))
  print('wrote cut block',part,flush=True)
 ss=['import Levine.LowSignedProfiles']+[f'import Levine.RankSixSigned.Cuts{k//size:02d}' for k in range(0,len(new),size)]+['','namespace Levine.RankSixSigned','','open LowSigned','','def bank (i : ℕ) : Profile :=','  if i < 2048 then profile i else','    let j := i - 2048','    let item := match j / 64 with']+[f'      | {k//size} => Data.block{k//size:02d}[j%64]?' for k in range(0,len(new),size)]+['      | _ => none','    (item.map Sheets.Bracket.profile).getD (profile 0)','','end Levine.RankSixSigned','']
 (out/'Bank.lean').write_text('\n'.join(ss))
 for i,(z,s) in enumerate(targets,443):
  w=list(words(s));a,b=w[0][2:];taglist=[tags[c] for c,n,_,_ in w]
  blocks=2**len(s)//8
  ss=['import Levine.RankSixSigned.Segments','',f'namespace Levine.RankSixSigned','set_option maxRecDepth 65536','set_option exponentiation.threshold 32768','set_option maxHeartbeats 0','set_option Elab.async false','',f'private def stars := {fmt(s)}',f'private def layout : LowSigned.Layout := ⟨{len(s)-1},{hex(a)},{hex(b)}⟩',f'private def tags : Array ℕ := #{fmt(taglist)}','',f'private def input : Input := ⟨stars, layout, {z}, tags⟩',f'private def states : Array (List ℕ) := eval% checkpoints input 8 {blocks}','',f'def certificate{i} : Certificate := ⟨input,',f'  checked_of_steps input 8 {blocks} states (by decide) (by decide +kernel)','    (by kernel_check_true) (by kernel_check_true) (by kernel_check_true)⟩','','end Levine.RankSixSigned','']
  (out/f'Terminal{i}.lean').write_text('\n'.join(ss))


def components(stars,remove=None):
 edges=[tuple(v for v,s in enumerate(stars) if s>>j&1) for j in range(15)]
 deps=[set() for s in stars]
 for u,v in edges:
  if u!=remove and v!=remove:deps[u].add(v);deps[v].add(u)
 active=set(range(len(stars)))-{remove}; comps=[]
 while active:
  comp={next(iter(active))}; seen=set()
  while comp-seen:
   new=comp-seen;seen|=new
   comp|=set().union(*(deps[u] for u in new))
  active-=comp;comps.append(comp)
 return [sum((1<<j) for j,e in enumerate(edges) if set(e)&c) for c in comps]

def audit_splits():
 for i in range(1685,2973):
  s=signature(tree('sources',194,i))[1];assert len(components(s))==1
 print('All 1288 connected',flush=True)
 for i in range(443,477):
  z,s=targets[i-443];tab=[0]*1024
  for c,n,_,_ in words(s):
   wd=limits(c)[2];k=key[n];tab=[v+wd[t^k] for t,v in enumerate(tab)]
  a,b=sorted(tab,reverse=True)[:2];N=2**len(s)
  assert a+b<=12*N
  splitkeys=set()
  for v in range(len(s)):
   ss={0}
   for e in components(s,v):ss.update({x^e for x in ss})
   for u in ss-{0,32767}:splitkeys.add(key[u])
  assert 0 not in splitkeys,(i,splitkeys)
  print(i,'margin',(12*N-a-b),'splits',len(splitkeys),flush=True)

if __name__ == '__main__' and sys.argv[1] == 'generate':
 write_data()
if __name__ == '__main__' and sys.argv[1] == 'splits':
 audit_splits()
