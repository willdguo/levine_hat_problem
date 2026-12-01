"""Proof-only exact replay of the third central coefficient estimate."""
import argparse
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
import gzip
import hashlib
import importlib
import importlib.util
import json
from pathlib import Path
import pickle
import sys

HERE = Path(__file__).resolve().parent
ROUTE = HERE.parents[2]
TARGET = F(201, 320)
LIMIT = TARGET
CHECKPOINT_MANIFEST = '109e299149be35d64968617a02e2919507fc5816ee4d4ceb9f8685d8574754d0'
PROFILE_SHA = '912d620962ce1577b918e0290ecdd1821c1b7fca708e3f28910c176c2e90d689'
ARCHIVE = 'r31_signed_middle_upper'
ARCHIVE_SHA = '72ac7d2f14dc28349ab6a3879846e752742c0af9d319a8b1c3e54979f1c6c491'
PACKET_SHA = '24e6133ee15080f77693e94b3fbb3d03f1c6d3b01708bce739d3e7c048fd680b'
ROWS = {
    'matched_rows': ('matched/matched_rows.py', '2a2fb02b0edcbd683d58ec1b20c504d674f1bbe5c331bf289e097619241853d1'),
    'kernel_count_rows': ('matched/kernel_count_rows.py', '769727da77df6efcaf658fe5c7fcdbd886032b210863c31b4a41153f30906b3f'),
    'lex_counts': ('dual_search/lex_counts.py', '29121a04ab7e3b81105e38df1dba0c74a5a9a95c151fb5f98f20ae7818789bc1'),
    'raw_rooted': ('matched/raw_rooted.py', '8bacd24abb862a8ed5388ea3f4718178dbb3ccbf5ba491085b82b60887f62c35'),
    'unsigned_pay': ('matched/third/experimental/unsigned_pay.py', '13c4986f07c6ac6caece2acac3d856263196ea9eb172683a56b4dbf320ebebab'),
    'oriented_rows': ('far/middle_third/oriented_rows.py', 'b48f4ea8057d3f893fbcdccedfe1c126ba8bb015557d3289d539f7f4f1f5cb57'),
    'kernel_pair_charge': ('wings/third/kernel_pair_charge.py', '63cc57494488c92c40a79724d60e24d04141f09b19fc1ebd3fbbec40d5ad8a43'),
}
COUNTS = {'paid': 387, 'oriented': 152, 'raw-grid': 48, 'archive': 14, 'matched': 1}


def pinned(path, expected):
    data = Path(path).read_bytes()
    if hashlib.sha256(data).hexdigest() != expected:
        raise ValueError(f'SHA-256 mismatch for {path}')
    return data


def checkpoint_experiments(root):
    root = Path(root).resolve()
    manifest = json.loads(pinned(root/'SHA256SUMS.json', CHECKPOINT_MANIFEST))
    prefix = 'sources_by_packet/Levine_affine_upper_bound_v1/experiments/'
    experiments = root / prefix
    paths = {name: digest for name,digest in manifest.items() if name.startswith(prefix)}
    assert paths
    for name,digest in paths.items():
        pinned(root/name,digest)
    expected = {Path(name).relative_to(prefix).as_posix() for name in paths}
    actual = {p.relative_to(experiments).as_posix() for p in experiments.rglob('*')
              if p.is_file() and '__pycache__' not in p.parts}
    assert actual == expected
    return experiments


def oriented_local(system,detail,m,n,orient):
    import numpy as np
    from r26_conditional_verify import lower_integer
    g,b,blocks,tags,cross,aux=system
    assert detail in (40,41) and F(3,4)<=m<=n<=1
    width=blocks[0].shape[1]
    rows=[]
    for k in range(5):
        for col,cap in ((5+k,7-2*m),(10+k,(4-k)*(3-m)),(15+k,k*(1+3*n/2))):
            a=[F(0)]*width;a[col]=1;a[k]=-cap;rows.append(a)
        for weights in orient.joint_rays(k):
            a=[F(0)]*width;a[k]=-max(orient.joint_bound(k,weights,t) for t in (m,n))
            a[5+k],a[10+k],a[15+k]=weights;rows.append(a)
    raw=width-21
    assert raw>20
    for k in range(1,5):
        a=[F(0)]*width;a[15+k]=1;a[raw+k-1]=-2;a[k]=-2*k;rows.append(a)
    extra=np.asarray([[lower_integer(x) for x in row] for row in rows],dtype=g.dtype)
    return g,b,[np.vstack((a,extra)) for a in blocks],tags,cross,aux


def _replay(experiments, profiles=None, *, progress=None, row_paths=None, packet_path=None,
           geometry_only=False):
    """Check the entire closed band using an already verified native tree and optional profiles.

    The stated numerical premise is S>TARGET throughout; the bound established
    on each rectangle is max(TARGET, certified upper) <= LIMIT.
    """
    if not __debug__:raise RuntimeError('Assertions must be enabled')
    exp=Path(experiments).resolve()
    payload=HERE/'central_201_320.json.gz' if packet_path is None else Path(packet_path)
    obj=json.loads(gzip.decompress(pinned(payload,PACKET_SHA)))
    assert obj['format']==1 and F(obj['target'])==TARGET and F(obj['ceiling'])==LIMIT
    assert obj['source']=='51b697fce5d26401c8dc0ab347434a75cc94a484'
    assert obj['band']==[8500,8650] and obj['density']==['1/2','1'] and obj['inverse_grid']==10000
    assert obj['archive']==ARCHIVE and obj['archive_sha']==ARCHIVE_SHA
    archive=json.loads(gzip.decompress(pinned(exp/(ARCHIVE+'.json.gz'),ARCHIVE_SHA)))
    if row_paths is None:row_paths={k:ROUTE/path for k,(path,_) in ROWS.items()}
    assert set(row_paths)==set(ROWS)
    for name,path in row_paths.items():
        pinned(path,ROWS[name][1]);sys.path.insert(0,str(Path(path).resolve().parent))
    sys.path.insert(0,str(exp));sys.dont_write_bytecode=True
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    assert base.MULTIPLIER==2**22 and base.COEFFICIENT==2**25
    for mod in (native,base):assert Path(mod.__file__).read_bytes()==(exp/(mod.__name__+'.py')).read_bytes()
    supp={}
    # Several workers have similarly named supplementary modules. Select the
    # pinned file explicitly; restore the caller's module namespace on exit.
    for name,path in row_paths.items():
        spec=importlib.util.spec_from_file_location(name,str(path))
        module=importlib.util.module_from_spec(spec)
        sys.modules[name]=module
        spec.loader.exec_module(module)
        pinned(module.__file__,ROWS[name][1])
        supp[name]=module
    parts,duals=obj['parts'],obj['duals']
    assert len(parts)==39673 and len(duals)==201
    assert all(all(type(j) is int and j>=0 and type(v) is int for j,v in part) for part in parts)
    assert all(all(type(j) is int and 0<=j<len(parts) for j in c) for c in duals)
    work=[]
    for h in obj['leaves']:
        l,r,p,q=h['box'];p,q=F(p),F(q)
        x=h.get('key');method=h['method'];upper=F(h['upper'])
        assert type(l) is int and type(r) is int and l<r and F(1,2)<=p<q<=1
        assert method in COUNTS and h['bits'] in (22,30) and upper<=LIMIT
        if x is None:
            assert 8500<=l<r<=8650 and method in ('raw-grid','oriented')
            detail,width=40,'1/250'
        else:
            left,right,lo,hi=native.cover.rectangle(x)
            assert left<=l<r<=right and lo<=p<q<=hi and r>8500
            assert x in archive and archive[x][1][0]=='dual'
            detail,width=archive[x][0]
        idx=h.get('dual')
        if method=='paid':
            assert idx is None and x is not None
        elif idx is None:
            assert method=='archive' and x is not None and h['bits']==22
        else:
            assert type(idx) is int and 0<=idx<len(duals)
        work.append(((l,r,p,q),x,method,upper,idx,detail,width,h['bits']))
    counts=dict(Counter(s[2] for s in work));assert counts==COUNTS and len(work)==602
    native.cover.check_cover([s[0] for s in work],TARGET,8500,8650,allow_overlaps=True)
    if geometry_only:return dict(leaf_count=602,method_counts=counts,geometry_only=True)
    if profiles is None:
        import r26_dense_asymmetric as asymmetric
        raw,marks=base.global_lp.setup()
        profiles=(raw,marks,base.outer.profiles(),base.conditional.profiles(extended=True),asymmetric.profiles())
    assert len(profiles)==5
    @lru_cache(maxsize=2)
    def context(l,r,detail,width):
        return native.refined.prepare(*profiles,F(l,10000),F(r,10000),F(width),detail)
    worst=None;worst_numerical=None
    order=sorted(work,key=lambda v:(v[2]!='paid',v[0][:2],v[5],v[6],v[0][2],v[0][3]))
    for i,(box,key,method,saved,idx,detail,width,bits) in enumerate(order,1):
        l,r,p,q=box;m,n=F(l,10000),F(r,10000)
        if method=='paid':
            actual=max(F(5,8),F(17,16)-(m+p)/4)
        else:
            sel=native.refined.rows_at(context(l,r,detail,width),profiles[2],m,n,p,q,TARGET)
            mat=native.refined.matrix(sel,m,n,p,q,TARGET)
            if method in ('matched','kernel','raw-grid','oriented'):
                mat=supp['matched_rows'].augment_native(mat,detail,m,n,p,q,TARGET)
            if method in ('kernel','raw-grid','oriented'):
                mat=supp['kernel_count_rows'].augment_native(mat,p,q,m)
                mat=supp['lex_counts'].augment(mat,m,n,p,q)
            if method in ('raw-grid','oriented'):
                mat=supp['raw_rooted'].augment(mat,detail,m,n,p,q)
            if method=='oriented':
                mat=supp['unsigned_pay'].augment(mat,detail,m,n,p,q,TARGET)
                mat=supp['kernel_pair_charge'].augment(mat,detail,m,n,p,q)
                mat=oriented_local(mat,detail,m,n,supp['oriented_rows'])
            cert=archive[key][1][1] if idx is None else [parts[j] for j in duals[idx]]
            # The residual formula is homogeneous in the dual's common
            # denominator. Matrix coefficients stay on the 2**25 grid.
            saved_multiplier=base.MULTIPLIER
            try:
                base.MULTIPLIER=2**bits
                actual=base.certify(mat,cert)
            finally:
                base.MULTIPLIER=saved_multiplier
            worst_numerical=actual if worst_numerical is None else max(worst_numerical,actual)
        assert actual==saved and max(actual,TARGET)<=LIMIT,(box,method,actual,saved)
        worst=actual if worst is None else max(worst,actual)
        if progress and (i%50==0 or i==len(order)):progress(i,len(order))
    assert worst==F(22630553739727193,36028797018963968)
    return dict(leaf_count=len(work),max_native_upper=worst_numerical,max_local_upper=worst,
                signed_ceiling=max(TARGET,worst),method_counts=counts)


def replay(experiments,profiles=None,*,progress=None,row_paths=None,packet_path=None,geometry_only=False):
    saved={k:sys.modules.get(k) for k in ROWS}
    old_path=sys.path.copy()
    try:
        return _replay(experiments,profiles,progress=progress,row_paths=row_paths,
                       packet_path=packet_path,geometry_only=geometry_only)
    finally:
        sys.path[:]=old_path
        for k,v in saved.items():
            if v is None:sys.modules.pop(k,None)
            else:sys.modules[k]=v


if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--checkpoint',type=Path,required=True,help='Root of the published affine_20261119 checkpoint')
    ap.add_argument('--profiles',type=Path,help='Optional SHA-pinned baseline profiles pickle; rebuild if omitted')
    ap.add_argument('--geometry-only',action='store_true',help='Check the closed cover; skip numerical verification')
    args=ap.parse_args()
    if not __debug__:raise RuntimeError('Run with Python assertions enabled')
    ex=checkpoint_experiments(args.checkpoint)
    sys.path.insert(0,str(ex));sys.dont_write_bytecode=True
    profiles=None
    if args.profiles and not args.geometry_only:
        profiles=pickle.loads(pinned(args.profiles,PROFILE_SHA))
    outcome=replay(ex,profiles,geometry_only=args.geometry_only,
                   progress=lambda i,n:print(f'{i}/{n} exact comparisons checked',flush=True))
    if args.geometry_only:print('Closed cover only:',outcome)
    else:print('Verified entire dense coefficient band:',outcome)
