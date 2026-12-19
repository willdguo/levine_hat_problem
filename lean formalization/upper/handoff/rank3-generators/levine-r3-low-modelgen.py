from pathlib import Path as _Path
from os import environ as _environ
_R3SRC = _Path(__file__).resolve().parent
_R3WORK = _Path(_environ.get("LEVINE_R3_WORK", ".rank3-work")).resolve()
_R3WORK.mkdir(parents=True, exist_ok=True)

import pathlib,re,json,itertools
P=pathlib.Path('lean formalization/upper/Levine')
base=json.loads(pathlib.Path(str(_R3WORK / 'levine-r3-low-canonical-global.json')).read_text())
special=json.loads(pathlib.Path(str(_R3WORK / 'levine-r3-low-signedlp.json')).read_text())
def seq(x):return '['+', '.join(map(str,x))+']'
def packed(xs,bits):return sum(int(x)<<(bits*i) for i,x in enumerate(xs))
def write(p,ss):p.parent.mkdir(exist_ok=True,parents=True);p.write_text('\n'.join(ss)+'\n')
ns='Levine.RankThreeLowModel'
extr={};templates=[];weights=[];links=[]
for key,s in special.items():
    j=base['key'][key];weighted=[];t=[]
    for z,w in s.items():
        z=int(z)
        if w=='T':t.append(z);links.append((j,z))
        else:
          if w not in weights:weights.append(w)
          weighted.append((z,weights.index(w)))
    r=(weighted,t)
    if r not in templates:templates.append(r)
    extr[j]=templates.index(r)+1
codes=[]
for j,stars in enumerate(base['targets']):
    incident=[[u for u,w in enumerate(stars) if w>>e&1] for e in range(15)]
    assert all(len(os)==2 for os in incident)
    n=len(stars)|(packed(stars,15)<<4)|(packed((s[0] for s in incident),4)<<154)|(packed((s[1] for s in incident),4)<<214)|(extr.get(j,0)<<274)
    assert n.bit_length()<288
    codes.append(n)
for st in range(0,len(codes),2048):
    num=st//2048
    out=[f'namespace {ns}','','set_option exponentiation.threshold 65536','',f'def page{num} : Array Nat := #[']
    for i in range(st,min(st+2048,len(codes)),64):out.append('  '+hex(packed(codes[i:i+64],288))+',')
    out[-1]=out[-1][:-1]+']';out+=['',f'end {ns}']
    write(P/f'RankThreeLowTargets/Page{num:02d}.lean',out)
out=['import Levine.LowSignedMatrixProfile','import Levine.Quotient.CensusBoolean','',f'namespace {ns}','open LowSigned','','set_option maxRecDepth 65536','set_option maxHeartbeats 0','']
for i,w in enumerate(weights):
    e=[sum(w[t] for t in range(15) if ((t+1)&(j+1)).bit_count()%2) for j in range(15)]
    out +=[f'private def cost{i} : MatrixProfile :=',f'  ⟨⟨{hex(packed(w,32))}, {hex(packed(e,32))}⟩, by kernel_check_true⟩','']
out += ['private def prices : Array MatrixProfile := #'+seq(f'cost{i}' for i in range(len(weights))),'','def cost (i : Nat) := prices[i]?.getD cost0','',
        'private def extras : Array (List (Fin 1024 × Nat) × List (Fin 1024)) := #[','  ([], []),']
for w,t in templates:out.append('  ('+seq(f'({z}, {c})' for z,c in w)+', '+seq(t)+'),')
out[-1]=out[-1][:-1]+']'
out+=['','def extra (i : Nat) := extras[i]?.getD ([], [])','',
      'def links : List (Nat × Nat) := [']
for i in range(0,len(links),8):out.append('  '+', '.join(f'({j}, {z})' for j,z in links[i:i+8])+',')
out[-1]=out[-1][:-1]+']';out+=['',f'end {ns}']
write(P/'RankThreeLowTargets/Prices.lean',out)
num=(len(codes)+2047)//2048
# The checker and its proof are handwritten. Keep the generated data independent
# so transport tests do not load the signed price profiles.
out=['import Levine.RankThreeLowData',
     *[f'import Levine.RankThreeLowTargets.Page{i:02d}' for i in range(num)],'',
     f'namespace {ns}','',
     'private def blocks : Array (Array Nat) := #'+seq(f'page{i}' for i in range(num)),'',
     'def code (i : Nat) : Nat :=','  let p := blocks[i/2048]?.getD #[]',
     '  ((p[i%2048/64]?.getD 0) >>> (288*(i%64))) % 2^288','',
     'def stars (i : Nat) := RankThreeLowData.unpackStars (code i)','',
     f'end {ns}']
write(P/'RankThreeLowTargetData.lean',out)
print(len(codes),len(weights),len(templates),len(links))
