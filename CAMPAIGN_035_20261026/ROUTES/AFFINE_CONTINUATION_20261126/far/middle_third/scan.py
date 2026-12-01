"""Reprice every previously verified 1571/2500 leaf at 201/320."""
import argparse,json,sys,os
from fractions import Fraction as F
from pathlib import Path
sys.dont_write_bytecode=True
import model as m

ap=argparse.ArgumentParser();ap.add_argument('--work',type=Path,required=True);args=ap.parse_args()
m.setup(args.work)
path=m.HERE/'baseline.jsonl'
done={}
if path.exists():
    for line in path.read_bytes().splitlines():
        row=json.loads(line);done[row['row']]=row
ordered=sorted(enumerate(m.old),key=lambda v:(v[1]['l'],v[1]['r'],m.original[v[1]['key']][0],F(v[1]['p'])))
for ii,(i,row) in enumerate(ordered):
    k=row['key'];l,r,p,q=row['l'],row['r'],F(row['p']),F(row['q'])
    if i not in done:
        method,cert=m.previous(row)
        if cert is None:
            ub,method=m.analytic(l,p,q)
        else:
            try:
                ub=m.base.certify(m.make(k,l,r,p,q,method),cert)
            except (IndexError,AssertionError) as error:
                # A changed premise may change the support list. An incompatible
                # old vector supplies no bound on this leaf.
                print('Unusable old vector',i,k,repr(error),flush=True)
                ub=None
        rr=dict(row=i,key=k,l=l,r=r,p=str(p),q=str(q),method=method,upper=None if ub is None else str(ub),target=str(m.TARGET),pass_at_target=ub is not None and ub<=m.TARGET)
        if rr['pass_at_target']:
            m.persist(k,l,r,p,q,'previous',ub,source_index=i,previous_kind=method)
        with path.open('ab') as f:f.write(m.content(rr));f.flush();os.fsync(f.fileno())
        done[i]=rr
    if (ii+1)%20==0:
        print('retested',ii+1,'of 244; passed',sum(x['pass_at_target'] for x in done.values()),flush=True)
        m.snapshot()
assert set(done)==set(range(244))
s=m.snapshot();print('BASELINE',sum(x['pass_at_target'] for x in done.values()),244,'roots',s['fully_covered'],182,flush=True)
