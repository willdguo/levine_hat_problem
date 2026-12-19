from pathlib import Path as _Path
from os import environ as _environ
_R3SRC = _Path(__file__).resolve().parent
_R3WORK = _Path(_environ.get("LEVINE_R3_WORK", ".rank3-work")).resolve()
_R3WORK.mkdir(parents=True, exist_ok=True)

import runpy,re,json,pathlib,itertools,ast,numpy as np
P=pathlib.Path('lean formalization/upper/Levine')
data=np.load(str(_R3WORK / 'levine-r3-widths.npz'))
layouts=json.load(open(str(_R3WORK / 'levine-r3-signed-layouts.json')))
def seq(xs):return '['+', '.join(str(x) for x in xs)+']'
def pack(xs,b):return sum(int(x)<<(b*i) for i,x in enumerate(xs))
def bits(n,b):return (n[...,None]>>np.arange(b))%2
def rep(stars):
    m=len(stars)
    inds=[[t for t,w in enumerate(stars) if w&(1<<j)] for j in range(15)]
    hats=np.arange(2**m);tail=bits(hats,m)
    cut=(tail[:,[p[1] for p in inds]]^tail[:,[p[0] for p in inds]]) @ (1<<np.arange(15))
    return cut,[p[0] for p in inds],[p[1] for p in inds]
def file(path,lines):
    path.parent.mkdir(exist_ok=True,parents=True)
    path.write_text('\n'.join(lines)+'\n')
old={}
for p in sorted((P/'LowSignedSheets').glob('*.lean')):
    part=int(p.stem[4:])
    for i,c in enumerate(re.findall(r'entry(\d+)',p.read_text().split(' : Array Bracket := #[')[-1])):
        old[int(c)]=256*part+i
assert len(old)==1413
new=sorted(set(map(int,data.files))-set(old))
rids={**{c:i for c,i in old.items()},**{c:2048+i for i,c in enumerate(new)}}
ns='Levine.RankThreeSigned'
settings=['set_option Elab.async false','set_option maxHeartbeats 0','set_option maxRecDepth 65536','set_option exponentiation.threshold 32768','']
def planes(ys):
    return seq(hex(int.from_bytes(np.packbits((ys>>bit)&1,bitorder='little').tobytes(),'little')) for bit in range(int(max(ys)).bit_length()))
for start in range(0,len(new),48):
    part=start//48
    xs=new[start:start+48]
    out=['import Levine.RankThreeFastBracket','import Levine.Quotient.CensusBoolean','',f'namespace {ns}','open LowSigned.FastSheets','',*settings]
    for c in xs:
        a,b,d=data[str(c)]
        out+=[f'private def cut{c} : Bracket :=',f'  ⟨{c}, {planes(a)}, {planes(b)}, {planes(d)}, by kernel_check_true⟩','']
    out += [f'def brackets{part} : Array Bracket := #'+seq('cut'+str(c) for c in xs),'',f'end {ns}']
    file(P/f'RankThreeCutProfiles/Block{part:02d}.lean',out)
parts=range((len(new)+47)//48)
out=['import Levine.LowSignedProfiles',*[f'import Levine.RankThreeCutProfiles.Block{i:02d}' for i in parts],'',f'namespace {ns}','open LowSigned','',
      'private def blocks : Array (Array FastSheets.Bracket) := #'+seq(f'brackets{i}' for i in parts),'',
      'def profileAt (i : ℕ) : Profile :=','  if i < 2048 then profile i else',
      '    let n := i-2048','    let row := do','      let block ← blocks[n/48]?','      block[n%48]?',
      '    (row.map (fun b => b.original.profile)).getD (profile 0)','',f'end {ns}']
file(P/'RankThreeCutProfiles.lean',out)
for start in range(0,len(layouts),12):
    part=start//12;xs=range(start,min(start+12,len(layouts)))
    out=['import Levine.RankThreeSignedFast','',f'namespace {ns}','open LowSigned','',*settings]
    for ix in xs:
        stars=layouts[ix];cut,a,b=rep(stars)
        out += [f'private def layout{ix} : Verified :=',
             f'  ⟨⟨{seq(stars)}, ⟨{len(stars)-1}, {hex(pack(a,4))}, {hex(pack(b,4))}⟩,',
             '    #'+seq(rids[c] for c in cut)+'⟩, Record.of_fastTest (by kernel_check_true)⟩','']
    out += [f'def layouts{part} : Array Verified := #'+seq('layout'+str(i) for i in xs),'',f'end {ns}']
    file(P/f'RankThreeUniformLayouts/Block{part:02d}.lean',out)
ps=range((len(layouts)+11)//12)
out=[*[f'import Levine.RankThreeUniformLayouts.Block{i:02d}' for i in ps],'',f'namespace {ns}','',
      'private def groups : Array (Array Verified) := #'+seq('layouts'+str(i) for i in ps),'',
      'private def lookup (i : ℕ) : Option Verified := do','  let block ← groups[i/12]?','  block[i%12]?',
      '','/-- All 438 layouts have a certified uniform price for every orientation. -/',
      'def signedLayout (i : ℕ) : Verified := (lookup i).getD layouts0[0]',
      '',f'end {ns}']
file(P/'RankThreeUniformLayouts.lean',out)
print('new',len(new),'old reused',len(set(map(int,data.files))&set(old)))
