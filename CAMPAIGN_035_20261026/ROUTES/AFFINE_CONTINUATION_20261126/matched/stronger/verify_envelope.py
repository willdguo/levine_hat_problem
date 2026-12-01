"""Freeze or freshly verify the provisional dense upper envelope, including near misses."""
import argparse
from contextlib import nullcontext
from fractions import Fraction as F
import fcntl
from functools import lru_cache
import gzip
import io
import json
import os
from pathlib import Path, PurePosixPath
import pickle
import sys
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED, ZIP_STORED

import kernel_repair as kernel
from raw_grid import rescue as raw

HERE=Path(__file__).resolve().parent
proof=kernel.proof
T=kernel.TARGET
ROOTS={
    kernel.BAND.relative_to(HERE).as_posix():'base',
    kernel.DEST.relative_to(HERE).as_posix():'kernel',
    raw.SAVE.relative_to(HERE).as_posix():'raw',
}
SELECTOR_SHA='06442be38e174e157ed6ebec965140b425a4ddefa30881c5eafe5961fc0705bd'


def unpack_box(spec):
    l,r,p,q=spec
    assert type(l) is int and type(r) is int and l<r
    p,q=F(p),F(q)
    assert F(1,2)<=p<q<=1
    return l,r,p,q


def key_box(key):
    l,r,a,b,c,*d=map(int,key.split('/'))
    assert len(d)<=1
    bounds=unpack_box((l,r,str(F(a,b)),str(F(c,d[0] if d else 1))))
    assert key=='/'.join(map(str,bounds))
    return bounds


def collect(load):
    """Read a self-consistent snapshot. SHA mismatches stop before publication."""
    files={}
    def read(name):
        if name not in files:files[name]=load(name)
        return files[name]
    payload=read('provisional-envelope.json')
    env=json.loads(payload)
    assert F(env['conditional_score_premise'])==T and env['coefficient_band']==[8500,8650]
    assert list(map(F,env['density']))==[F(1,2),F(1)]
    rows=[]
    seen=set()
    for item in env['witnesses']:
        rel=PurePosixPath(item['receipt'])
        assert rel.as_posix()==item['receipt'] and not rel.is_absolute() and '..' not in rel.parts
        root=rel.parent.parent if rel.parent.name=='attempts' else rel.parent
        tag=ROOTS[root.as_posix()]
        assert rel not in seen
        seen.add(rel)
        source=read(rel.as_posix());assert proof.sha(source)==item['sha'],rel
        row=json.loads(source)
        manifest=read(str(root/'inputs.json'))
        assert row['inputs']==proof.sha(manifest),rel
        k=row['key']; l,r,lo,hi=key_box(k)
        box=unpack_box(row['box'] if tag=='raw' else [l,r,row['p'],row['q']])
        assert l<=box[0]<box[1]<=r and lo<=box[2]<box[3]<=hi
        assert box==unpack_box(item['box'])
        if 'upper' in row:
            upper=F(row['upper'])
            method=row.get('method',tag)
        else:
            assert tag=='base' and rel.parent.name=='attempts'
            upper=F(row['original_upper']);method='archive'
        assert method==item['method'] and method in {
            'base':{'archive','native','matched','paid'},'kernel':{'kernel'},'raw':{'raw-grid'}
        }[tag],rel
        if method in ('native','matched','kernel','raw-grid'):
            name=row['dual']
            assert PurePosixPath(name).name==name
            dual_name=(rel.parent/name).as_posix()
            assert proof.sha(read(dual_name))==row['dual_sha']
        else:
            assert 'dual' not in row
            dual_name=None
        assert F(item['ceiling'])==max(T,upper)
        rows.append((rel.as_posix(),k,box,method,upper,dual_name))
    assert len(rows)==env['witness_count']>0
    maximum=max(max(T,u) for _,_,_,_,u,_ in rows)
    assert F(env['signed_ceiling'])==maximum and F(env['probability_ceiling'])==(5+maximum)/16
    # Cross-link every used evidence root, including roots referenced only by another manifest.
    canonical=json.loads(read(f'{kernel.BAND.name}/inputs.json'))
    assert canonical['archive']==kernel.ARC and canonical['source']==proof.PIN and canonical['target']==str(T)
    assert canonical['bounds']==[8500,8650] and canonical['source_profiles']==proof.PROFILES
    assert canonical['archive_sha']==proof.ARCHIVES[kernel.ARC]
    for name,field in [('band','driver'),('loader','native_loader'),('matched','augment')]:
        assert canonical[field]==kernel.SOURCES[name][1]
    if any(m in ('kernel','raw-grid') for _,_,_,m,_,_ in rows):
        kmeta=json.loads(read(f'{kernel.DEST.name}/inputs.json'))
        assert kmeta['canonical']==proof.sha(read(f'{kernel.BAND.name}/inputs.json'))
        assert kmeta['pin']==proof.PIN and kmeta['profiles']==proof.PROFILES and kmeta['target']==str(T)
        assert kmeta['archive']==kernel.ARC and kmeta['archived_sha']==canonical['archive_sha']
        assert kmeta['driver']==raw.PINS['prior_driver'][1] and kmeta['dependencies']=={k:v[1] for k,v in kernel.SOURCES.items()}
    if any(m=='raw-grid' for _,_,_,m,_,_ in rows):
        rmeta=json.loads(read('raw_grid/witnesses/inputs.json'))
        assert rmeta['canonical']==proof.sha(read(f'{kernel.BAND.name}/inputs.json'))
        assert rmeta['kernel']==proof.sha(read(f'{kernel.DEST.name}/inputs.json'))
        assert rmeta['target']==str(T) and rmeta['band']==[8500,8650] and rmeta['grid']==10000
        assert rmeta['sources']=={k:v[1] for k,v in raw.PINS.items()}
        assert rmeta['driver']==proof.sha(Path(raw.__file__).read_bytes())
    return files,env,rows


def geometry(env,rows,check_cover):
    boxes=[box for _,_,box,_,_,_ in rows]
    check_cover(boxes,T,8500,8650,allow_overlaps=True)
    maximum=F(env['signed_ceiling'])
    by_name={rel:(box,max(T,u)) for rel,_,box,_,u,_ in rows}
    lower=[box for box,u in by_name.values() if u<maximum]
    critical=[]
    for a,b,c,d,rel in env['critical_elementary_cells']:
        x,y,p,q=unpack_box([a,b,c,d])
        (l,r,lo,hi),u=by_name[rel]
        assert 8500<=x<y<=8650 and l<=x<y<=r and lo<=p<q<=hi and maximum==u
        assert all(max(x,l)>=min(y,r) or max(p,lo)>=min(q,hi) for l,r,lo,hi in lower)
        critical.append((x,y,p,q))
    assert critical
    check_cover([*lower,*critical],T,8500,8650,allow_overlaps=True)


def freeze(files):
    envelope_hash=proof.sha(files['provisional-envelope.json'])
    output=HERE/'envelopes'/f'{envelope_hash}.zip'
    buf=io.BytesIO()
    with ZipFile(buf,'w') as zf:
        for name,data in sorted(files.items()):
            entry=ZipInfo(name,date_time=(1980,1,1,0,0,0))
            entry.compress_type=ZIP_STORED if name.endswith('.gz') else ZIP_DEFLATED
            zf.writestr(entry,data)
    packed=buf.getvalue()
    output.parent.mkdir(exist_ok=True)
    if output.exists():assert output.read_bytes()==packed
    else:kernel.save(output,packed)
    print('Frozen inputs only:',output,'bundle SHA-256',proof.sha(packed),flush=True)


def run(args):
    assert __debug__
    if proof.sha((HERE/'near_envelope.py').read_bytes())!=SELECTOR_SHA:
        raise ValueError('Envelope-selection source changed; review before repinning.')
    for label,(path,pin) in {**kernel.SOURCES,**raw.PINS}.items():
        if label not in ('master','separable','blend'):
            assert proof.sha(path.read_bytes())==pin,label
    archive=ZipFile(args.bundle) if args.bundle else nullcontext()
    with archive as data:
        load=data.read if data is not None else lambda path:(HERE/path).read_bytes()
        files,env,rows=collect(load)
        if data is not None:
            assert len(data.namelist())==len(set(data.namelist())) and set(data.namelist())==set(files)
            assert args.bundle.stem==proof.sha(files['provisional-envelope.json'])
    if args.action=='freeze':freeze(files);return

    for name in ('OMP_NUM_THREADS','OPENBLAS_NUM_THREADS','VECLIB_MAXIMUM_THREADS','HIGHS_THREADS'):
        os.environ[name]='1'
    ex=proof.verified_experiments(args.work)
    sys.path[:0]=[str(ex),str(raw.RAW.parent),str(kernel.SOURCES['lex'][0].parent)]
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    import matched_rows, kernel_count_rows, lex_counts, raw_rooted
    geometry(env,rows,native.cover.check_cover)
    arc=(ex/(kernel.ARC+'.json.gz')).read_bytes()
    assert proof.sha(arc)==proof.ARCHIVES[kernel.ARC];records=json.loads(gzip.decompress(arc))
    available={k for k in records if (lambda v:v[0]<8650 and v[1]>8500)(native.cover.rectangle(k))}
    manifest=json.loads(files[f'{kernel.BAND.name}/inputs.json'])
    assert len(available)==manifest['count']==854
    assert proof.sha(proof.jsonbytes(sorted(available)))==manifest['keys_sha']
    assert all(k in available and key_box(k)==native.cover.rectangle(k) for _,k,_,_,_,_ in rows)
    pd=(args.work/'profiles.pkl').read_bytes();assert proof.sha(pd)==proof.PROFILES;profiles=pickle.loads(pd)
    @lru_cache(maxsize=2)
    def context(l,r,detail,width):
        return native.refined.prepare(*profiles,F(l,10000),F(r,10000),F(width),detail)
    replayed=[]
    for rel,k,box,method,saved,dual in sorted(rows,key=lambda row:(row[3]!='paid',row[2][:2],str(records[row[1]][0]),row[2][2])):
        l,r,p,q=box;m,n=F(l,10000),F(r,10000)
        if method=='paid':upper=max(F(5,8),F(17,16)-(m+p)/4)
        else:
            detail,width=records[k][0]
            parts=native.refined.rows_at(context(l,r,detail,width),profiles[2],m,n,p,q,T)
            mat=native.refined.matrix(parts,m,n,p,q,T)
            if method in ('matched','kernel','raw-grid'):
                mat=matched_rows.augment_native(mat,detail,m,n,p,q,T)
            if method in ('kernel','raw-grid'):
                mat=lex_counts.augment(kernel_count_rows.augment_native(mat,p,q,m),m,n,p,q)
            if method=='raw-grid':mat=raw_rooted.augment(mat,detail,m,n,p,q)
            if method=='archive':
                assert records[k][1][0]=='dual'
                cert=records[k][1][1]
            else:cert=json.loads(gzip.decompress(files[dual]))
            upper=base.certify(mat,cert)
        assert upper==saved,(rel,upper,saved)
        replayed.append(max(T,upper))
        if len(replayed)%50==0:proof.log('Fresh envelope witnesses',len(replayed),'/',len(rows))
    assert max(replayed)==F(env['signed_ceiling'])
    result=dict(envelope_sha=proof.sha(files['provisional-envelope.json']),verifier_sha=proof.sha(Path(__file__).read_bytes()),
                source_git=proof.PIN,archive_sha=proof.ARCHIVES[kernel.ARC],profiles_sha=proof.PROFILES,
                witness_count=len(replayed),signed_ceiling=str(max(replayed)),probability_ceiling=env['probability_ceiling'],
                domain=dict(dense_coefficient_grid=[8500,8650],density=['1/2','1']),premise=str(T))
    dest=HERE/'envelopes';dest.mkdir(exist_ok=True)
    kernel.save(dest/(result['envelope_sha']+'.verified.json'),proof.jsonbytes(result))
    proof.log('Replayed all witnesses and verified the closed dense-band envelope.',result['signed_ceiling'])


if __name__=='__main__':
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('action',choices=('freeze','verify'))
    ap.add_argument('--bundle',type=Path);ap.add_argument('--work',type=Path)
    args=ap.parse_args()
    if args.action=='verify' and args.work is None:ap.error('Verification needs the pinned native --work directory')
    if args.action=='freeze' and args.bundle is not None:ap.error('Freeze reads the current provisional-envelope.json')
    if args.action=='verify':
        with (HERE/'worker.lock').open('a') as lock:
            fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
            run(args)
    else:run(args)
