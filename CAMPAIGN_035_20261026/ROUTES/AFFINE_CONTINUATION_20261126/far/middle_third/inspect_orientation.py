"""Identify which of the new oriented constraint families have nonzero prices."""
import argparse
from collections import Counter
from fractions import Fraction as F
import gzip,json,sys
from pathlib import Path
sys.dont_write_bytecode=True
import model as m


def check(work):
    m.setup(work)
    verified=json.loads((m.HERE/'verified.json').read_bytes())
    assert verified['complete']
    leaves=[x for x in verified['leaves'] if x.get('model')=='oriented']
    findings=[]
    for z in sorted(leaves,key=lambda x:(x['l'],x['r'],x['mode'],F(x['p']))):
        key,l,r,p,q=z['key'],z['l'],z['r'],F(z['p']),F(z['q'])
        parent=m.make(key,l,r,p,q,'extended',z['mode'],z['width'])
        data=(m.HERE/'duals'/z['dual']).read_bytes();assert m.digest(data)==z['dual_sha256']
        c=json.loads(gzip.decompress(data))
        limits=[len(parent[0]),parent[0].shape[1]-1,*[len(block) for block in parent[2]],len(parent[4][1])]
        assert len(c)==len(limits)
        removed=Counter()
        trimmed=[]
        for j,(part,n) in enumerate(zip(c,limits)):
            kept=[]
            for i,w in part:
                if i<n:kept.append([i,w]);continue
                assert w>=0 and j!=1
                label='global-complement' if j==0 else 'cross-gap-complement' if j==len(c)-1 else 'local-deficit'
                if w:removed[label]+=1
            trimmed.append(kept)
        upper=m.base.certify(parent,trimmed)
        findings.append(dict(key=key,l=l,r=r,p=str(p),q=str(q),receipt=z['receipt'],
                             new_prices=dict(removed),upper_without_orientation=str(upper),passes_without_orientation=upper<=m.TARGET))
    record=dict(input=m.digest((m.HERE/'verified.json').read_bytes()),examined=len(findings),
                removable=sum(x['passes_without_orientation'] for x in findings),
                active={k:sum(k in x['new_prices'] for x in findings) for k in ('local-deficit','global-complement','cross-gap-complement')},
                leaves=findings)
    m.put(m.HERE/'orientation-intake.json',m.content(record));print('Orientation checks',record['examined'],record['removable'],record['active'],flush=True)
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--work',type=Path,required=True);check(ap.parse_args().work)
