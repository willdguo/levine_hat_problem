"""Exact central-band replay for the November 26 affine estimate."""
import argparse
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
import gzip
import hashlib
import importlib
import json
from pathlib import Path
import pickle
import sys

HERE = Path(__file__).resolve().parent
ROUTE = HERE.parents[2]
TARGET = F(1571, 2500)
CHECKPOINT_MANIFEST = '109e299149be35d64968617a02e2919507fc5816ee4d4ceb9f8685d8574754d0'
PROFILE_SHA = '912d620962ce1577b918e0290ecdd1821c1b7fca708e3f28910c176c2e90d689'
ARCHIVE = 'r31_signed_middle_upper'
ARCHIVE_SHA = '72ac7d2f14dc28349ab6a3879846e752742c0af9d319a8b1c3e54979f1c6c491'
PACKET_SHA = '8ae3abee63ee98240b96440720b3a9c10088582a9462ba9931e4acffd2758692'
ROWS = {
    'matched_rows': ('matched/matched_rows.py', '2a2fb02b0edcbd683d58ec1b20c504d674f1bbe5c331bf289e097619241853d1'),
    'kernel_count_rows': ('matched/kernel_count_rows.py', '769727da77df6efcaf658fe5c7fcdbd886032b210863c31b4a41153f30906b3f'),
    'lex_counts': ('dual_search/lex_counts.py', '29121a04ab7e3b81105e38df1dba0c74a5a9a95c151fb5f98f20ae7818789bc1'),
    'raw_rooted': ('matched/raw_rooted.py', '8bacd24abb862a8ed5388ea3f4718178dbb3ccbf5ba491085b82b60887f62c35'),
}
COUNTS = {'paid':398,'archive':338,'matched':150,'kernel':11,'raw-grid':24}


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


def replay(experiments, profiles=None, *, progress=None, row_paths=None, packet_path=None,
           geometry_only=False):
    """Use an already-verified native experiments tree and optional verified profile tuple.

    row_paths overrides the four module paths in ROWS for a vendored bundle.
    progress, when given, is called as progress(completed_leaf_count,total).
    geometry_only checks payload, archive, domains and closed cover without pricing duals.
    """
    if not __debug__: raise RuntimeError('Run with Python assertions enabled')
    experiments = Path(experiments).resolve()
    packet_path = HERE/'central_6284.json.gz' if packet_path is None else Path(packet_path)
    packet = json.loads(gzip.decompress(pinned(packet_path,PACKET_SHA)))
    assert packet['format']==1 and F(packet['target'])==TARGET
    assert packet['archive']==ARCHIVE and packet['archive_sha']==ARCHIVE_SHA
    assert packet['coefficient_grid']==[8500,8650,10000] and packet['relative_density']==['1/2','1']
    records=json.loads(gzip.decompress(pinned(experiments/(ARCHIVE+'.json.gz'),ARCHIVE_SHA)))
    assert len(records)==1536
    if row_paths is None: row_paths={name:ROUTE/rel for name,(rel,_) in ROWS.items()}
    assert set(row_paths)==set(ROWS)
    row_paths={name:Path(path).resolve() for name,path in row_paths.items()}
    for name,path in row_paths.items():pinned(path,ROWS[name][1])
    for directory in {p.parent for p in row_paths.values()}:
        sys.path.insert(0,str(directory))
    sys.path.insert(0,str(experiments));sys.dont_write_bytecode=True
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    for module in (native,base):
        assert Path(module.__file__).read_bytes()==(experiments/(module.__name__+'.py')).read_bytes()
    supplements={name:importlib.import_module(name) for name in ROWS}
    for name,mod in supplements.items():pinned(mod.__file__,ROWS[name][1])
    parts=packet['parts'];duals=packet['duals']
    assert len(parts)==35614 and len(duals)==185
    for part in parts:
        assert all(type(i) is int and i>=0 and type(z) is int for i,z in part)
    assert all(type(i) is int and 0<=i<len(parts) for cert in duals for i in cert)
    work=[]
    for h in packet['leaves']:
        k=h['key'];method=h['method'];saved=F(h['upper'])
        l,r,p,q=h['box'];p,q=F(p),F(q)
        a,b,lo,hi=native.cover.rectangle(k)
        assert type(l) is int and type(r) is int
        assert a<=l<r<=b and lo<=p<q<=hi and saved<=TARGET
        assert k in records and records[k][1][0]=='dual' and method in COUNTS
        if method in ('matched','kernel','raw-grid'):
            assert type(h['dual']) is int and 0<=h['dual']<len(duals)
        else:assert 'dual' not in h
        work.append(((l,r,p,q),k,method,saved,h.get('dual')))
    counts=dict(Counter(method for _,_,method,_,_ in work))
    assert counts==COUNTS and len(work)==921
    native.cover.check_cover([box for box,*_ in work],TARGET,8500,8650,allow_overlaps=True)
    if geometry_only:
        return dict(leaf_count=len(work),method_counts=counts,geometry_only=True)
    if profiles is None:
        import r26_dense_asymmetric as asymmetric
        raw,marks=base.global_lp.setup()
        profiles=(raw,marks,base.outer.profiles(),base.conditional.profiles(extended=True),
                  asymmetric.profiles())
    assert len(profiles)==5
    @lru_cache(maxsize=2)
    def context(l,r,detail,width):
        return native.refined.prepare(*profiles,F(l,10000),F(r,10000),F(width),detail)
    worst=None;worst_native=None
    ordered=sorted(work,key=lambda h:(h[2]!='paid',h[0][:2],str(records[h[1]][0]),h[0][2],h[0][3]))
    for i,(box,k,method,saved,dual_id) in enumerate(ordered,1):
        l,r,p,q=box;m,n=F(l,10000),F(r,10000)
        if method=='paid':
            upper=max(F(5,8),F(17,16)-(m+p)/4)
        else:
            detail,width=records[k][0]
            selected=native.refined.rows_at(context(l,r,detail,width),profiles[2],m,n,p,q,TARGET)
            mat=native.refined.matrix(selected,m,n,p,q,TARGET)
            if method in ('matched','kernel','raw-grid'):
                mat=supplements['matched_rows'].augment_native(mat,detail,m,n,p,q,TARGET)
            if method in ('kernel','raw-grid'):
                mat=supplements['kernel_count_rows'].augment_native(mat,p,q,m)
                mat=supplements['lex_counts'].augment(mat,m,n,p,q)
            if method=='raw-grid':
                mat=supplements['raw_rooted'].augment(mat,detail,m,n,p,q)
            cert=records[k][1][1] if method=='archive' else [parts[j] for j in duals[dual_id]]
            upper=base.certify(mat,cert)
        assert upper==saved and upper<=TARGET,(k,box,upper,saved)
        worst=upper if worst is None else max(worst,upper)
        if method!='paid':worst_native=upper if worst_native is None else max(worst_native,upper)
        if progress and (i%50==0 or i==len(ordered)):progress(i,len(ordered))
    return dict(leaf_count=len(work),max_native_upper=worst_native,max_local_upper=worst,signed_ceiling=max(TARGET,worst),
                method_counts=counts)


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
