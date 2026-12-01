"""Reprice the root worker's two selected, transferred halves before local import."""
import argparse
from fractions import Fraction as F
import json,gzip
from pathlib import Path
import sys
sys.dont_write_bytecode=True
import scope as s
m=s.m
PIN='e76a5aeb107d2dac04ffd4839c459b8f468caedf4bc45d7219132cb8feb55844'
def run(work):
    s.initialize(work)
    root=s.CONT/'western_root_396';data=(root/'selected.json').read_bytes();assert m.admin.sha(data)==PIN
    batch=json.loads(data);assert F(batch['target'])==m.T and batch['count']==len(batch['leaves'])==2
    proof=s.records();traces=[]
    for item in batch['leaves']:
        h=item['candidate'];l,r,p,q=h['l'],h['r'],F(h['p']),F(h['q'])
        assert m.admin.sha((root/item['source']).read_bytes())==item['source_sha']
        raw=(root/item['dual_path']).read_bytes();assert m.admin.sha(raw)==h['dual']
        dual=json.loads(gzip.decompress(raw))
        mat=s.matrix(396,l,r,p,q,h['method'],h['mode'],h['width'])
        u=s.hp.price(mat,dual,h['denominator']);assert u==F(h['upper'])<=m.T
        s.publish(proof,396,l,r,p,q,h['method'],h['mode'],h['width'],u,dual,h['denominator'])
        traces.append(dict(source=item['source'],source_sha=item['source_sha'],dual_sha=h['dual'],upper=str(u)))
    snap=s.snap(proof);assert snap['covered']==18 and not snap['gaps']
    m.admin.atomic(s.HERE/'imported_396.json',m.admin.jsonbytes(dict(selection_sha=PIN,receipts=traces)))
    print('Imported and exactly repriced 396, both halves. Coverage',snap['covered'],'/18',flush=True)
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--work',required=True,type=Path);a=ap.parse_args()
    run(a.work.resolve())
