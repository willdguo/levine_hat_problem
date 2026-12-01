"""Verify the exact proof covering the entire 0.8900 through 0.9120 wing."""
import argparse
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
import gzip
import json
from pathlib import Path
import sys

sys.dont_write_bytecode = True
import fine
import replay as run


def rows(path):
    return (json.loads(line) for line in path.read_bytes().splitlines())


def verify(work):
    np, refined, base, native, _, archive, profiles = fine.init(work)
    receipts = run.HERE / 'receipts.jsonl'
    additional = run.HERE / 'fine' / 'receipts.jsonl'
    grouped = {key: [] for key in archive}
    for record in rows(receipts):
        if record['kind'] not in ('paid','thin','native','fresh'):
            continue
        key = record['key']
        l,r,_,_ = native.cover.rectangle(key)
        grouped[key].append({**record,'l':l,'r':r,'fine':False})
    for record in rows(additional):
        if record['ok']:
            grouped[record['key']].append({**record,'kind':'refined','fine':True})

    chosen = {}
    for key, leaves in grouped.items():
        left,right,lo,hi = native.cover.rectangle(key)
        cuts = {left,right}
        for row in leaves:
            p,q = F(row['p']),F(row['q'])
            assert left<=row['l']<row['r']<=right and lo<=p<q<=hi
            assert F(row['upper'])<=run.T and row['target']==str(run.T)
            cuts.update((row['l'],row['r']))
        cuts=sorted(cuts)
        for l,r in zip(cuts,cuts[1:]):
            active = [row for row in leaves if row['l']<=l<r<=row['r']]
            cursor = lo
            while cursor<hi:
                options = [row for row in active if F(row['p'])<=cursor<F(row['q'])]
                assert options, ('density gap',key,l,r,cursor)
                take = max(options,key=lambda row:(F(row['q']),not row['fine'],row['kind']=='native'))
                chosen[run.digest(run.js(take))] = take
                cursor = F(take['q'])

    @lru_cache(maxsize=3)
    def context(l,r,mode,width):
        return refined.prepare(*profiles,F(l,10000),F(r,10000),F(width),mode)

    def paid_local(system,m,n):
        g,b,blocks,*rest = system
        paid = np.array([base.lower_integer(min(k*z+(4-k)*(1-z)/2-F(5,2) for z in (m,n))) for k in range(5)])
        augmented = []
        for block in blocks:
            row = np.zeros((1,block.shape[1]),dtype=np.int64)
            row[0,:5] = paid
            row[0,15:20] = -base.COEFFICIENT
            augmented.append(np.vstack((block,row)))
        return (g,b,augmented,*rest)

    ordered=sorted(chosen.values(),key=lambda row:(row['l'],row['r'],str(archive[row['key']][0]),F(row['p']),F(row['q'])))
    for i,row in enumerate(ordered):
        key, l, r = row['key'],row['l'],row['r']
        m,n,p,q=F(l,10000),F(r,10000),F(row['p']),F(row['q'])
        kind=row['kind']
        if kind=='paid':
            bound=max(F(5,8),F(17,16)-(m+p)/4)
        elif kind=='thin':
            bound=max(F(5,8),F(313,500)+(q-F(1,2))/4)
        else:
            (mode,width),node=archive[key]
            sys0=refined.matrix(refined.rows_at(context(l,r,mode,width),profiles[2],m,n,p,q,run.T),m,n,p,q,run.T)
            if kind=='native':
                cert=node[1]
            else:
                path=run.HERE / ('fine' if row['fine'] else '') / row['dual']
                compressed=path.read_bytes()
                assert run.digest(compressed)==row['sha256'],path
                cert=json.loads(gzip.decompress(compressed))
                sys0=paid_local(sys0,m,n)
                if row['fine']:
                    g,b,*rest=sys0
                    thin=np.zeros((1,g.shape[1]),dtype=np.int64)
                    for k in range(5):
                        thin[0,k]=base.lower_integer(-F(k,16))
                    thin[0,20]=base.COEFFICIENT
                    sys0=(np.vstack((g,thin)),np.r_[b,base.upper_integer(F(501,1000))],*rest)
                    model=row.get('model','thin-paid')
                    if model in ('matched-optimized','lex-matched'):
                        sys.path.insert(0,str(run.CONT/'matched'))
                        import matched_rows
                        sys0=matched_rows.augment_native(sys0,mode,m,n,p,q,run.T)
                    if model=='lex-matched':
                        sys.path.insert(0,str(run.CONT/'dual_search'))
                        import lex_counts
                        sys0=lex_counts.augment(sys0,m,n,p,q)
                    assert model in ('thin-paid','matched-optimized','lex-matched')
            bound=base.certify(sys0,cert)
        assert bound==F(row['upper']) and bound<=run.T,(row,bound)
        if i%25==0:
            print('Verified',i+1,'of',len(ordered),'exact leaves',flush=True)
    dependencies=[run.HERE/'verify_complete.py',run.HERE/'fine.py',run.HERE/'replay.py',run.HERE/'PROOF.md',
                  run.CONT/'wings'/'SPARSE_TRANSFER.md',run.CONT/'wings'/'replay_wings.py']
    if any(r.get('model') in ('matched-optimized','lex-matched') for r in ordered):
        dependencies.extend((run.CONT/'matched'/'matched_rows.py',run.CONT/'matched'/'CONDITIONAL_CUTS.md',run.CONT/'matched'/'PROOF.md'))
    if any(r.get('model')=='lex-matched' for r in ordered):
        dependencies.extend((run.CONT/'dual_search'/'lex_counts.py',run.CONT/'dual_search'/'LEX_COUNTS.md'))
    manifest=dict(pin=run.PIN,archive_sha256=run.ARCH,profiles_sha256=run.CACHE,target=str(run.T),
                  original_rectangles=182,domain=['89/100','114/125','1/2','1'],leaf_count=len(ordered),
                  methods=dict(Counter(r['kind'] for r in ordered)),max_upper=str(max(F(r['upper']) for r in ordered)),
                  dependencies={str(path.relative_to(run.CONT)):run.digest(path.read_bytes()) for path in dependencies},
                  receipts=[run.digest(receipts.read_bytes()),run.digest(additional.read_bytes())],leaves=ordered)
    run.dump(run.HERE/'verified-complete.json',run.js(manifest))
    print('Completed',len(archive),'original rectangles with',len(ordered),'exact leaves;',manifest['methods'],flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--work',required=True,type=Path)
    verify(ap.parse_args().work)
