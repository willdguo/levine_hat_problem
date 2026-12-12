from pathlib import Path
import json
p=Path('lean formalization/upper/Levine/RankThreeLowCharts');f=Path('/private/tmp/levine-low-r3-leaves');paid=set(json.loads((f/'paid-237.json').read_text()));signed=set(json.loads((f/'open-419.json').read_text()));rows=sorted(paid|signed)
def balanced(ls):
 if len(ls)==1:return ls[0]
 q=len(ls)//2;return '(combine '+balanced(ls[:q])+' '+balanced(ls[q:])+')'
for i,k in enumerate(rows):
 imports=['import Levine.GraphSpanDeferred','import Levine.Quotient.CensusBoolean',f'import Levine.RankThreeLowCharts.Data{i//12:02}'];
 if k in signed:imports.extend(['import Levine.RankThreeLowData','import Levine.GraphSpanIndex'])
 lines=imports+['','namespace Levine.RankThreeLowCharts','open GraphCutSpan.Kernel','set_option maxRecDepth 65536','set_option maxHeartbeats 0','set_option Elab.async false','',f'def terminal{k} (_ : Nat) '+('(s : List Nat) := index'+str(k)+'.lookupStars (RankThreeLowData.stars '+str(k)+') s' if k in signed else '(_ : List Nat) := false'),'',f'theorem tags{k} : row{k}.agrees = true := by kernel_check_true',''];parts=[]
 for start in range(0,64,4):
  name=f'part{k}_{start}';parts.append(name);lines.append(f'private theorem {name} : Segment (row{k}.quickSlot terminal{k}) {start} {start+4} :=\n  @segment _ {start} 4 (by kernel_check_true)')
 lines.extend(['',f'theorem replay{k} : row{k}.run terminal{k} = true :=',f'  row{k}.run_of_quick_segment terminal{k} (n:=64) (by decide) {balanced(parts)}','','end Levine.RankThreeLowCharts\n']);(p/f'Replay{k:04}.lean').write_text('\n'.join(lines))

# Split the first measured root interval into a separately buildable target.
f=p/'Replay0017.lean';s=f.read_text();n=s.index('private theorem part17_4')
(p/'First17.lean').write_text(s[:n].replace('private theorem part17_0','theorem part17_0')+'\nend Levine.RankThreeLowCharts\n')
f.write_text('import Levine.RankThreeLowCharts.First17\n\nnamespace Levine.RankThreeLowCharts\nopen GraphCutSpan.Kernel\nset_option maxHeartbeats 0\nset_option maxRecDepth 65536\nset_option Elab.async false\n\n'+s[n:])
