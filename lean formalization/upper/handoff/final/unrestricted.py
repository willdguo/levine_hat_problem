"""Instantiate the full chart-by-chart assembly against the frozen main index.

This writes Lean sources. Index declarations depend on the original checked
terms and cannot compile merely by generating the partition of archive IDs.
"""
from pathlib import Path
import collections
import argparse
import re
import shutil
from ci_join import Segment, main_index, masks, emit_join, emit_partition, options
from history_pack import case

HERE=Path(__file__).resolve().parent


def block(name, entries):
    if len(set((r,k) for r,k,_,_ in entries)) != len(entries):
        raise ValueError('Repeated chart in '+name)
    imports = sorted({m for _,_,m,_ in entries})
    ns='Levine.CI.'+name
    lines=['import Levine.OrderedGraphIndex', *('import '+m for m in imports), '',
           'namespace '+ns, 'open MiddleRankIndex', *options]
    pieces=[]
    reports=[]
    for r in sorted(set(r for r,k,m,t in entries)):
        keys=sorted((k,t) for j,k,m,t in entries if j==r)
        bits=sum(1<<k for k,t in keys)
        rows=',\n  '.join(f'⟨{k}, {t}⟩' for k,t in keys)
        lines+=['',f'def rank{r} : Verified {r} := Verified.ordered [\n  {rows}]',
                f'theorem bits{r} : rank{r}.bits = {bits:#x} := by decide +kernel']
        pieces.append((r,Segment(f'{name}r{r}','GraphJoin.'+name,f'{ns}.rank{r}',f'{ns}.bits{r}',bits)))
        reports += [f'#print axioms {ns}.rank{r}',f'#print axioms {ns}.bits{r}']
    return lines+['','end '+ns,'',*reports],pieces


def build(out):
    left=masks()
    seg={r:[] for r in left}
    outputs={}
    def add(entries):
        for r,p in entries:
            if p.mask & ~left[r]:
                raise ValueError(f'Overlap or non-open representative at {p.name}')
            left[r] ^= p.mask
            seg[r].append(p)
    add(main_index('GraphBatch','GraphBatch','batch'))
    if sum(n.bit_count() for n in left.values())!=3463-1367:
        raise ValueError('The new-case index changed')
    history=(HERE/'ci_history.txt').read_text().splitlines()
    history += [f'SignedPivot6_{k}' for k in (37,22,241,440,240,67,110,239,210,177,8)]
    if len(set(history))!=len(history) or len(history)!=1318:
        raise ValueError('Unexpected historical inventory')
    original=sorted(case(n) for n in history)
    def blocks(title,entries):
        for i in range(0,len(entries),88):
            name=f'{title}{i//88:02d}'
            outputs[name],parts=block(name,entries[i:i+88])
            add(parts)
    blocks('Earlier',original)
    new=[(r,k,f'Levine.ChartWalshData.StarBatch{r}_{k}',
          f'Levine.ChartWalshPrice.SignedPivot{r}_{k}.checked')
         for r,m in left.items() for k in range(m.bit_length()) if m>>k & 1]
    if len(new)!=778:raise ValueError('Unexpected remainder')
    blocks('New',new)
    if any(left.values()):raise ValueError('Uncovered bits')
    outputs['CIPartition']=emit_partition(seg)
    outputs['CIJoin']=emit_join(seg)
    if 'OfMissing' in '\n'.join(outputs['CIJoin']):raise ValueError('Unexpected residual input')
    dest=out/'GraphJoin'
    dest.mkdir(parents=True,exist_ok=True)
    for n in ('CIIndex.lean','CIBridge.lean'):
        if (HERE/'GraphJoin'/n).resolve()!=(dest/n).resolve():
            shutil.copyfile(HERE/'GraphJoin'/n,dest/n)
    for name,text in outputs.items():(dest/(name+'.lean')).write_text('\n'.join(text)+'\n')
    order=['CIIndex','CIPartition','CIBridge',*(n for n in outputs if n!='CIPartition')]
    (out/'order.txt').write_text(''.join(n+'\n' for n in order))
    (out/'missing.txt').write_text('')
    (out/'expected.txt').write_text(''.join(f'{r}/{k}\n' for r,k,m,t in new))
    print('Generated 1318 historical and 778 new chart references alongside 1367 in GraphBatch.')
    print('The final proof still requires every chart and the full Lean audit.')


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--out', type=Path,required=True)
    build(parser.parse_args().out)
