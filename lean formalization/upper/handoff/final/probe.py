"""Build a small exact chart-index audit while retaining the full residual inventory."""
from collections import Counter
from pathlib import Path
import re,shutil
from audit_join import audit
from consume import HERE, LIB, obj, require
from unrestricted import block


def program(plan):
    charts=[c for a in plan['archives'] for c in a.get('cases',())]
    expected=set((HERE/'expected.txt').read_text().splitlines())
    require(len(set(charts))==len(charts)==22 and set(charts)<=expected and len(expected)==778,
            'Unexpected chart selection for probe')
    entries=[]
    for chart in charts:
        r,k=map(int,chart.split('/'))
        entries.append((r,k,f'Levine.ChartWalshData.StarBatch{r}_{k}',
                       f'Levine.ChartWalshPrice.SignedPivot{r}_{k}.checked'))
    lines,parts=block('Probe',entries)
    lines.insert(0,'import GraphJoin.CIIndex')
    lines+=['','namespace Levine.CI.Probe']
    require({r for r,_ in parts}=={4,5,6},'The probe must exercise all three ranks')
    residual=expected-set(charts)
    for r,segment in parts:
        gap=sum(1<<int(k[2:]) for k in residual if int(k[0])==r)
        full=sum(1<<int(k[2:]) for k in expected if int(k[0])==r)
        require(not (segment.mask & gap) and segment.mask | gap == full,'Bad rank partition')
        lines+=['',f'theorem split{r} : (rank{r}.bits &&& {gap:#x}) = 0 ∧',
                f'    (rank{r}.bits ||| {gap:#x}) = {full:#x} := by',
                f'  rw [bits{r}]','  decide +kernel']
    lines+=['','end Levine.CI.Probe','']
    lines.extend(f'#print axioms Levine.CI.Probe.split{r}' for r,_ in parts)
    lines.extend(f'#print axioms {thm}' for _,_,_,thm in entries)
    lines.extend(f'#print axioms Levine.ChartWalshPrice.StarBatch{r}_{k}.index' for r,k,_,_ in entries)
    return '\n'.join(lines)+'\n',Counter(c[0] for c in residual)


def run(plan,out,env,compile_module):
    package=out/'GraphJoin'
    package.mkdir()
    base=package/'CIIndex.lean'
    shutil.copyfile(HERE/'GraphJoin/CIIndex.lean',base)
    compile_module(base,base.with_suffix('.olean'),out,env,'CIIndex')
    source=package/'Probe.lean'
    code,missing=program(plan)
    source.write_text(code)
    names=re.findall(r'^#print axioms ([\w.]+)$',code,re.M)
    report=compile_module(source,source.with_suffix('.olean'),out,env,'Probe')
    audit(report,names)
    require(len(names)==53,'Unexpected number of probe audit targets')
    print('::notice::Lean verified 22 charts and three disjoint mask partitions. '
          f'Of the 778 new IDs, this probe leaves {sum(missing.values())} unchecked '
          f'({missing["4"]} at rank 4, {missing["5"]} at rank 5, {missing["6"]} at rank 6). '
          'It does not certify the full graph census or the game value.',flush=True)
