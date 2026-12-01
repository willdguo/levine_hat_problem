"""Split coefficient and density rectangles; save the full raw-rooted proof dual."""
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

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent))
import kernel_repair as previous

proof = previous.proof
TARGET = previous.TARGET
SAVE = HERE / 'witnesses'
RAW = HERE.parents[1] / 'raw_rooted.py'
RAW_PROOF = HERE.parents[1] / 'RAW_ROOTED_DEFICITS.md'
PINS = {
    'prior_driver': (Path(previous.__file__), 'fb30b288de8fcda00e837c88f5dbe26feb40c596c3133acbb2b20fe4600a1e91'),
    'raw_rows': (RAW, '8bacd24abb862a8ed5388ea3f4718178dbb3ccbf5ba491085b82b60887f62c35'),
    'raw_proof': (RAW_PROOF, '06889c117696f6062cf6dfe6b4e07ac4ac1f1a65e77424cf62101417deb315ae'),
}


def bisect_grid(left, right, depth, integer=False):
    if not depth or (integer and right-left <= 1):
        return [(left, right)]
    mid = (left+right)//2 if integer else (left+right)/2
    return bisect_grid(left,mid,depth-1,integer) + bisect_grid(mid,right,depth-1,integer)


def compact_box(box):
    return [box[0], box[1], str(box[2]), str(box[3])]


def receipt_id(key, box):
    return proof.sha(proof.jsonbytes([key, compact_box(box)]))[:24]


def adapt_prices(seed, system):
    """Borrow prices when the new exact coefficient slab changes the mode count."""
    g, _, blocks = system[:3]
    old_local = seed[2:-1]
    def fit(records, length):
        return [[i,z] for i,z in records if 0 <= i < length]
    local = []
    for j, block in enumerate(blocks):
        old = old_local[(j*len(old_local))//len(blocks)] if old_local else []
        local.append(fit(old,len(block)))
    return [fit(seed[0],len(g)),fit(seed[1],g.shape[1]-1),*local,fit(seed[-1],len(system[4][1]))]


def run(args, hook=None):
    """During verification, an optional hook receives each fully replayed leaf."""
    assert __debug__
    for name in ('OMP_NUM_THREADS','OPENBLAS_NUM_THREADS','VECLIB_MAXIMUM_THREADS','HIGHS_THREADS'):
        os.environ[name] = '1'
    search = args.stage == 'search'
    for name,(path,pin) in {**previous.SOURCES,**PINS}.items():
        if name in ('master','blend','separable') and (not search or name=='master' and not args.master):
            continue
        assert proof.sha(path.read_bytes())==pin, name
    ex = proof.verified_experiments(args.work)
    sys.path[:0] = [str(ex),str(RAW.parent),str(previous.SOURCES['blend'][0].parent),
                    str(previous.SOURCES['separable'][0].parent)]
    sys.dont_write_bytecode = True
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    import matched_rows, kernel_count_rows, lex_counts, raw_rooted
    if search:
        import scipy.optimize, separable, blend
        scipy.optimize.linprog=partial(scipy.optimize.linprog,options={'threads':1})
        separable.linprog=blend.linprog=scipy.optimize.linprog
        if args.master:import master_prices

    canonical = (previous.BAND/'inputs.json').read_bytes()
    cm = json.loads(canonical); canon = proof.sha(canonical)
    assert cm['archive']==previous.ARC and cm['source']==proof.PIN and cm['target']==str(TARGET)
    assert cm['bounds']==[8500,8650] and cm['source_profiles']==proof.PROFILES
    for name,field in [('band','driver'),('loader','native_loader'),('matched','augment')]:
        assert cm[field]==previous.SOURCES[name][1]
    kernel = (previous.DEST/'inputs.json').read_bytes()
    km = json.loads(kernel); kid = proof.sha(kernel)
    assert km['canonical']==canon and km['target']==str(TARGET) and km['pin']==proof.PIN
    assert km['archive']==previous.ARC and km['profiles']==proof.PROFILES and km['driver']==PINS['prior_driver'][1]
    assert km['dependencies']=={k:v[1] for k,v in previous.SOURCES.items()}
    archive = (ex/(previous.ARC+'.json.gz')).read_bytes()
    assert proof.sha(archive)==proof.ARCHIVES[previous.ARC]==cm['archive_sha']==km['archived_sha']
    records = json.loads(gzip.decompress(archive))
    bounds = {k:native.cover.rectangle(k) for k in records}
    bounds = {k:v for k,v in bounds.items() if v[0]<8650 and v[1]>8500}
    assert len(bounds)==854 and proof.sha(proof.jsonbytes(sorted(bounds)))==cm['keys_sha']
    native.cover.check_cover(bounds.values(),TARGET,8500,8650,allow_overlaps=True)
    if args.key and args.key not in bounds:raise ValueError('Unknown archived rectangle')
    meta = dict(canonical=canon,kernel=kid,target=str(TARGET),sources={k:v[1] for k,v in PINS.items()},
                driver=proof.sha(Path(__file__).read_bytes()),band=[8500,8650],grid=10000)
    encoded=proof.jsonbytes(meta); rid=proof.sha(encoded)
    if search:
        SAVE.mkdir(exist_ok=True)
        (SAVE/'attempts').mkdir(exist_ok=True)
        if not (SAVE/'inputs.json').exists():previous.save(SAVE/'inputs.json',encoded)
    if (SAVE/'inputs.json').exists():assert (SAVE/'inputs.json').read_bytes()==encoded

    # Every integer coordinate is an allowed future split; constructing all
    # atomic slabs now prevents partial coefficient receipts from being lost.
    coverage=previous.Coverage((i,i+1,F(1,2),F(1)) for i in range(8500,8650))
    accepted=[]
    for directory,identity in ((previous.BAND,canon),(previous.DEST,kid),(SAVE,rid)):
        for path in directory.glob('*.json'):
            if len(path.stem)!=24 or any(ch not in '0123456789abcdef' for ch in path.stem):continue
            h=json.loads(path.read_bytes()); k=h['key']; l,r,p,q=bounds[k]
            if directory==SAVE:
                x,y,a,b=h['box']; box=x,y,F(a),F(b)
                assert isinstance(x,int) and isinstance(y,int) and l<=x<y<=r
                assert h['method']=='raw-grid' and path.stem==receipt_id(k,box)
            else:
                box=l,r,F(h['p']),F(h['q'])
                assert h['method'] in (('archive','native','matched','paid') if directory==previous.BAND else ('kernel',))
                assert path.stem==previous.token(k,box[2],box[3])
            assert p<=box[2]<box[3]<=q and h['inputs']==identity and F(h['upper'])<=TARGET
            if h['method'] not in ('paid','archive'):
                assert h['dual']==path.with_suffix('.dual.json.gz').name
                assert proof.sha((directory/h['dual']).read_bytes())==h['dual_sha']
            coverage.add(box);accepted.append((directory,path,h,box))

    def status():
        keys=[k for k,box in bounds.items() if coverage.gaps(box)]
        return dict(inputs=rid,unresolved_keys=sorted(keys),covered_originals=len(bounds)-len(keys),
                    raw_leaves=sum(d==SAVE for d,path,h,box in accepted),
                    full_band=not coverage.gaps((8500,8650,F(1,2),F(1))))
    state=status()
    proof.log('Combined coverage',state['covered_originals'],'/854; raw-grid leaves',state['raw_leaves'])
    if args.stage=='status':
        if args.key:print('Uncovered density projections',coverage.gaps(bounds[args.key]))
        return

    data=(args.work/'profiles.pkl').read_bytes();assert proof.sha(data)==proof.PROFILES
    profiles=pickle.loads(data)
    @lru_cache(maxsize=2)
    def context(l,r,detail,width):
        return native.refined.prepare(*profiles,F(l,10000),F(r,10000),F(width),detail)
    def matrix(k,box,method):
        l,r,p,q=box;m,n=F(l,10000),F(r,10000)
        detail,width=records[k][0]
        parts=native.refined.rows_at(context(l,r,detail,width),profiles[2],m,n,p,q,TARGET)
        system=native.refined.matrix(parts,m,n,p,q,TARGET)
        if method in ('matched','kernel','raw-grid'):
            system=matched_rows.augment_native(system,detail,m,n,p,q,TARGET)
        if method in ('kernel','raw-grid'):
            system=lex_counts.augment(kernel_count_rows.augment_native(system,p,q,m),m,n,p,q)
        if method=='raw-grid':system=raw_rooted.augment(system,detail,m,n,p,q)
        return system
    if not search:
        verified=[]
        for directory,path,h,box in sorted(accepted,key=lambda t:(t[3][:2],t[2]['key'],t[3][2])):
            if directory!=SAVE and args.stage=='verify':continue
            k=h['key']
            if args.key and args.key!=k:continue
            mat=cert=None
            if h['method']=='paid':v=max(F(5,8),F(17,16)-(F(box[0],10000)+box[2])/4)
            else:
                cert=records[k][1][1] if h['method']=='archive' else previous.dual_at(directory,h)
                mat=matrix(k,box,h['method'])
                v=base.certify(mat,cert)
            assert v==F(h['upper']) and v<=TARGET,path
            if hook is not None:
                hook.leaf(path,box=box,method=h['method'],bound=v,system=mat,
                          certificate=cert,native_certify=base.certify)
            verified.append(box)
        if args.stage=='verify-union' and args.key is None and state['full_band']:
            native.cover.check_cover(verified,TARGET,8500,8650,allow_overlaps=True)
            SAVE.mkdir(exist_ok=True)
            if not (SAVE/'inputs.json').exists():previous.save(SAVE/'inputs.json',encoded)
            manifests={str(path.relative_to(HERE.parent)):proof.sha(path.read_bytes()) for d,path,h,box in accepted}
            previous.save(SAVE/'verified-union.json',proof.jsonbytes(dict(inputs=rid,receipts=manifests)))
        elif args.require_complete:raise ValueError('The independently replayed full-band cover is incomplete.')
        proof.log('Freshly verified',len(verified),'leaves')
        return

    strategy=dict(master=args.master,rounds=args.rounds,radius=args.radius,full=args.full_lp)
    sid=proof.sha(proof.jsonbytes(strategy))[:12]
    def try_box(k,box):
        name=receipt_id(k,box); attempt=SAVE/'attempts'/f'{name}-{sid}.json'
        if attempt.exists() and not args.retry:
            h=json.loads(attempt.read_bytes())
            assert h['inputs']==rid and h['key']==k and h['box']==compact_box(box) and h['strategy']==strategy
            if h['finished']:return
        system=matrix(k,box,'raw-grid')
        donor_seeds=[records[k][1][1]]
        # Failed fully priced parents and immediate relatives are good linking
        # prices on a narrowed coefficient range even if the mode counts change.
        for basedir in (previous.DEST/'attempts',SAVE/'attempts'):
            neighboring=[]
            for f in basedir.glob('*.json'):
                h=json.loads(f.read_bytes())
                if h.get('key')!=k or 'dual' not in h:continue
                assert h['inputs']==(kid if basedir==previous.DEST/'attempts' else rid)
                neighboring.append((F(h['upper']),f.name,h))
            for _,_,h in sorted(neighboring,key=lambda row:row[:2])[:2]:
                donor_seeds.append(previous.dual_at(basedir,h))
        for directory,path,h,_ in (t for t in accepted if t[2]['key']==k and 'dual' in t[2]):
            donor_seeds.append(previous.dual_at(directory,h))
        keys=sorted((j for j in bounds if j!=k and records[j][0]==records[k][0]),key=lambda j:(
            abs(bounds[j][0]-box[0])+abs(bounds[j][1]-box[1]),
            abs(bounds[j][2]+bounds[j][3]-box[2]-box[3])))[:3]
        donor_seeds.extend(records[j][1][1] for j in keys)
        candidates=[adapt_prices(c,system) for c in donor_seeds]
        best,cert=min(((base.certify(system,s),s) for s in candidates),key=lambda row:row[0])
        def improve(result):
            nonlocal best,cert
            if result is not None:
                v,c=result[:2];assert v==base.certify(system,c)
                if v<best:best,cert=v,c
        def store(done):
            passed=best<=TARGET
            path=SAVE/(name+'.json') if passed else attempt
            blob=gzip.compress(proof.jsonbytes(cert),mtime=0);digest=proof.sha(blob)
            dual=path.with_suffix('.dual.json.gz') if passed else path.parent/(digest+'.dual.json.gz')
            if not dual.exists():previous.save(dual,blob)
            h=dict(inputs=rid,key=k,box=compact_box(box),method='raw-grid',upper=str(best),
                   strategy=strategy,finished=done,dual=dual.name,dual_sha=digest)
            assert base.certify(system,previous.dual_at(path.parent,h))==best
            previous.save(path,proof.jsonbytes(h))
            if passed:coverage.add(box);accepted.append((SAVE,path,h,box))
        if best>TARGET:improve(separable.search(system,cert,TARGET))
        if best>TARGET:improve(blend.search(system,[cert,*candidates],TARGET))
        if best>TARGET:improve(separable.search(system,cert,TARGET))
        if best>TARGET and args.master:
            store(False)
            end=len(system[4][1])
            improve(master_prices.search(system,cert,TARGET,rounds=args.rounds,radius=args.radius,
                options={'threads':1},extra_cross_ids=[*range(end-44,end-8,4),*range(end-8,end)]))
        if best>TARGET and args.full_lp:
            store(False); c=base.discover(system); improve((base.certify(system,c),c))
        store(True)
        proof.log('Verified' if best<=TARGET else 'Open',k,compact_box(box),best)
        previous.save(SAVE/'progress.json',proof.jsonbytes(status()))

    todo=state['unresolved_keys'] if args.all else [args.key]
    for k in sorted(todo,key=lambda j:(bounds[j][:2],bounds[j][2])):
        l,r,p,q=bounds[k]
        if not coverage.gaps((l,r,p,q)):continue
        if args.m_bounds:
            x,y=args.m_bounds
            if not l<=x<y<=r:raise ValueError('Coefficient selection outside archive key')
            l,r=x,y
        if args.p_bounds:
            a,b=args.p_bounds
            if not p<=a<b<=q:raise ValueError('Density selection outside archive key')
            p,q=a,b
        for x,y in bisect_grid(l,r,args.m_depth,True):
            for a,b in bisect_grid(p,q,args.p_depth):
                for lo,hi in coverage.gaps((x,y,a,b)):
                    try_box(k,(x,y,lo,hi))
    previous.save(SAVE/'progress.json',proof.jsonbytes(status()))


if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('stage',choices=('search','status','verify','verify-union'))
    ap.add_argument('--work',type=Path,required=True)
    group=ap.add_mutually_exclusive_group()
    group.add_argument('--key');group.add_argument('--all',action='store_true')
    ap.add_argument('--m-bounds',type=int,nargs=2,metavar=('L','R'))
    ap.add_argument('--p-bounds',type=F,nargs=2,metavar=('P','Q'))
    ap.add_argument('--m-depth',type=int,default=1);ap.add_argument('--p-depth',type=int,default=0)
    ap.add_argument('--master',action='store_true');ap.add_argument('--rounds',type=int,default=16)
    ap.add_argument('--radius',type=float,default=.002);ap.add_argument('--full-lp',action='store_true')
    ap.add_argument('--retry',action='store_true');ap.add_argument('--require-complete',action='store_true')
    args=ap.parse_args()
    if min(args.m_depth,args.p_depth)<0 or not 0<args.radius<1 or args.rounds<1:ap.error('Invalid search parameters')
    if args.stage=='search' and not (args.key or args.all):ap.error('Search requires --key or --all')
    if (args.m_bounds or args.p_bounds) and (not args.key or args.stage!='search'):ap.error('Bounds require single-key search')
    if args.require_complete and (args.key or args.stage!='verify-union'):ap.error('Full-band verification required')
    if args.stage=='status':run(args)
    else:
        with (HERE.parent/'worker.lock').open('a') as lock:
            fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
            run(args)
