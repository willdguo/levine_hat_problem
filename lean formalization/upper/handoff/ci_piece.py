"""Check one disjoint piece of an ordered Linux proof inventory."""
from pathlib import Path
import hashlib
import os
import re
import shutil
import signal
import subprocess
import sys
import tarfile
import time

import ci_branches as b
import ci_older as old
import ci_recover as monitor

HERE=Path(__file__).resolve().parent
WORK=Path('.lake/pieces')
ROOTS=(*b.BRANCHES,'rank3')
LIMITS={**b.LIMITS,'rank3':old.LIMIT['rank3']}
need=b.require

def audit_rank3(module,text,report):
    # #print resolves names in their current namespace, then prints a full name.
    def qualified(hit):
        n=hit[1]
        ns='Levine.RankThreeLowCharts'+('' if n in ('1193','1208') else f'.Chart{n}')
        need(module==f'Levine.RankThreeLowCharts.Row{n}Local' and
             text[:hit.start()].rsplit('namespace ',1)[1].splitlines()[0]==ns,
             'Unexpected local axiom scope in '+module)
        return f'#print axioms {ns}.checked{n}Local'
    expanded=re.sub(r'(?m)^#print axioms checked(\d+)Local$',qualified,text)
    old.audit(expanded,report)

def plan_file(group):return HERE/('ci_parts_'+group+'.tsv')

def plan(group,check_code=True):
    need(group in ROOTS,'Unexpected group')
    packed=group=='rank3'
    file=plan_file(group)
    blocks={}
    source_inputs=set()
    for line in file.read_text().splitlines():
        tag,name,value=line.split('\t')
        if tag=='input':
            need(re.fullmatch('[a-z0-9_]+[.](py|tsv)',name) and re.fullmatch('[0-9a-f]{64}',value)
                 and name not in source_inputs,'Invalid plan input')
            source_inputs.add(name)
            if check_code or name not in ('ci_piece.py','ci_recover.py'):
                need(b.digest(HERE/name)==value,'Changed software or manifest '+name)
            continue
        need(tag==group and re.fullmatch('[0-9]+',name) and
             re.fullmatch(r'Levine(?:\.[A-Za-z0-9_]+)+',value),'Invalid proof plan')
        blocks.setdefault(int(name),[]).append(value)
    expected={'ci_piece.py','ci_recover.py','ci_foundation.py','ci_branches.py','ci_base.tsv','ci_branches.tsv'}
    if packed:expected.update(['ci_older.py','ci_oldpack.py','ci_rank3.tsv'])
    need(source_inputs==expected,'Missing plan inputs')
    need(list(blocks)==list(range(len(blocks))) and blocks,'Invalid block sequence')
    return list(blocks.values())

def inventory(group):
    if group=='rank3':
        data,hashes=old.load(group)
        modules=list(data['support'])+list(data['output'])
    else:
        modules,_,hashes=b.read_group(group)
        data=None
    return modules,hashes,data

def validated(group,check_code=True):
    blocks=plan(group,check_code)
    mods,hashes,data=inventory(group)
    need(sum(blocks,[])==mods and len(set(mods))==len(mods),'Missing or reordered modules for '+group)
    return blocks,hashes,data

def body(group):
    if group=='rank3':return old.area(group)
    return Path('.lake/foundation')/group

def checkpoint(group,i):return Path('.lake')/f'piece-{group}-{i}.tar.zst'

def paths(group,modules,hashes,data):
    metas={body(group)/'sources.sha256':{str(p):h for p,h in hashes.items()}}
    if data:metas[body(group)/'common.sha256']={str(b.obj(m)):b.digest(b.obj(m)) for m in data['common']}
    return {b.obj(m) for m in modules},metas

def restore(group,i,blocks,hashes,data):
    files,metas=paths(group,blocks[i],hashes,data)
    receipt=body(group)/'objects.sha256'
    allowed=files|metas.keys()|{receipt}
    actual={}
    archive=checkpoint(group,i)
    need(0<archive.stat().st_size<=LIMITS[group]*10**6,'Bad piece size')
    temporary=WORK/group/str(i)
    temporary.mkdir(exist_ok=False,parents=True)
    raw=0
    with subprocess.Popen(['zstd','-qdc',str(archive)],stdout=subprocess.PIPE) as dec:
        with tarfile.open(fileobj=dec.stdout,mode='r|',bufsize=131072) as tar:
            for item in tar:
                p=Path(item.name)
                raw+=item.size
                need(item.isfile() and p in allowed and str(p)==item.name and
                     0<item.size<=512*1024**2 and raw<10*1024**3,'Bad checkpoint file '+item.name)
                allowed.remove(p)
                target=p if p in files else temporary/p.name
                need(target.resolve()==Path.cwd()/target,'Path crosses symlink '+str(target))
                target.parent.mkdir(parents=True,exist_ok=True)
                with tar.extractfile(item) as src,target.open('xb') as out:shutil.copyfileobj(src,out,1<<20)
                if p in files:actual[str(p)]=b.digest(p)
        while dec.stdout.read(1<<20):pass
        need(dec.wait()==0,'Invalid zstd stream')
    need(not allowed and b.digest_list(temporary/receipt.name)==actual,'Changed object checksums')
    for p,expected in metas.items():
        need(b.digest_list(temporary/p.name)==expected,'Changed source or common dependency '+str(p))
    print(f'Validated {group} piece {i}: {len(files)} objects, SHA256 {b.digest(archive)}.',flush=True)

def consumed(group,count):
    return sum(checkpoint(group,i).stat().st_size for i in range(count))

def pack(group,index,blocks,hashes,data):
    files,metas=paths(group,blocks[index],hashes,data)
    metas[body(group)/'objects.sha256']={str(p):b.digest(p) for p in files}
    for file,digests in metas.items():
        file.parent.mkdir(parents=True,exist_ok=True)
        file.write_text(''.join(f'{h}  {p}\n' for p,h in sorted(digests.items())))
    listing=WORK/'members'
    listing.write_text(''.join(str(p)+'\n' for p in sorted(files|metas.keys())))
    archive=checkpoint(group,index)
    prior=consumed(group,index)
    for level in (14,18,19):
        with subprocess.Popen(['tar','--no-recursion','-cf','-','-T',str(listing)],stdout=subprocess.PIPE) as tar:
            code=subprocess.run(['zstd','-q','-f','-T1',f'-{level}','-o',str(archive)],stdin=tar.stdout).returncode
            tar.stdout.close()
            need(tar.wait()==code==0,'Cannot create checkpoint')
        size=archive.stat().st_size
        if 0<size and prior+size<=LIMITS[group]*10**6:
            print(f'::notice::Verified {group} piece {index+1}/{len(blocks)}. '
                  f'{len(files)} objects, {size} bytes, {prior+size}/{LIMITS[group]*10**6} total. '
                  f'SHA256 {b.digest(archive)}.',flush=True)
            return
    raise RuntimeError(f'{group} requires {prior+size} bytes, above {LIMITS[group]} MB cap')

def prepare(group,index,split):
    WORK.mkdir(exist_ok=True,parents=True)
    groups=['base']
    if group=='join':groups+=list(b.BRANCHES)
    if group=='rank3':groups.append('three')
    need(split<=set(groups)-{'base'},'Unexpected split prerequisites')
    for g in groups:
        if g in split:
            parts,hashes,data=validated(g,False)
            for i in range(len(parts)):restore(g,i,parts,hashes,data)
            need(consumed(g,len(parts))<=LIMITS[g]*10**6,'Aggregate cap exceeded')
        else:
            mods,_,hashes=b.read_group(g)
            b.restore(g,mods,hashes)
    if group=='join':
        _,_,roots,_=b.inventory(group)
    else:
        parts,hashes,data=validated(group)
        need(0<=index<len(parts),'Unknown piece')
        for i in range(index):restore(group,i,parts,hashes,data)
        if data:
            _,roots=old.prepared(group,data,write=True)
        else:
            _,_,roots,_=b.inventory(group)
    subprocess.run(['lake','exe','cache','get',*roots],check=True)

def verify(group,index):
    if group=='join':
        monitor.verify(group)
        return
    parts,hashes,data=validated(group)
    modules=parts[index]
    budget=monitor.lean_budget()
    progress=monitor.Progress(f'{group} piece {index+1}/{len(parts)}',len(modules))
    signal.signal(signal.SIGTERM,progress.stop)
    signal.signal(signal.SIGINT,progress.stop)
    log=WORK/'current.log'
    os.environ['LEAN_PATH']=str(b.LIB.resolve())+os.pathsep+os.environ['LEAN_PATH']
    print(f'::notice::{group} one Lean worker, {budget} MiB limit, {len(modules)} modules.',flush=True)
    try:
        for m in modules:
            progress.active,progress.started=m,time.monotonic()
            generated=data and m in data['output']
            root=old.area(group)/'src' if generated else Path('.')
            src=root/b.source(m)
            if generated:need(b.digest(src)==data['output'][m],'Generated source changed '+m)
            target=b.obj(m)
            need(not target.exists() and not target.is_symlink(),'Unexpected previous output '+m)
            target.parent.mkdir(exist_ok=True,parents=True)
            text=src.read_text()
            for dep in old.IMPORTS.findall(text):
                if dep.startswith('Levine.'):need(b.obj(dep).is_file(),'Missing '+dep+' for '+m)
            args=['lean','-j1','-s131072',f'-M{budget}','-R',str(root),'-o',str(target),str(src)]
            print('+',m,flush=True)
            monitor.execute(progress,args,log,5400)
            need(target.is_file() and target.stat().st_size,'Missing object '+m)
            if generated:
                report=log.read_text(errors='replace')
                audit_rank3(m,text,report)
                if '#print axioms ' in text:print(report,flush=True)
            progress.done+=1
            progress.last=m
            print(f'[{progress.done}/{len(modules)}] {m} {time.monotonic()-progress.started:.1f}s',flush=True)
        progress.active,progress.started='checking sources and compressing objects',time.monotonic()
        progress.report(True)
        need(inventory(group)[1]==hashes,'Changed input hashes during compilation')
        pack(group,index,parts,hashes,data)
    except Exception:
        progress.report(True,'error')
        if log.exists():print('::error::Lean output '+escape(log.read_text(errors='replace')[-1800:]),flush=True)
        raise

def escape(text):return ' '.join(str(text).split()).replace('%','%25')

def main():
    group=os.environ['PIECE_GROUP']
    index=int(os.environ['PIECE_INDEX'])
    name,attempt=Path(HERE/'ci_piece.tsv').read_text().strip().split('\t')
    need(group==name and group in (*ROOTS,'join') and int(attempt)>0,'Wrong recovery target')
    mode=sys.argv[1]
    if mode=='prepare':prepare(group,index,set(os.environ['SPLIT_GROUPS'].split()))
    elif mode=='verify':verify(group,index)
    else:raise ValueError('Unrecognized proof stage')

if __name__=='__main__':
    try:main()
    except Exception as exc:
        print('::error::'+escape(f'{type(exc).__name__}: {exc}')[:1800],flush=True)
        raise
