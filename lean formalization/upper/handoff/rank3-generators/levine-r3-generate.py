from pathlib import Path as _Path
from os import environ as _environ
_R3SRC = _Path(__file__).resolve().parent
_R3WORK = _Path(_environ.get("LEVINE_R3_WORK", ".rank3-work")).resolve()
_R3WORK.mkdir(parents=True, exist_ok=True)

import runpy
globals().update({k:v for k,v in runpy.run_path(str(_R3SRC / 'levine-r3-exterior.py')).items() if k[0]!='_'})
cs=dict(sorted((int(k),v) for k,v in json.loads(pathlib.Path(str(_R3WORK / 'levine-r3-compact.json')).read_text()).items()))
path=P/'RankThreeExteriorRows';path.mkdir(exist_ok=True)
def hexpack(xs,bits):return hex(sum(int(x)<<(bits*i) for i,x in enumerate(xs)))
for part,start in enumerate(range(0,len(cs),12)):
  chunk=list(cs)[start:start+12]
  out=['import Levine.RankThreeExteriorCharts','','namespace Levine.RankThreeExteriorCharts','','set_option Elab.async false','set_option maxHeartbeats 0','set_option maxRecDepth 65536','set_option exponentiation.threshold 8192','']
  for k in chunk:
    keys=[sum(((int(C[k,1<<i])>>j)&1)<<i for i in range(7)) for j in range(15)]
    out+=[f'private def row{k} : Verified :=',f'  ⟨⟨{k}, {hexpack(keys,7)}, [']
    for w in cs[k]:
      top=allbounds(w,k)
      out+=[f'    ⟨{hexpack(w,16)}, {hexpack(top,32)}⟩,']
    out[-1]=out[-1][:-1]+']⟩, by kernel_check_true⟩'
    out+=['']
  out += [f'def exteriorBlock{part} : Array Verified := #[', '  '+', '.join(f'row{k}' for k in chunk)+']','','end Levine.RankThreeExteriorCharts','']
  (path/f'Block{part:02d}.lean').write_text('\n'.join(out))
parts=list(range((len(cs)+11)//12))
out=[f'import Levine.RankThreeExteriorRows.Block{n:02d}' for n in parts]+['','namespace Levine.RankThreeExteriorCharts','open SpaceCensus PhysicalChartRanks','',
      'private def blocks : Array (Array Verified) := #[', '  '+', '.join('exteriorBlock'+str(i) for i in parts)+']','',
      '/-- A positive entry selects a chart in the certificate tables. -/','private def offsets : Array ℕ := #[']
slots=[0]*1522
for n,k in enumerate(cs): slots[k]=n+1
for s in range(0,len(slots),36):
  out+=['  '+', '.join(map(str,slots[s:s+36]))+',']
out[-1]=out[-1][:-1]+']'
out+=['','private def rowAt (k : ℕ) : Option Verified := do',
      '  let code ← offsets[k]?','  guard (0 < code)','  let block ← blocks[(code-1)/12]?','  block[(code-1)%12]?','',
      'def selected (k : ℕ) := (rowAt k).any (fun row => row.val.chart == k)','',
      'theorem checked (k : Fin (Archive.count 3)) (h : selected k.val = true) :',
      '    Checked (Archive.basis 3 k.val) := by',
      '  cases entry : rowAt k.val with',
      '  | none => simp [selected, entry] at h',
      '  | some row =>',
      '    have eq : row.val.chart = k.val := by simpa [selected, entry] using h',
      '    rw [← eq]',
      '    intro n i j',
      '    exact row.val.checked (by rw [eq]; exact k.isLt) row.property i j','',
      'end Levine.RankThreeExteriorCharts','']
(P/'RankThreeExteriorRows.lean').write_text('\n'.join(out))
