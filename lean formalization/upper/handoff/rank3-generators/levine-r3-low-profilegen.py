from pathlib import Path as _Path
from os import environ as _environ
_R3SRC = _Path(__file__).resolve().parent
_R3WORK = _Path(_environ.get("LEVINE_R3_WORK", ".rank3-work")).resolve()
_R3WORK.mkdir(parents=True, exist_ok=True)

import pathlib,re,json,numpy as np
P=pathlib.Path('lean formalization/upper/Levine');ds=json.loads(pathlib.Path(str(_R3WORK / 'levine-r3-low-canonical-global.json')).read_text())['targets']
def seq(x):return '['+', '.join(map(str,x))+']'
def write(p,ss):p.parent.mkdir(exist_ok=True,parents=True);p.write_text('\n'.join(ss)+'\n')
simplex=np.array([sum((((a&(e+1)).bit_count()%2))<<e for e in range(15)) for a in range(16)],np.uint16)
ori=np.array([sum(((z>>i)&1)<<j for i,j in enumerate([11,9,8,7,5,4,3,2,1,0])) for z in range(1024)],np.uint16)
pop=np.array([i.bit_count() for i in range(32768)],np.uint8)
S=ori[:,None]^simplex[None,:]
def planes(xs):return seq(hex(int.from_bytes(np.packbits((xs>>i)&1,bitorder='little').tobytes(),'little')) for i in range(int(xs.max()).bit_length()))
known={}
for p in sorted((P/'LowSignedSheets').glob('*.lean')):
    part=int(p.stem[4:])
    for i,c in enumerate(re.findall(r'entry(\d+)',p.read_text().split(' : Array Bracket := #[')[-1])):known[int(c)]=256*part+i
for p in sorted((P/'RankThreeCutProfiles').glob('Block*.lean')):
    part=int(p.stem[5:])
    for i,c in enumerate(re.findall(r'cut(\d+)',p.read_text().split(' : Array Bracket := #[')[-1])):known[int(c)]=2048+48*part+i
seen=set()
for g in ds:
    span={0}
    for w in g:
        if w not in span:span|={v^w for v in span}
    seen|=span
new=sorted(seen-set(known));print(len(seen),len(new),flush=True)
N='Levine.RankThreeLowProfiles'
settings=['set_option Elab.async false','set_option maxHeartbeats 0','set_option maxRecDepth 65536','set_option exponentiation.threshold 32768']
for st in range(0,len(new),96):
    n=st//96;chunk=new[st:st+96]
    out=['import Levine.RankThreeFastBracket','import Levine.Quotient.CensusBoolean','',f'namespace {N}','open LowSigned.FastSheets','',*settings,'']
    for k in chunk:
        v=pop[S&k]
        a=v.min(axis=1);b=v.max(axis=1)
        out +=[f'private def cut{k} : Bracket :=', f'  ⟨{k}, {planes(a)}, {planes(b)}, {planes(b-a)}, by kernel_check_true⟩','']
    out += [f'def brackets{n} : Array Bracket := #'+seq('cut'+str(k) for k in chunk),'',f'end {N}']
    write(P/f'RankThreeLowProfiles/Block{n:02d}.lean',out)
codes=[known.get(c,0) for c in range(32768)]
for n,k in enumerate(new):codes[k]=8192+n
assert max(codes)<65536
fold=lambda l:sum(v<<(16*i) for i,v in enumerate(l))
ps=range((len(new)+95)//96)
out=['import Levine.RankThreeCutProfiles',*[f'import Levine.RankThreeLowProfiles.Block{n:02d}' for n in ps],'',f'namespace {N}','open LowSigned','',
     'private def groups : Array (Array FastSheets.Bracket) := #'+seq('brackets'+str(n) for n in ps),'',
     'private def keys : Array Nat := #[']
for i in range(0,32768,32):out += [f'  {hex(fold(codes[i:i+32]))},']
out[-1]=out[-1][:-1]+']'
out+=['','def profile (cut : Nat) : Profile :=','  let id := ((keys[cut/32]?.getD 0) >>> (16*(cut%32)))%65536',
      '  if id < 8192 then RankThreeSigned.profileAt id else','    let n := id-8192','    let row := do',
      '      let group ← groups[n/96]?','      group[n%96]?', '    (row.map (fun b => b.original.profile)).getD (LowSigned.profile 0)','',f'end {N}']
write(P/'RankThreeLowProfiles.lean',out)
