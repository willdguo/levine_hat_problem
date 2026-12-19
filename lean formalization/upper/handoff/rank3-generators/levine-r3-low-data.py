from pathlib import Path as _Path
from os import environ as _environ
_R3SRC = _Path(__file__).resolve().parent
_R3WORK = _Path(_environ.get("LEVINE_R3_WORK", ".rank3-work")).resolve()
_R3WORK.mkdir(parents=True, exist_ok=True)

import pathlib,re,json
P=pathlib.Path('lean formalization/upper/Levine');ST=pathlib.Path(str(_R3WORK / 'levine-low-r3-leaves'));OR=pathlib.Path(str(_R3WORK / 'levine-r3-orbits'))
def seq(x):return '['+', '.join(map(str,x))+']'
def packed(xs,width):return sum(int(x)<<(i*width) for i,x in enumerate(xs))
def write(path,ss):
    path.parent.mkdir(exist_ok=True,parents=True);path.write_text('\n'.join(ss)+'\n')
codes=[];indices={};targetData=[];targetcount=0;targetmap={}
for k in sorted(map(int,json.loads((ST/'open-419.json').read_text()))):
    s=json.loads((ST/f'chart-{k}.json').read_text()); o=json.loads((OR/f'chart-{k}.json').read_text())
    indices[k]=(len(codes),len(s))
    for j,(stars,(t,w,names)) in enumerate(zip(s,o['moves'])):
        def step(z,g):
            f,l,h,d=[(19660,4369,8738,1),(25057,1542,6168,2),(30727,120,1920,4),(6553,8738,17476,1)][g]
            return (z&f)|((z&l)<<d)|((z&h)>>d)
        def apply(z):
            for g in w:z=step(z,g)
            return z
        stars.sort()
        assert o['targets'][t]==[apply(stars[idx]) for idx in names]
        num=(len(stars)|(packed(stars,15)<<4)|((targetcount+t)<<154)|(packed(names,4)<<170)|(len(w)<<210)|(packed(w,2)<<215))
        assert num.bit_length()<=256
        codes.append(num)
    for j,t in enumerate(o['targets']):
        targetmap[k,j]=len(targetData);targetData.append(t)
    targetcount+=len(o['targets'])
stage=pathlib.Path(str(_R3WORK / 'levine-r3-low-canonical-global.json'))
stage.write_text(json.dumps({'targets':targetData,'key':{f'{k},{j}':t for (k,j),t in targetmap.items()}},separators=(',',':')))
ns='Levine.RankThreeLowData';outdir=P/'RankThreeLowData'
for lo in range(0,len(codes),2048):
    part=lo//2048; raw=codes[lo:lo+2048]
    out=[f'namespace {ns}','','set_option exponentiation.threshold 65536','',f'def page{part} : Array Nat := #[']
    for i in range(0,len(raw),64):out.append(f'  {hex(packed(raw[i:i+64],256))},')
    out[-1]=out[-1][:-1]+']'
    out+=['',f'end {ns}']
    write(outdir/f'Page{part:02d}.lean',out)
count=(len(codes)+2047)//2048
out=[*[f'import Levine.RankThreeLowData.Page{i:02d}' for i in range(count)],'',f'namespace {ns}','','private def blocks : Array (Array Nat) := #'+seq(f'page{i}' for i in range(count)),'','private def offsets : Nat :=']
ks=[len(codes)]*1523
for k in range(1521,-1,-1):ks[k]=indices.get(k,(ks[k+1],))[0]
assert all(0 <= k < 131072 for k in ks)
out += ['  '+hex(packed(ks,17)), '',
      'private def offset (k : Nat) := (offsets >>> (17*k)) % 131072','',
      'def flat (loc : Nat) : Nat :=',
      '  let words := blocks[loc/2048]?.getD #[]',
      '  ((words[loc%2048/64]?.getD 0) >>> (256*(loc%64))) % 2^256','',
      'def address (k i : Nat) := offset k + i','',
      'def upper (k : Nat) := offset (k+1)','',
      'def record (k i : Nat) : Nat :=',
      '  let loc := address k i',
      f'  if loc < {len(codes)} ∧ loc < upper k then flat loc else 0','',
      'def unpackStars (v : Nat) : List Nat :=','  (List.range (v%16)).map (fun j => (v >>> (4+15*j)) % 32768)','',
      'def stars (k i : Nat) := unpackStars (record k i)','',
      'def target (v : Nat) := (v >>> 154) % 65536','','def hats (v : Nat) := (v >>> 170) % 2^40','',
      'def word (v : Nat) : List (Fin 4) :=','  (List.range ((v >>> 210) % 32)).map (fun j =>','    ⟨(v >>> (215+2*j)) % 4, Nat.mod_lt _ (by decide)⟩)','',f'end {ns}']
write(P/'RankThreeLowData.lean',out)
print(len(codes),len(targetData))
