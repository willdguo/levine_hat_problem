"""Restartable serial rational replay for the stronger signed target."""
import argparse
import fcntl
from fractions import Fraction as F
from functools import lru_cache
import gzip
import hashlib
import json
import os
from pathlib import Path
import pickle
import subprocess
import sys
import time

HERE = Path(__file__).resolve().parent
PIN = '51b697fce5d26401c8dc0ab347434a75cc94a484'
SOURCE = 'research_checkpoints/levine_v2/affine_20261119/sources_by_packet/Levine_affine_upper_bound_v1/experiments'
PROFILES = '912d620962ce1577b918e0290ecdd1821c1b7fca708e3f28910c176c2e90d689'
ARCHIVES = {
    'r31_signed_middle_upper': '72ac7d2f14dc28349ab6a3879846e752742c0af9d319a8b1c3e54979f1c6c491',
    'r31_signed_upper_wing': '65e41ca37aff6b8bb42c07a7f685a7c2f91fd0faad8b0e1cc611c47d62b435a0',
}
TARGET = F(1571, 2500)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def atomic(path, data):
    temp = path.with_name(path.name + '.incomplete')
    with temp.open('wb') as stream:
        stream.write(data)
        stream.flush()
        os.fsync(stream.fileno())
    os.replace(temp, path)


def jsonbytes(obj):
    return (json.dumps(obj, sort_keys=True, separators=(',', ':'))+'\n').encode()


def log(*message):
    print(time.strftime('%Y-%m-%dT%H:%M:%SZ', time.gmtime()), *message, flush=True)


def verified_experiments(work):
    repo = subprocess.check_output(['git', 'rev-parse', '--show-toplevel'], cwd=HERE, text=True).strip()
    listing = subprocess.check_output(['git', '-C', repo, 'ls-tree', '-r', PIN, '--', SOURCE], text=True)
    ex = work/'tree'/SOURCE
    allowed = set()
    for line in listing.splitlines():
        prefix, name = line.split('\t', 1)
        path = work/'tree'/name
        data = path.read_bytes()
        assert hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest() == prefix.split()[2], name
        allowed.add(path)
    assert {p for p in ex.rglob('*') if p.is_file() and '__pycache__' not in p.parts} == allowed
    return ex


def run(args):
    assert __debug__
    for name in ('OMP_NUM_THREADS','OPENBLAS_NUM_THREADS','VECLIB_MAXIMUM_THREADS','HIGHS_THREADS'):
        os.environ[name] = '1'
    ex = verified_experiments(args.work)
    sys.path[:0] = [str(ex),str(HERE.parent)]
    sys.dont_write_bytecode = True
    import scipy
    import scipy.optimize
    from functools import partial
    # The single-threaded discovery choice cannot affect the exact acceptance test.
    scipy.optimize.linprog = partial(scipy.optimize.linprog, options={'threads': 1})
    import numpy as np
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    import r26_refined_dense as refined
    import matched_rows

    archive = args.archive
    compressed = (ex/(archive+'.json.gz')).read_bytes()
    assert sha(compressed) == ARCHIVES[archive]
    originals = json.loads(gzip.decompress(compressed))
    selected = []
    for key, value in originals.items():
        l, r, p, q = native.cover.rectangle(key)
        if l <= args.left and args.right <= r:
            selected.append((p, q, key))
    # Choose intervals covering every closed density in a common slab.
    cells = []
    x = F(1,2)
    while x < 1:
        options = [(q, p, key) for p,q,key in selected if p <= x < q]
        assert options, (args.left,args.right,x)
        q,p,key = max(options)
        cells.append((p,q,key))
        x = q
    cache_data = (args.work/'profiles.pkl').read_bytes()
    assert sha(cache_data) == PROFILES
    physical = pickle.loads(cache_data)
    raw, marks, outer, cond, asym = physical
    dest = HERE/f'{args.left}-{args.right}'
    dest.mkdir(exist_ok=True)
    ident = dict(target=str(TARGET), pin=PIN, archive=archive, archive_sha=ARCHIVES[archive],
                 profile_sha=PROFILES, runner_sha=sha(Path(__file__).read_bytes()),
                 rows_sha=sha((HERE.parent/'matched_rows.py').read_bytes()),
                 slab=[args.left,args.right], numpy=np.__version__, scipy=scipy.__version__)
    meta = dest/'inputs.json'
    meta_data = dict(**ident, keys=[k for p,q,k in cells])
    if meta.exists():
        assert json.loads(meta.read_bytes()) == meta_data
    else:
        atomic(meta,jsonbytes(meta_data))

    def ident_path(key,p,q):
        token=sha(jsonbytes([key,str(p),str(q)]))[:22]
        return dest/(token+'.json')

    def get(key,p,q):
        path = ident_path(key,p,q)
        if not path.exists(): return None
        row = json.loads(path.read_bytes())
        assert [row['key'],row['p'],row['q']]==[key,str(p),str(q)]
        assert row['inputs']==sha(meta.read_bytes()) and F(row['bound'])<=TARGET
        if 'dual_file' in row:
            assert sha((dest/row['dual_file']).read_bytes()) == row['dual_sha']
        return row

    def accept(key,p,q,kind,bound,cert=None):
        assert F(bound)<=TARGET
        path=ident_path(key,p,q)
        row=dict(key=key,p=str(p),q=str(q),method=kind,bound=str(bound),inputs=sha(meta.read_bytes()))
        if cert is not None:
            data=gzip.compress(jsonbytes(cert),mtime=0)
            cell=path.with_suffix('.dual.json.gz')
            atomic(cell,data);row.update(dual_file=cell.name,dual_sha=sha(data))
        atomic(path,jsonbytes(row))
        return row

    @lru_cache(maxsize=2)
    def context(l,r,detail,width):
        return refined.prepare(raw,marks,outer,cond,asym,F(l,10000),F(r,10000),width,detail)

    def matrix(key,p,q):
        l,r,_,_=native.cover.rectangle(key)
        (detail,width),node=originals[key]
        assert node[0]=='dual', (key,node[0])
        m,n=F(l,10000),F(r,10000)
        ctx=context(l,r,detail,F(width))
        return refined.matrix(refined.rows_at(ctx,outer,m,n,p,q,TARGET),m,n,p,q,TARGET)

    def check(key,p,q,*,optimize):
        stored=get(key,p,q)
        if stored and not args.fresh: return stored
        l,r,_,_=native.cover.rectangle(key)
        m,n=F(l,10000),F(r,10000)
        analytic=max(F(5,8),F(17,16)-(F(args.left,10000)+p)/4)
        if analytic<=TARGET: return accept(key,p,q,'paid',analytic)
        mat=matrix(key,p,q)
        cert=originals[key][1][1]
        try:
            u=base.certify(mat,cert)
        except (AssertionError,IndexError) as error:
            if (p,q)==native.cover.rectangle(key)[2:]: raise
            u=None
        if u is not None and u<=TARGET: return accept(key,p,q,'archive',u)
        if not optimize: return None
        detail=originals[key][0][0]
        if detail not in (32,33,34,35,36,40,41):
            expanded=mat; method='native-discovery'
        else:
            expanded=matched_rows.augment_native(mat,detail,m,n,p,q,TARGET)
            method='matched-discovery'
        if stored and stored['method']==method:
            candidate=json.loads(gzip.decompress((dest/stored['dual_file']).read_bytes()))
        else:
            log('Dual discovery',key,p,q,'original',str(u))
            candidate=base.discover(expanded)
        bound=base.certify(expanded,candidate)
        if bound<=TARGET:
            row=accept(key,p,q,method,bound,candidate)
            recovered=json.loads(gzip.decompress((dest/row['dual_file']).read_bytes()))
            assert base.certify(expanded,recovered)==bound
            return row
        log('Unresolved dual',key,p,q,bound)
        return None

    def snapshot():
        passed=[];pending=[]
        for p,q,k in cells:
            def visit(a,b,depth):
                row=get(k,a,b)
                if row: passed.append(row);return True
                if depth >= args.depth: return False
                mid=(a+b)/2
                left=visit(a,mid,depth+1);right=visit(mid,b,depth+1)
                return left and right
            if not visit(p,q,0): pending.append(k)
        summary=dict(total_original_cells=len(cells),completed_original_cells=len(cells)-len(pending),
                     incomplete_keys=pending,accepted_leaves=passed)
        atomic(dest/'progress.json',jsonbytes(summary))
        return pending

    if args.fresh:
        existing=json.loads((dest/'progress.json').read_bytes())
        for stored in existing['accepted_leaves']:
            key,p,q=stored['key'],F(stored['p']),F(stored['q'])
            if stored['method']=='paid':
                computed=max(F(5,8),F(17,16)-(F(args.left,10000)+p)/4)
            else:
                mat=matrix(key,p,q)
                if stored['method']=='archive':
                    cert=originals[key][1][1]
                else:
                    cert=json.loads(gzip.decompress((dest/stored['dual_file']).read_bytes()))
                    if stored['method']=='matched-discovery':
                        l,r,_,_=native.cover.rectangle(key)
                        mat=matched_rows.augment_native(mat,originals[key][0][0],F(l,10000),F(r,10000),p,q,TARGET)
                    else:
                        assert stored['method']=='native-discovery'
                computed=base.certify(mat,cert)
            assert computed==F(stored['bound']) and computed<=TARGET, key
        log('Fresh exact leaf replays',len(existing['accepted_leaves']))
        return

    # Accept every cheap analytic cell immediately. Order the rest by
    # native interval to reuse all physical subproblems across densities.
    for p,q,k in cells:
        if max(F(5,8),F(17,16)-(F(args.left,10000)+p)/4)<=TARGET:
            check(k,p,q,optimize=False)
    pending=snapshot();log('Initial coverage',len(cells)-len(pending),'/',len(cells))
    for p,q,k in sorted(cells,key=lambda c:(native.cover.rectangle(c[2])[:2],str(originals[c[2]][0]),c[0])):
        if k not in pending: continue
        row=check(k,p,q,optimize=False)
        pending=snapshot()
        log('Archive pass' if row else 'Needs repair',k,'covered',len(cells)-len(pending),'/',len(cells))
    def repair(k,p,q,depth):
        if get(k,p,q): return
        if depth<args.depth:
            mid=(p+q)/2
            both=[check(k,a,b,optimize=False) for a,b in ((p,mid),(mid,q))]
            if all(both): return
        row=check(k,p,q,optimize=True)
        if row or depth>=args.depth: return
        for a,b in ((p,mid),(mid,q)):repair(k,a,b,depth+1)
    for p,q,k in cells:
        if k in pending:
            repair(k,p,q,0)
            pending=snapshot()
            log('Repair phase',k,'covered',len(cells)-len(pending),'/',len(cells))
    pending=snapshot()
    log('Terminal coverage',len(cells)-len(pending),'/',len(cells))
    if not pending:
        summary=json.loads((dest/'progress.json').read_bytes())
        intervals=sorted((F(h['p']),F(h['q'])) for h in summary['accepted_leaves'])
        x=F(1,2)
        for lo,hi in intervals:
            assert lo<=x
            x=max(x,hi)
        assert x==1
        atomic(dest/'complete.json',jsonbytes(dict(inputs=sha(meta.read_bytes()),
                                                   proof=sha((dest/'progress.json').read_bytes()))))


if __name__=='__main__':
    ap=argparse.ArgumentParser()
    ap.add_argument('--work',type=Path,required=True)
    ap.add_argument('--left',type=int,default=8550);ap.add_argument('--right',type=int,default=8556)
    ap.add_argument('--archive',choices=ARCHIVES,default='r31_signed_middle_upper')
    ap.add_argument('--depth',type=int,default=2)
    ap.add_argument('--fresh',action='store_true')
    args=ap.parse_args()
    assert args.left<args.right and args.depth>=0
    with (HERE/'worker.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        run(args)
