"""Merge exact Linux cache hits into a fresh, shared Levine package without expanding their source trees."""
from pathlib import Path
import hashlib, json, re, shutil, subprocess, sys, tarfile
HERE=Path(__file__).resolve().parent
LIB=Path('.lake/build/lib/lean')
STATE=Path('.lake/ci-receipts')
NAME=r'Levine(?:\.[A-Za-z0-9_]+)+'
HEX=r'[a-f0-9]{64}'
def require(ok,msg):
    if not ok:raise ValueError(msg)
def inside(p):
    # Prevent a symlink or parent traversal from redirecting a project write.
    root=Path.cwd().resolve()
    require(not p.is_absolute() and '..' not in p.parts and p.resolve()==root/p,'Path outside the project or through a link: '+str(p))
    return p
def digest(file):
    with file.open('rb') as stream:return hashlib.file_digest(stream,'sha256').hexdigest()
def sha(data):return hashlib.sha256(data).hexdigest()
def jhash(obj):return sha(json.dumps(obj).encode())
def obj(m,ext='.olean'):return LIB / Path(*m.split('.')).with_suffix(ext)
def checkname(s):
    require(re.fullmatch(r'[A-Za-z0-9._/-]+',s) and not s.startswith('/') and
            '..' not in Path(s).parts and str(Path(s))==s,'Bad archive path '+repr(s))
def sums(raw):
    result={}
    for line in raw.decode().splitlines():
        h,n=line.split('  ',1)
        checkname(n)
        require(n not in result and re.fullmatch(HEX,h),f'Bad or duplicate checksum for {n}')
        result[n]=h
    require(result,'Empty checksum inventory')
    return result
def canon(hashes):
    return sha(''.join(f'{v}  {k}\n' for k,v in sorted(hashes.items())).encode())
def module(rel):
    m=rel.rsplit('.',1)[0].replace('/','.')
    require(re.fullmatch(NAME,m) and rel==m.replace('.','/')+'.olean','Invalid module path '+rel)
    return m
def object_checks(row,inventory,meta,files,objs,stamps,tool):
    kind,sh=row['kind'],row['shard']
    if kind=='grid':
        if 'grid_manifest' in row:
            require(sha(meta['.lake/grid/manifest.json'])==row['grid_manifest'],'Unexpected recovery grid manifest')
        cfg=json.loads(meta['.lake/grid/manifest.json'])
        rank=row.get('rank',6)
        require(type(rank) is int and rank in (4,5,6) and cfg.get('rank',6)==rank,'Wrong rank in grid manifest')
        jobs=cfg['jobs']; root=f'Levine.ChartWalshData.StarBatch{rank}_{sh}'
        require(cfg['key']==sh and cfg['root']==root and root in jobs and set(objs)<=jobs.keys(),
                'Unexpected grid identity or object')
        require(stamps.keys()==objs.keys(),'Missing grid receipt or object')
        deps=set(d for j in jobs.values() for d in j['imports'] if d not in jobs)
        pending=list(deps); local={}
        while pending:
            m=pending.pop()
            if m in local:continue
            require(m in inventory['graph'],'Unpinned grid support '+m)
            local[m],parents=inventory['graph'][m];pending.extend(parents)
        identity=[sha(meta['.lake/grid/manifest.json']),tool,sorted(local.items()),[]]
        context=jhash(identity+[inventory['config'][f] for f in ('lean-toolchain','lakefile.toml','lake-manifest.json')])
        memo=inside(STATE/f'grid-{rank}-{sh}.json')
        seen=json.loads(memo.read_text()) if memo.exists() else {}
        require(seen.get('context',context)==context,'Different manifests in grid windows')
        found=seen.get('objects',{})
        for m in objs:
            require(m not in found and stamps[m]['output']==objs[m],f'Grid digest mismatch or overlap {m}')
            found[m]=objs[m]
        ordered=set()
        for m,j in jobs.items():
            require(m==root or re.fullmatch(re.escape(root)+r'Parts\.Part\d+',m) or
                    re.fullmatch(rf'Levine\.FixedSpaces\.Batch{rank}_{sh}(?:Part\d+)?',m),'Unexpected grid module '+m)
            ds=[d for d in j['imports'] if d in jobs]
            require(set(ds)<=ordered and re.fullmatch(HEX,j['sha256']),'Bad grid dependency order')
            ordered.add(m)
            if m in objs:
                claim=jhash([context,m,j['sha256'],[(d,found[d]) for d in ds]])
                require(stamps[m]['input']==claim,'Bad input receipt for '+m)
        if row.get('last',True):
            require(found.keys()==jobs.keys(),'Missing grid modules')
            reached=set();pending=[root]
            while pending:
                m=pending.pop()
                if m not in reached:
                    reached.add(m);pending.extend(d for d in jobs[m]['imports'] if d in jobs)
            require(reached==jobs.keys(),'Unreachable grid modules')
        memo.write_text(json.dumps(dict(context=context,objects=found)))
        return
    if kind=='five':
        counts={f'Levine.ChartWalshData.StarBatch5_{k}':n for k,n in row['counts'].items()}
        require(counts.keys()<=objs.keys(),'Missing rank-five root')
        fixed=row.get('fixed',{}).copy()
        for k in fixed:require('Levine.FixedSpaces.Chart5_'+k+'Relabel' in objs,'Missing a fixed space root')
        for m in objs:
            support=re.fullmatch(r'Levine\.FixedSpaces\.(?:Chart|Row)5_(\d+)(?!\d)\w*',m)
            if support:
                require(support[1] in fixed,'Unassigned fixed object '+m)
                fixed[support[1]]-=1
                continue
            k=m.split('Parts.')[0]
            require(k in counts,'Unassigned object '+m)
            counts[k]-=1
        require(not any(counts.values()) and not any(fixed.values()),'Wrong rank-five module count')
    else:
        require(set(row['modules'])==set(objs),'Module inventory differs for '+row['name'])
    if kind=='history' and 'historical_sources' in row:
        expected={'.lake/replay/'+m.replace('.','/')+'.lean' for m in row['modules']}
        sources={n:h for n,h in files.items() if n.endswith('.lean')}
        require(sources.keys()==expected,'Incomplete historical source archive')
        del sources[f'.lake/replay/Levine/History{sh}.lean']
        require(canon(sources)==row['historical_sources'],'Historical sources changed')
    if kind in ('main','foundation','older'):
        src=sums(next(v for n,v in meta.items() if n.endswith('/sources.sha256')))
        require(canon(src)==row['source_sum'],'Source inventory mismatch for '+row['name'])
        if kind=='older':
            known=sums(next(v for n,v in meta.items() if n.endswith('/common.sha256')))
            require(set(known)=={str(obj(m)) for m in row['common']},'Unexpected older support objects')
    sumsfile=[n for n in meta if n.endswith('.sha256') and not n.endswith(('/common.sha256','/sources.sha256'))]
    require(len(sumsfile)==1 and sums(meta[sumsfile[0]])==files,'Object/source digests differ for '+row['name'])
def ingest(row,inventory,tool):
    kind,sh=row['kind'],row['shard']
    require(re.fullmatch(r'[A-Za-z0-9_-]+\.tar\.zst',row['archive']) and
            re.fullmatch(r'[A-Za-z0-9_-]+',row['name']),'Unsupported archive or receipt name')
    archive=inside(Path('.lake')/row['archive'])
    inside(STATE)
    require(archive.is_file() and not archive.is_symlink(),f'No archive {archive}')
    size=archive.stat().st_size
    if kind=='foundation' and sh=='support':
        require(row['name']=='foundation-support' and row['label']=='supportcache' and
                row['modules']==inventory['support'] and len(row['modules'])==316 and
                0<size<=190_000_000,'Unexpected supplemental archive')
    h=digest(archive)
    require(0<size<1_000_000_000 and h==row.get('sha256',h),'Unexpected archive size or checksum')
    print(f"{row['name']} archive {size} bytes sha256 {h}",flush=True)
    prefix={'history':'.lake/replay/','main':'.lake/main/'}.get(kind,str(LIB)+'/')
    meta_dir={'main':'.lake/main','foundation':f'.lake/foundation/{sh}','older':f'.lake/older/{sh}'}.get(kind)
    if meta_dir:
        metadata={f'{meta_dir}/{k}.sha256' for k in (['sources','objects','common'] if kind=='older' else ['sources','objects'])}
    elif kind=='grid':metadata={'.lake/grid/manifest.json'}
    elif kind=='history':metadata={'.lake/replay/verified.sha256','.lake/replay/roots'}
    elif kind in ('five','ordinary'):metadata={row['checksum']}
    else:raise ValueError('Unknown cache format '+kind)
    previous=set(row.get('superseded',[]))
    require(not previous or (kind=='foundation' and sh=='counts' and
            row['label'].startswith('piececountsfix') and not previous.intersection(row['modules'])),
            'Invalid predecessor object list')
    frames={}; hashes={}; mods={}; stamp={}; seen=set(); raw_bytes=0; written=0
    with subprocess.Popen(['zstd','-qdc','-M128MB',str(archive)],stdout=subprocess.PIPE) as dec:
        with tarfile.open(fileobj=dec.stdout,mode='r|',bufsize=1024*128) as tar:
            for member in tar:
                n=member.name
                checkname(n)
                if member.isdir():continue
                require(member.isfile() and n not in seen and member.size>0,'Invalid archive member '+n)
                seen.add(n);raw_bytes+=member.size
                require(member.size<=512*1024**2 and raw_bytes<=10*1024**3,'Archive exceeds limits')
                data=tar.extractfile(member)
                if n in metadata:
                    require(member.size<=32*1024**2,'Metadata exceeds limit')
                    frames[n]=data.read()
                    continue
                if kind=='grid':
                    match=re.fullmatch(r'\.lake/grid/cache/(?:base|join|worker-\d+|feeder-\d+)/(Levine/.*)\.(olean|json)',n)
                    require(match,'Unexpected grid path '+n)
                    rel=match[1]+'.olean'
                    if match[2]=='json':
                        m=module(rel)
                        require(m not in stamp and member.size<=1024,'Bad duplicate grid receipt')
                        stamp[m]=json.loads(data.read());continue
                else:
                    require(n.startswith(prefix),'Unexpected prefix '+n)
                    rel=n[len(prefix):]
                    if kind=='history' and n.endswith('.lean'):
                        require(module(rel[:-5]+'.olean') in row['modules'],'Unknown historical source '+n)
                        hashes[n]=hashlib.file_digest(data,'sha256').hexdigest();continue
                m=module(rel)
                require(m not in mods,'Duplicate module '+m)
                if m in previous:
                    # Verify the exact predecessor bytes, withholding only the
                    # superseded modules from the shared Lean search directory.
                    mods[m]=hashes[n]=hashlib.file_digest(data,'sha256').hexdigest()
                    continue
                if 'modules' in row:require(m in row['modules'],'Unlisted module '+m)
                target=inside(obj(m))
                target.parent.mkdir(parents=True,exist_ok=True)
                with target.open('xb') as out:
                    seg=hashlib.sha256()
                    while buf:=data.read(1024**2):
                        written+=len(buf);seg.update(buf);out.write(buf)
                mods[m]=hashes[n]=seg.hexdigest()
        while dec.stdout.read(1024**2):pass
        require(dec.wait()==0,'Incomplete zstd stream')
    require(frames.keys()==metadata and mods,'Incomplete archive metadata')
    expected=dict(row,modules=row['modules']+sorted(previous)) if previous else row
    object_checks(expected,inventory,frames,hashes,mods,stamp,tool)
    prior={m:mods.pop(m) for m in sorted(previous)}
    receipt=dict(archive=h,size=size,bytes=written,objects=mods)
    if prior:
        receipt['superseded']=prior
        print(f"Verified {len(prior)} prior objects rechecked in the shared predicate join.",flush=True)
    inside(STATE/(row['name']+'.receipt')).write_text(json.dumps(receipt))
    archive.unlink()
    print('::notice::'+row['name']+f' validated {len(mods)} Linux modules, {written} bytes, '
          f'{shutil.disk_usage(LIB).free/1e9:.2f} GB free in workspace',flush=True)
def diagnose(t,v,tb):
    msg=' '.join((t.__name__+' '+str(v)).split()).replace('%','%25')[:1500]
    print('::error::'+msg,flush=True)
    sys.__excepthook__(t,v,tb)
sys.excepthook=diagnose
if __name__=='__main__':
    require(sys.version_info>=(3,11),'Python 3.11 required')
    plan=json.loads((HERE/'ci_final.json').read_text())
    pos=int(sys.argv[1])
    row=plan['archives'][pos]
    inventory=json.loads((HERE/'inventory.json').read_text())
    inside(STATE).mkdir(parents=True,exist_ok=True)
    tool=subprocess.check_output(['lean','--version'],text=True).strip() if row['kind']=='grid' else None
    ingest(row,inventory,tool)
