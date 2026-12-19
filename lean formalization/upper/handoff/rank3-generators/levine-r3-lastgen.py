from pathlib import Path as _Path
from os import environ as _environ
_R3SRC = _Path(__file__).resolve().parent
_R3WORK = _Path(_environ.get("LEVINE_R3_WORK", ".rank3-work")).resolve()
_R3WORK.mkdir(parents=True, exist_ok=True)

import runpy
globals().update({k:v for k,v in runpy.run_path(str(_R3SRC / 'levine-r3-exterior.py')).items() if k[0]!='_'})
cs=dict(sorted((int(k),v) for k,v in json.loads(pathlib.Path(str(_R3WORK / 'levine-r3-last-rows.json')).read_text()).items()))
path=P/'RankThreeMass26SignedRows';path.mkdir(exist_ok=True)
layouts={tuple(s):i for i,s in enumerate(json.loads(pathlib.Path(str(_R3WORK / 'levine-r3-signed-layouts.json')).read_text()))}
def hexpack(xs,bits):return hex(sum(int(x)<<(bits*i) for i,x in enumerate(xs)))
def seq(v):return '['+', '.join(str(x) for x in v)+']'
def rel(v):
    v=int(v);b=v&-v
    return (v^b)*16+b.bit_length()-1
for part,start in enumerate(range(0,len(cs),8)):
  chunk=list(cs)[start:start+8]
  out=['import Levine.RankThreeMass26Signed','','namespace Levine.RankThreeMass26Signed','','set_option Elab.async false','set_option maxHeartbeats 0','set_option maxRecDepth 65536','set_option exponentiation.threshold 8192','']
  for k in chunk:
    keys=[sum(((int(C[k,1<<i])>>j)&1)<<i for i in range(7)) for j in range(15)]
    columns=[hexpack((int(c)>>j&1 for c in C[k]),1) for j in range(15)]
    out += [f'private def cube{k} : RankThreeMasks.GoodCube :=',
            f'  ⟨⟨{k}, {hexpack(C[k],16)}, #'+seq(columns)+'⟩, by kernel_check_true⟩','']
    cells=cs[k]['geometry']
    for b,(relations,slots,gaps,graphs) in cells.items():
        out.extend([f'private def cell{k}_{b} : RankThreeCircuitCharts.Cell :=',f'  ⟨{b}, {seq(rel(v) for v in relations)},',f'    #{seq(seq(slot) for slot in slots)},',f'    {seq(f"({e}, {u})" for e,u in gaps)}, {seq(layouts[tuple(g)] for g in graphs)}⟩',''])
    out += [f'private def geom{k} : Verified :=',f'  ⟨⟨cube{k}, {hexpack(keys,7)}, [']
    for w in cs[k]['prices']:
      top=allbounds(w,k)
      out +=[f'    ⟨{hexpack(w,16)}, {hexpack(top,32)}⟩,']
    out[-1]=out[-1][:-1]+'],'
    out+=[f'    {seq(f"cell{k}_{b}" for b in cells)}⟩, by kernel_check_true⟩','']
  out+=[f'def circuitBlock{part} : Array Verified := #[', '  '+', '.join(f'geom{k}' for k in chunk)+']','','end Levine.RankThreeMass26Signed','']
  (path/f'Block{part:02d}.lean').write_text('\n'.join(out))
parts=list(range((len(cs)+7)//8))
out=[f'import Levine.RankThreeMass26SignedRows.Block{n:02d}' for n in parts]+['','namespace Levine.RankThreeMass26Signed','open SpaceCensus PhysicalChartRanks','',
      'private def blocks : Array (Array Verified) := #[', '  '+', '.join('circuitBlock'+str(i) for i in parts)+']','',
      'private def offsets : Array ℕ := #[']
slots=[0]*1522
for n,k in enumerate(cs): slots[k]=n+1
for s in range(0,len(slots),36):
  out+=['  '+', '.join(map(str,slots[s:s+36]))+',']
out[-1]=out[-1][:-1]+']'
out+=['','private def rowAt (k : ℕ) : Option Verified := do',
      '  let code ← offsets[k]?','  guard (0 < code)','  let block ← blocks[(code-1)/8]?','  block[(code-1)%8]?','',
      'def selected (k : ℕ) := (rowAt k).any (fun row => row.val.cube.val.chart == k)','',
      'theorem checked (k : Fin (Archive.count 3)) (h : selected k.val = true) :',
      '    Checked (Archive.basis 3 k.val) := by',
      '  cases entry : rowAt k.val with',
      '  | none => simp [selected, entry] at h',
      '  | some row =>',
      '    have eq : row.val.cube.val.chart = k.val := by simpa [selected, entry] using h',
      '    rw [← eq]',
      '    intro n i j',
      '    exact checkedRow row (by rw [eq]; exact k.isLt) i j','',
      'end Levine.RankThreeMass26Signed','']
(P/'RankThreeMass26SignedRows.lean').write_text('\n'.join(out))
