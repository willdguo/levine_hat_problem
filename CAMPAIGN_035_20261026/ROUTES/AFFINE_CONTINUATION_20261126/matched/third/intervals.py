"""Direct search on larger or smaller closed parameter intervals at the third target.

All systems are rebuilt on the stated interval. Capped proposals are stripped
to the original raw-system indices before re-pricing and publication.
"""
import argparse,fcntl,gzip,json,os,sys,time
from collections import OrderedDict
from fractions import Fraction as F
from functools import lru_cache,partial
from pathlib import Path
import check as state
import bounded_discovery as caprows

HERE=state.HERE
TARGET=state.TARGET
FILES=HERE/'intervals'


def exact_gaps(box,proofs):
    l,r,a,b=box
    ends=sorted({l,r,*[v for p in proofs for v in p[:2] if l<v<r]})
    gaps=[]
    for x,y in zip(ends,ends[1:]):
        ranges=sorted((max(a,j),min(b,k)) for u,v,j,k in proofs if u<=x and y<=v and j<b and k>a)
        z=a
        for lo,hi in ranges:
            if z<lo:gaps.append((z,lo))
            z=max(z,hi)
        if z<b:gaps.append((z,b))
    out=[]
    for x,y in sorted(gaps):
        if out and x<=out[-1][1]:out[-1]=(out[-1][0],max(y,out[-1][1]))
        else:out.append((x,y))
    return out


def main(args):
    for name in ('OMP_NUM_THREADS','OPENBLAS_NUM_THREADS','HIGHS_THREADS','VECLIB_MAXIMUM_THREADS'):os.environ[name]='1'
    assert __debug__
    ex=state.proof.verified_experiments(args.work)
    sys.path[:0]=[str(ex),str(state.SIMPLEX),str(HERE.parent),str(state.ROUTE/'dual_search')]
    sys.dont_write_bytecode=True
    import numpy as np,pickle
    import scipy.optimize
    from scipy.sparse import block_diag,csr_matrix
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    import native_simplex
    import matched_rows,kernel_count_rows,lex_counts,raw_rooted
    for name,mod in [('matched_rows',matched_rows),('kernel_count_rows',kernel_count_rows),('lex_counts',lex_counts),('raw_rooted',raw_rooted)]:
        assert state.proof.sha(Path(mod.__file__).read_bytes())==state.ROWS[name][1]
    assert state.proof.sha(Path(native_simplex.__file__).read_bytes())==state.SIMPLEX_SHA
    assert state.proof.sha((state.SIMPLEX/'warm_lp.py').read_bytes())==state.WARM_SHA
    native_simplex.block_diag=lambda rows,**kw:block_diag([csr_matrix(x) for x in rows],**kw)
    prof=(args.work/'profiles.pkl').read_bytes();assert state.proof.sha(prof)==state.proof.PROFILES
    profiles=pickle.loads(prof)
    dataset=state.proof.sha((HERE/'inputs.json').read_bytes())
    driver=state.proof.sha(Path(__file__).read_bytes())
    physical=dict(inputs=dataset,rows={k:v[1] for k,v in state.ROWS.items()},target=str(TARGET),
                  discovery=driver,caps=state.proof.sha(Path(caprows.__file__).read_bytes()),
                  detail=40,width='1/250',band=[8500,8650],coefficient_grid=10000)
    FILES.mkdir(exist_ok=True);ip=FILES/'inputs.json'
    if not ip.exists():state.proof.atomic(ip,state.proof.jsonbytes(physical))
    assert json.loads(ip.read_bytes())==physical
    fp=state.proof.sha(ip.read_bytes())
    recdir=FILES/'receipts';dualdir=FILES/'duals';recdir.mkdir(exist_ok=True);dualdir.mkdir(exist_ok=True)
    coverage=[]
    donors=[]
    def box_of(v):
        l,r,p,q=v['box'];return l,r,F(p),F(q)
    for f in (HERE/'receipts').glob('*.json'):
        v=json.loads(f.read_bytes());assert v['inputs']==dataset
        if v['passed']:coverage.append(box_of(v))
    for f in recdir.glob('*.json'):
        v=json.loads(f.read_bytes());assert v['source']==fp
        if v['passed']:coverage.append(box_of(v))
        donors.append((box_of(v),dualdir/(v['dual_sha']+'.json.gz'),v['dual_sha']))
    for f in (HERE/'discovery-seeds').glob('*.json'):
        v=json.loads(f.read_bytes())
        assert v['inputs']==dataset
        donors.append((box_of(v),f.parent/(v['dual_sha']+'.json.gz'),v['dual_sha']))
    def ranges():
        missing=exact_gaps((8500,8650,F(1,2),F(1)),coverage)
        return [[str(a),str(b)] for a,b in missing]
    @lru_cache(maxsize=2)
    def ctx(l,r):
        return native.refined.prepare(*profiles,F(l,10000),F(r,10000),F(1,250),40)
    def matrix(box):
        l,r,p,q=box;m,n=F(l,10000),F(r,10000)
        parts=native.refined.rows_at(ctx(l,r),profiles[2],m,n,p,q,TARGET)
        tab=native.refined.matrix(parts,m,n,p,q,TARGET)
        tab=matched_rows.augment_native(tab,40,m,n,p,q,TARGET)
        tab=kernel_count_rows.augment_native(tab,p,q,m)
        tab=lex_counts.augment(tab,m,n,p,q)
        return raw_rooted.augment(tab,40,m,n,p,q)
    cache={}
    def visit(box):
        l,r,p,q=box
        assert 8500<=l<r<=8650 and F(1,2)<=p<q<=1
        if not exact_gaps(box,coverage):return
        enc=state.encode_box(box);label=state.proof.sha(state.proof.jsonbytes(enc))[:24]
        path=recdir/(label+'.json')
        if path.exists() and not args.retry:return
        state.proof.log('Test interval',*enc)
        tab=matrix(box);best=None
        def order(d):
            x,y,a,b=d[0]
            return (abs((x+y)-(l+r))/20000+float(abs((a+b)-(p+q))),abs((y-x)-(r-l)))
        for _,file,h in sorted(donors,key=order)[:8]:
            blob=file.read_bytes();assert state.proof.sha(blob)==h
            seed=json.loads(gzip.decompress(blob))
            if len(seed)!=len(tab[2])+3:continue
            try:v=base.certify(tab,seed)
            except (AssertionError,IndexError):continue
            if best is None or v<best[0]:best=(v,seed,dict(donor=h))
            if v<=TARGET:break
        if best is None or best[0]>TARGET:
            expanded=caprows.add(tab) if args.cap else tab
            upper,cert,diag=native_simplex.discover(expanded,cache)
            assert base.certify(expanded,cert)==upper
            if args.cap:
                cert=caprows.strip(tab,cert)
                u=base.certify(tab,cert);assert u<=upper
                diag['expanded_upper']=str(upper);upper=u
            if best is None or upper<best[0]:best=upper,cert,diag
            if len(cache)>16:cache.pop(next(iter(cache)))
        upper,cert,diag=best
        blob=gzip.compress(state.proof.jsonbytes(cert),mtime=0);h=state.proof.sha(blob)
        target=dualdir/(h+'.json.gz')
        if not target.exists():state.proof.atomic(target,blob)
        assert base.certify(tab,json.loads(gzip.decompress(target.read_bytes())))==upper
        v=dict(box=enc,source=fp,inputs=dataset,upper=str(upper),passed=upper<=TARGET,
               dual_sha=h,key='adaptive-detail40',attempt='coarse-full',method='raw-grid',diag=diag)
        state.proof.atomic(path,state.proof.jsonbytes(v))
        if upper<=TARGET:coverage.append(box)
        donors.append((box,target,h));state.proof.log('Pass' if upper<=TARGET else 'Open',*enc,upper,diag)

    if args.stage=='verify':
        for f in recdir.glob('*.json'):
            row=json.loads(f.read_bytes());box=box_of(row)
            blob=(dualdir/(row['dual_sha']+'.json.gz')).read_bytes();assert state.proof.sha(blob)==row['dual_sha']
            assert base.certify(matrix(box),json.loads(gzip.decompress(blob)))==F(row['upper'])
        return
    if args.box:
        l,r,p,q=args.box;visit((int(l),int(r),F(p),F(q)))
    elif args.plan:
        plan=json.loads(args.plan.read_bytes())
        for l,r,p,q in plan:visit((int(l),int(r),F(p),F(q)))
    else:
        # Broad upper-density cells have appreciable measured local slack.
        for l,r,p,q in (
            (8500,8650,'109/128','7/8'),(8500,8650,'7/8','57/64'),
            (8500,8650,'107/128','109/128'),(8500,8650,'5/8','41/64'),
            (8500,8575,'23/32','47/64'),(8575,8650,'23/32','47/64'),
        ):
            visit((l,r,F(p),F(q)))
    state.proof.log('Remaining density projection',ranges())


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('stage',choices=('search','verify'))
    ap.add_argument('--work',type=Path,required=True);ap.add_argument('--box',nargs=4);ap.add_argument('--plan',type=Path)
    ap.add_argument('--cap',action='store_true');ap.add_argument('--retry',action='store_true')
    args=ap.parse_args()
    with (HERE/'worker.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        main(args)
