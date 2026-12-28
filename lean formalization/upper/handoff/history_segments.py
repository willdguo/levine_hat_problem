"""Partition the existing rank-four unsigned proofs into independent kernel checks."""
from pathlib import Path
from profile_unsigned import analyze

UNSIGNED=(5648,3528,4225,5371,5644,2396,5234,2369,3521)
GROUPS=tuple(f'u{k}' for k in UNSIGNED)+('plain0','plain1')
PREFIX='Levine.RankFourUnsigned.Chart'
HELPER='Levine.GraphSpanQuickPrefix4'
OPTIONS='''open GraphCutSpan GraphCutSpan.Kernel
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false'''


def check(ok,detail):
    if not ok:raise ValueError(detail)


def join(parts):
    check(parts,'Empty traversal')
    if len(parts)==1:return parts[0]
    mid=len(parts)//2
    return f'(combine {join(parts[:mid])} {join(parts[mid:])})'


def weight(cell):
    nodes,leaves=cell
    return nodes+6*leaves


def groups(cells,offset=0,budget=9500,limit=12):
    start=0
    used=0
    for i,cell in enumerate(cells):
        w=weight(cell)
        if i>start and (used+w>budget or i-start>=limit):
            yield start+offset,i+offset
            start=i
            used=0
        used+=w
    if start<len(cells):yield start+offset,len(cells)+offset


def initial(key,raw,allowed):
    ns=PREFIX+str(key)
    text='import '+HELPER+'\n'+raw
    if 'def allowed : Nat :=' not in raw:
        text+=f"""
namespace {ns}
{OPTIONS}

def allowed : Nat := {allowed:#x}

theorem allowed_ok : table.flats = allowed := by
  exact beq_iff_eq.mp (show (table.flats == allowed) = true by kernel_check_true)

end {ns}
"""
    return text


def generate(key):
    check(key in UNSIGNED,'Unexpected unsigned key')
    ns=PREFIX+str(key)
    folder=Path(*ns.split('.'))
    data=folder/'Data.lean'
    allowed,cells,prefixes=analyze(data,True)
    files={ns+'.RecoveryData':initial(key,data.read_text(),allowed)}
    proofs=[];stats=[]
    def part(function,a,b,load):
        label=f'recovery{len(stats):03}'
        files[ns+'.'+label.capitalize()]=f"""import {ns}.RecoveryData

namespace {ns}
{OPTIONS}

theorem {label} : Segment ({function}) {a} {b} :=
  @segment _ {a} {b-a} (by kernel_check_true)

end {ns}
"""
        stats.append(load)
        return label
    def direct(a,b):
        for lo,hi in groups(cells[a:b],a):
            proofs.append(part('table.quickSlot4 allowed stop',lo,hi,sum(map(weight,cells[lo:hi]))))
    start=0
    for j,work in enumerate(cells):
        if weight(work)<=9700:continue
        direct(start,j)
        depth=1
        sub=prefixes(j,depth)
        check(sub and sum(l for _,l in sub)==work[1],'Unexpected partition')
        pieces=[]
        for a,b in groups(sub,limit=20):
            pieces.append(part(f'table.quickPrefix4 allowed stop {depth} {j}',a,b,sum(map(weight,sub[a:b]))))
        proofs.append(f'(table.quickSlot_of_prefixes4 allowed stop {depth} {j} {len(sub)} (by kernel_check_true) {join(pieces)})')
        start=j+1
    direct(start,len(cells))
    check(len(cells)==128,'First bucket length changed')
    valid=(folder/'Valid.lean').read_text()
    old='import '+ns+'.Data\n'
    check(valid.startswith(old),'Unexpected validity imports')
    imports=''.join('import '+m+'\n' for m in files)
    if 'Segment (table.quickSlot4 allowed stop) 0 128' in valid:
        rewrite=''
    elif 'Segment (table.targetSlot allowed stop) 0 128' in valid:
        rewrite='  rw [table.quickSlot4_eq] at ready\n'
    elif 'Segment (table.fastSlot stop) 0 128' in valid:
        rewrite='  rw [table.quickSlot4_eq, ← allowed_ok] at ready\n'
    else:
        raise ValueError('Unrecognized search conclusion')
    files[ns+'.Checked']=imports+valid[len(old):]+f"""
namespace {ns}
{OPTIONS}
open SpaceCensus

theorem recovered : Segment (table.quickSlot4 allowed stop) 0 128 :=
  {join(proofs)}

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 {key}) := by
  have ready := recovered
{rewrite}  exact @of_search ready

end {ns}

open Levine Levine.SpaceCensus
example : PhysicalChartRanks.Checked (Archive.basis 4 {key}) := {ns}.checked
#print axioms {ns}.checked
"""
    return files,stats
