"""Rescue and replay dense rectangles at S=1571/2500 using kernel-count rows.

Search one archive key with --key KEY, or all remaining keys with --all.
--master and --full-lp enable progressively more expensive proposals.
verify checks rescued duals. verify-union also replays accepted canonical
leaves and checks their closed rectangular union with the rescued leaves.
"""
import argparse
import fcntl
from fractions import Fraction as F
from functools import lru_cache, partial
import gzip
import json
import os
from pathlib import Path
import pickle
import sys

import run_slab as proof

HERE = Path(__file__).resolve().parent
ARC = 'r31_signed_middle_upper'
BAND = HERE/f'band-{ARC}-8500-8650'
DEST = HERE/'kernel-receipts-8500-8650'
TARGET = F(1571, 2500)
SOURCES = {
    'band': (HERE/'run_band.py', '6b8005bfb50804c36cd98a40be4d26b6015453f22145af36cba8f338e123e9b5'),
    'loader': (HERE/'run_slab.py', 'cd9a06a93caa7f82c95ddf699cb52a8736650178fc82881658a43409bd53f859'),
    'matched': (HERE.parent/'matched_rows.py', '2a2fb02b0edcbd683d58ec1b20c504d674f1bbe5c331bf289e097619241853d1'),
    'kernel': (HERE.parent/'kernel_count_rows.py', '769727da77df6efcaf658fe5c7fcdbd886032b210863c31b4a41153f30906b3f'),
    'lex': (HERE.parents[1]/'dual_search/lex_counts.py', '29121a04ab7e3b81105e38df1dba0c74a5a9a95c151fb5f98f20ae7818789bc1'),
    'lex_proof': (HERE.parents[1]/'dual_search/LEX_COUNTS.md', '9bcd0d3f69b87990a4ba7a1b09934e41260cd44c5e372f2a09b606ef146d5911'),
    'separable': (HERE.parents[1]/'far/middle_stronger/separable.py', 'e07c76c77ffa4580bc49d9cb46419149b3472d5558ba5816b27bc042a442663c'),
    'blend': (HERE.parents[1]/'dual_search/blend.py', '388be7b1145feef8d9bc373d844533323d2fb44724c487c2b0581e43033ffdaf'),
    'master': (HERE.parents[1]/'far/middle_stronger/master_prices.py', '36408931727fd921ed49e175d69a557b731f7920c600ce2637a701af8fc59ba2'),
}


def merge(intervals):
    """Union of closed intervals (overlapping or sharing an endpoint)."""
    out = []
    for lo, hi in sorted(intervals):
        if out and lo <= out[-1][1]:
            out[-1] = (out[-1][0], max(out[-1][1], hi))
        else:
            out.append((lo, hi))
    return out


class Coverage:
    def __init__(self, bounds):
        endpoints = sorted({8500, 8650} | {max(8500, min(8650, x))
                                           for l, r, _, _ in bounds for x in (l, r)})
        self.slabs = list(zip(endpoints, endpoints[1:]))
        self.covered = {s: [] for s in self.slabs}

    def add(self, box):
        l, r, p, q = box
        for s in self.slabs:
            if l <= s[0] and s[1] <= r:
                self.covered[s] = merge([*self.covered[s], (p, q)])

    def gaps(self, box):
        """Density intervals requiring coverage on at least one coefficient slab."""
        l, r, p, q = box
        missing = []
        for s in self.slabs:
            if s[0] >= r or s[1] <= l:
                continue
            cursor = p
            for a, b in self.covered[s]:
                if b <= cursor:
                    continue
                if a >= q:
                    break
                if a > cursor:
                    missing.append((cursor, a))
                cursor = max(cursor, b)
                if cursor >= q:
                    break
            if cursor < q:
                missing.append((cursor, q))
        return merge(missing)


def save(path, data):
    proof.atomic(path, data)
    fd = os.open(path.parent, os.O_RDONLY)
    try:
        os.fsync(fd)
    finally:
        os.close(fd)


def token(k, p, q):
    return proof.sha(proof.jsonbytes([k, str(p), str(q)]))[:24]


def dual_at(directory, item):
    name = item['dual']
    assert Path(name).name == name
    data = (directory/name).read_bytes()
    assert proof.sha(data) == item['dual_sha']
    return json.loads(gzip.decompress(data))


def run(args):
    assert __debug__ and TARGET == proof.TARGET
    for name in ('OMP_NUM_THREADS', 'OPENBLAS_NUM_THREADS', 'VECLIB_MAXIMUM_THREADS', 'HIGHS_THREADS'):
        os.environ[name] = '1'
    search = args.stage == 'search'
    for label, (path, pin) in SOURCES.items():
        if label in ('master','separable','blend') and (not search or label == 'master' and not args.master):
            continue
        assert proof.sha(path.read_bytes()) == pin, f'{label} source changed; review before repinning'
    experiments = proof.verified_experiments(args.work)
    sys.path[:0] = [str(experiments), str(HERE.parent), str(SOURCES['separable'][0].parent),
                    str(SOURCES['blend'][0].parent)]
    sys.dont_write_bytecode = True
    import scipy.optimize
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    import matched_rows
    import kernel_count_rows
    import lex_counts
    if search:
        import separable
        import blend
        # One discovery worker for both the peer mini-LPs and the large fallback.
        scipy.optimize.linprog = partial(scipy.optimize.linprog, options={'threads': 1})
        separable.linprog = blend.linprog = scipy.optimize.linprog
        if args.master:
            import master_prices

    canonical_data = (BAND/'inputs.json').read_bytes()
    origin = json.loads(canonical_data)
    canon_hash = proof.sha(canonical_data)
    assert (origin['archive'], origin['bounds'], origin['target'], origin['source'], origin['source_profiles']) == (
        ARC, [8500,8650], str(TARGET), proof.PIN, proof.PROFILES)
    assert origin['driver'] == SOURCES['band'][1] and origin['native_loader'] == SOURCES['loader'][1]
    assert origin['augment'] == SOURCES['matched'][1]
    archive = (experiments/(ARC+'.json.gz')).read_bytes()
    assert origin['archive_sha'] == proof.sha(archive) == proof.ARCHIVES[ARC]
    records = json.loads(gzip.decompress(archive))
    bounds = {k: native.cover.rectangle(k) for k in records}
    bounds = {k: b for k,b in bounds.items() if b[0] < 8650 and b[1] > 8500}
    assert len(bounds) == origin['count'] == 854
    assert proof.sha(proof.jsonbytes(sorted(bounds))) == origin['keys_sha']
    native.cover.check_cover(bounds.values(), TARGET, 8500, 8650, allow_overlaps=True)
    if args.key is not None and args.key not in bounds:
        raise ValueError(f'Unknown archive key: {args.key}')
    meta = dict(canonical=canon_hash, target=str(TARGET), pin=proof.PIN,
                archive=ARC, archived_sha=origin['archive_sha'], profiles=proof.PROFILES,
                driver=proof.sha(Path(__file__).read_bytes()),
                dependencies={k:v[1] for k,v in SOURCES.items()})
    encoded = proof.jsonbytes(meta)
    receipt_hash = proof.sha(encoded)
    if search:
        DEST.mkdir(exist_ok=True)
        (DEST/'attempts').mkdir(exist_ok=True)
        if not (DEST/'inputs.json').exists():save(DEST/'inputs.json', encoded)
    if (DEST/'inputs.json').exists():
        assert (DEST/'inputs.json').read_bytes() == encoded

    coverage = Coverage(bounds.values())
    accepted = []
    for directory, identity in ((BAND,canon_hash),(DEST,receipt_hash)):
        for path in directory.glob('*.json'):
            if len(path.stem) != 24 or any(ch not in '0123456789abcdef' for ch in path.stem):
                continue
            h=json.loads(path.read_bytes())
            k,p,q=h['key'],F(h['p']),F(h['q'])
            l,r,lo,hi=bounds[k]
            assert h['inputs']==identity and path.stem==token(k,p,q)
            assert lo<=p<q<=hi and F(h['upper'])<=TARGET
            assert h['method'] in (('paid','archive','native','matched') if directory==BAND else ('kernel',))
            if h['method'] in ('native','matched','kernel'):
                assert h['dual']==path.with_suffix('.dual.json.gz').name
                assert proof.sha((directory/h['dual']).read_bytes())==h['dual_sha']
            coverage.add((l,r,p,q))
            accepted.append((directory,path,h))

    def summary():
        pending=[k for k,b in bounds.items() if coverage.gaps(b)]
        return dict(inputs=receipt_hash, original_count=len(bounds), covered_originals=len(bounds)-len(pending),
                    canonical_leaves=sum(d==BAND for d,_,_ in accepted),
                    kernel_leaves=sum(d==DEST for d,_,_ in accepted), pending_keys=sorted(pending),
                    global_closed_cover=not coverage.gaps((8500,8650,F(1,2),F(1))))
    state=summary()
    proof.log('Coverage',state['covered_originals'],'/ 854; kernel leaves',state['kernel_leaves'])
    if args.stage=='status':
        if args.key:print('Remaining density intervals',coverage.gaps(bounds[args.key]))
        else:print('First unresolved archive key:',next(iter(state['pending_keys']),None))
        return

    profiles_data=(args.work/'profiles.pkl').read_bytes()
    assert proof.sha(profiles_data)==proof.PROFILES
    profiles=pickle.loads(profiles_data)
    @lru_cache(maxsize=2)
    def context(l,r,detail,width):
        return native.refined.prepare(*profiles,F(l,10000),F(r,10000),F(width),detail)

    def matrix(k,p,q,mode):
        l,r,_,_=bounds[k]
        m,n=F(l,10000), F(r,10000)
        detail,width=records[k][0]
        selected=native.refined.rows_at(context(l,r,detail,width),profiles[2],m,n,p,q,TARGET)
        mat=native.refined.matrix(selected,m,n,p,q,TARGET)
        if mode in ('matched','kernel'):
            mat=matched_rows.augment_native(mat,detail,m,n,p,q,TARGET)
        if mode=='kernel':
            mat=kernel_count_rows.augment_native(mat,p,q,m)
            mat=lex_counts.augment(mat,m,n,p,q)
        return mat

    if not search:
        audited=[]
        for directory,path,h in sorted(accepted,key=lambda item:(bounds[item[2]['key']][:2],item[2]['key'],F(item[2]['p']))):
            if args.stage=='verify' and directory!=DEST:continue
            k,p,q=h['key'],F(h['p']),F(h['q'])
            if args.key is not None and k!=args.key:continue
            if h['method']=='paid':
                upper=max(F(5,8), F(17,16)-(F(bounds[k][0],10000)+p)/4)
            else:
                cert=records[k][1][1] if h['method']=='archive' else dual_at(directory,h)
                upper=base.certify(matrix(k,p,q,h['method']),cert)
            assert upper==F(h['upper']) and upper<=TARGET, path
            audited.append((*bounds[k][:2],p,q))
        complete=False
        if args.stage=='verify-union' and args.key is None and state['global_closed_cover']:
            native.cover.check_cover(audited,TARGET,8500,8650,allow_overlaps=True)
            complete=True
        if args.require_complete and not complete:
            raise ValueError('Fresh replay has not established the entire closed band.')
        proof.log('Freshly replayed',len(audited),'accepted leaves. Full band verified:',complete)
        if complete:
            DEST.mkdir(exist_ok=True)
            if not (DEST/'inputs.json').exists():save(DEST/'inputs.json',encoded)
            manifest={str(p.relative_to(HERE)):proof.sha(p.read_bytes()) for d,p,h in accepted}
            save(DEST/'verified-union.json',proof.jsonbytes(dict(inputs=receipt_hash,receipts=manifest)))
        return

    mode=dict(master=args.master,rounds=args.rounds,radius=args.radius,full_lp=args.full_lp)
    mode_id=proof.sha(proof.jsonbytes(mode))[:12]
    def try_leaf(k,p,q):
        basename=token(k,p,q)
        attempt=DEST/'attempts'/f'{basename}-{mode_id}.json'
        previous=None
        if attempt.exists():
            previous=json.loads(attempt.read_bytes())
            assert (previous['inputs'],previous['key'],F(previous['p']),F(previous['q']),previous['mode'])==(
                receipt_hash,k,p,q,mode)
            if previous['finished'] and not args.retry:return False
        proof.log('Kernel and lex repair',k,p,q)
        aug=matrix(k,p,q,'kernel')
        seeds=[records[k][1][1]]
        donors=sorted((j for j in bounds if j!=k and records[j][0]==records[k][0]
                       and len(records[j][1][1])==len(seeds[0])),key=lambda j:(
                           abs(bounds[j][0]-bounds[k][0])+abs(bounds[j][1]-bounds[k][1]),
                           abs(bounds[j][2]+bounds[j][3]-p-q)))[:4]
        seeds.extend(records[j][1][1] for j in donors)
        for f in sorted(attempt.parent.glob(basename+'-*.json')):
            donor=json.loads(f.read_bytes())
            assert (donor['inputs'],donor['key'],F(donor['p']),F(donor['q']))==(receipt_hash,k,p,q)
            seeds.append(dual_at(attempt.parent,donor))
        for h in sorted((x for d,f,x in accepted if d==DEST and records[x['key']][0]==records[k][0]),
                        key=lambda x:abs(F(x['p'])+F(x['q'])-p-q))[:2]:
            seeds.append(dual_at(DEST,h))
        valid=[]
        for seed in seeds:
            try:bound=base.certify(aug,seed)
            except (AssertionError, IndexError):continue
            valid.append((bound,seed))
        if not valid:
            # A subdivided matrix may change the native group layout.
            empty=[[] for _ in range(len(aug[2])+3)]
            valid=[(base.certify(aug,empty),empty)]
        best,certificate=min(valid,key=lambda v:v[0])
        history=[]
        def candidate(label,proposal):
            nonlocal best,certificate
            if proposal is None:return
            upper,cert=proposal[:2]
            assert upper==base.certify(aug,cert)
            history.append([label,str(upper)])
            if upper<best:best,certificate=upper,cert
        if best>TARGET:
            candidate('separable',separable.search(aug,certificate,TARGET))
        if best>TARGET:
            candidate('blend',blend.search(aug,[certificate,*[s for _,s in valid]],TARGET))
        if best>TARGET:
            candidate('reprice',separable.search(aug,certificate,TARGET))
        def checkpoint(done):
            # A content-addressed dual lets the old attempt survive interruption
            # between publishing its successor's bytes and replacing its receipt.
            blob=gzip.compress(proof.jsonbytes(certificate),mtime=0)
            digest=proof.sha(blob)
            dual=attempt.parent/(digest+'.dual.json.gz')
            if not dual.exists():save(dual,blob)
            row=dict(inputs=receipt_hash,key=k,p=str(p),q=str(q),upper=str(best),mode=mode,
                     compared=history,finished=done,dual=dual.name,dual_sha=digest)
            save(attempt,proof.jsonbytes(row))
        if best>TARGET and (args.master or args.full_lp):checkpoint(False)
        if best>TARGET and args.master:
            cross_end=len(aug[4][1])
            candidate('master',master_prices.search(aug,certificate,TARGET,rounds=args.rounds,
                      radius=args.radius,options={'threads':1},extra_cross_ids=range(cross_end-36,cross_end,4)))
        if best>TARGET and args.full_lp:
            checkpoint(False)
            proof.log('Full global LP',k,p,q)
            cert=base.discover(aug)
            candidate('full', (base.certify(aug,cert),cert))
        if best>TARGET:
            checkpoint(True)
            proof.log('Open',k,p,q,'upper',best)
            return False
        path=DEST/(basename+'.json')
        blob=gzip.compress(proof.jsonbytes(certificate),mtime=0)
        dual=path.with_suffix('.dual.json.gz')
        save(dual,blob)
        row=dict(inputs=receipt_hash,key=k,p=str(p),q=str(q),method='kernel',upper=str(best),
                 mode=mode,compared=history,dual=dual.name,dual_sha=proof.sha(blob))
        assert base.certify(aug,dual_at(path.parent,row))==best
        save(path,proof.jsonbytes(row))
        coverage.add((*bounds[k][:2],p,q));accepted.append((DEST,path,row))
        save(DEST/'progress.json',proof.jsonbytes(summary()))
        proof.log('Verified',k,p,q,'upper',best)
        return True

    def visit(k,p,q,depth):
        for lo,hi in coverage.gaps((*bounds[k][:2],p,q)):
            if try_leaf(k,lo,hi):continue
            if depth<args.depth:
                mid=(lo+hi)/2
                visit(k,lo,mid,depth+1); visit(k,mid,hi,depth+1)

    pending=state['pending_keys']
    if args.key:pending=[args.key]
    elif not args.all:pending=pending[:1]
    for k in sorted(pending,key=lambda j:(bounds[j][:2],str(records[j][0]),bounds[j][2])):
        visit(k,*bounds[k][2:],0)
    status=summary()
    save(DEST/'progress.json',proof.jsonbytes(status))
    proof.log('Finished. Covered originals',status['covered_originals'],'/ 854; kernel leaves',status['kernel_leaves'])


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('stage',choices=('search','status','verify','verify-union'))
    parser.add_argument('--work',type=Path,required=True)
    target=parser.add_mutually_exclusive_group()
    target.add_argument('--key');target.add_argument('--all',action='store_true')
    parser.add_argument('--depth',type=int,default=0,help='Additional density bisections per remaining gap')
    parser.add_argument('--master',action='store_true')
    parser.add_argument('--rounds',type=int,default=16)
    parser.add_argument('--radius',type=float,default=0.002)
    parser.add_argument('--full-lp',action='store_true')
    parser.add_argument('--retry',action='store_true')
    parser.add_argument('--require-complete',action='store_true')
    args=parser.parse_args()
    if args.depth<0 or args.rounds<1 or not 0<args.radius<1:parser.error('Invalid depth, rounds or radius')
    if args.require_complete and (args.stage!='verify-union' or args.key):
        parser.error('--require-complete requires verify-union over the full band')
    if args.stage=='status':
        run(args)
    else:
        with (HERE/'worker.lock').open('a') as lock:
            fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
            run(args)
