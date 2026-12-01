"""Publish a reproducible choice of proof leaves and their relative portable inputs."""
import argparse,json,subprocess
from fractions import Fraction as F
from pathlib import Path
import model as m


def select(work):
    m.setup(work)
    repo=Path(subprocess.check_output(['git','rev-parse','--show-toplevel'],cwd=m.HERE,text=True).strip())
    old=m.old_receipts();new=m.rich_receipts();parents_complete=0
    for k in m.bounds:parents_complete+=not bool(m.missing(*m.bounds[k],old[k]+new[k]))
    candidates=[(k,*rec) for k in m.bounds for rec in old[k]+new[k]]
    assert not m.missing(8650,8900,F(1,2),F(1),[rec[1:] for rec in candidates])
    selected=set();endpoints=sorted({x for k,a,b,*_ in candidates for x in (a,b)}|{8650,8900})
    for left,right in zip(endpoints,endpoints[1:]):
        eligible=[(i,rec) for i,rec in enumerate(candidates) if rec[1]<=left<right<=rec[2]]
        cursor=F(1,2)
        while cursor<1:
            possible=[(i,rec) for i,rec in eligible if rec[3]<=cursor<rec[4]]
            i,rec=max(possible,key=lambda v:(v[1][4],v[1][7]['method'] in ('thin','paid'),v[0] in selected,v[1][5:7]));selected.add(i);cursor=rec[4]
    chosen=[rec for i,rec in enumerate(candidates) if i in selected]
    m.native.cover.check_cover([(a,b,p,q) for k,a,b,p,q,src,fn,h in chosen],m.T,8650,8900,allow_overlaps=True)
    paths=set();leaves=[]
    for k,l,r,p,q,src,fn,h in sorted(chosen,key=lambda v:(v[1],v[2],m.archive[v[0]][0],v[3])):
        home=m.OLD if src=='old' else m.DATA;f=home/fn;paths.add(f)
        proof=dict(key=k,l=l,r=r,p=str(p),q=str(q),source=src,file=fn,receipt=str(f.relative_to(repo)),
                   sha256=m.common.sha(f.read_bytes()),method=h['method'],upper=h['upper'])
        if 'dual' in h:
            d=home/h['dual'];assert m.common.sha(d.read_bytes())==h['dual_sha'];paths.add(d)
            proof.update(dual=str(d.relative_to(repo)),dual_sha=h['dual_sha'])
        if 'mode' in h:proof.update(mode=h['mode'],width=h['width'])
        leaves.append(proof)
    summary=dict(target=str(m.T),identity=m.identity,closed_geometry=True,all_parents=parents_complete,original_count=590,leaves=leaves,
                 counts={x:sum(v['method']==x for v in leaves) for x in sorted({v['method'] for v in leaves})},
                 exact_replay_result='verified.json is produced independently after fresh pricing')
    output=m.HERE/'selected-06284.json';m.common.atomic(output,m.common.jsonbytes(summary))
    paths.update([m.HERE/name for name in ['verify.py','dependencies.py','model.py','count_rows.py','lex_rows.py','density_rows.py','tail_rows.py','raw_rows.py','budget_rows.py','optional_rows.py','inputs.json','selected-06284.json']])
    paths.update([m.V1.parent/'replay_wings.py',m.OLD/'inputs.json',m.MATCHED/'matched_rows.py',m.MATCHED/'stronger/run_slab.py'])
    proofpaths=[m.V1.parent/'SPARSE_TRANSFER.md',m.CONT/'dual_search/LEX_COUNTS.md',m.MATCHED/'KERNEL_COUNT_LAW.md',m.MATCHED/'CONDITIONAL_CUTS.md',m.MATCHED/'PROOF.md',m.CONT/'far/middle_stronger/PROOF.md',m.V1/'DENSITY_MOMENTS.md',m.V1/'MARK_TAILS.md',m.V1/'COMMON_BUDGET.md',m.V1/'RAW_MARKS.md']
    paths.update(proofpaths)
    inventory=[dict(path=str(f.relative_to(repo)),sha256=m.common.sha(f.read_bytes())) for f in sorted(paths)]
    m.common.atomic(m.HERE/'portable-inputs.json',m.common.jsonbytes(dict(pin=m.common.PIN,selection=m.common.sha(output.read_bytes()),files=inventory)))
    print('complete closed cover',len(leaves),summary['counts'],'fully covered original rectangles',parents_complete,'portable input files',len(inventory),flush=True)

if __name__=='__main__':
    assert __debug__;ap=argparse.ArgumentParser();ap.add_argument('--work',type=Path,required=True);a=ap.parse_args();select(a.work)
