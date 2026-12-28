"""Serial shard-13 launcher. Keep ci_main.py, its inputs, and every Lean audit unchanged."""
from pathlib import Path
from hashlib import sha256
import json,os,re,signal,subprocess,sys,time

import ci_main as ci

SHARD=13
COUNT=61
SOURCE='f72d41251e1f13ec317064ce01a0545896cbb2540191583d0026282e2d7728bf'
ORIGINAL='c8667ba10ce48b80ace8a2f5d63d8f29b1621b4e3b936848696d58425c3f14b9'
MANIFEST='8e7f1f244e2b9ade7d73aaca40b40532a90113e16147f0b1f9908c0c55ab630e'
LOG=ci.BASE/'serial'
TRANSIENT=re.compile(r'exit -(?:9|15)\b|exit (?:137|143)\b|timed out|out of memory|memory exhausted|bad_alloc|exceeded (?:the |maximum )?memory|cannot allocate memory',re.I)
CG=Path('/sys/fs/cgroup')
MiB=2**20

def check_inputs():
    ci.require(int(os.environ['MAIN_SHARD'])==SHARD and ci.SCRIPT==Path('handoff/ci_main.py'),
               'Not the shard-13 producer')
    ci.require(ci.digest(ci.SCRIPT)==ORIGINAL and ci.digest(ci.MANIFEST)==MANIFEST,'Unexpected driver or proof inventory')
    pairs=[s.split('  ',1) for s in (ci.BASE/'sources.sha256').read_text().splitlines()]
    values={p:h for h,p in pairs}
    canonical=''.join(f'{h}  {p}\n' for p,h in sorted(values.items()))
    ci.require(len(values)==len(pairs) and sha256(canonical.encode()).hexdigest()==SOURCE,'Source inventory differs from the final join')
    names=ci.load(SHARD)
    ci.require(len(names)==COUNT and not names.keys() & ci.SPECIAL.keys(),'Unexpected shard-13 chart list')
    return names

def msg(kind,text):
    line=' '.join(str(text).split())[:1100].replace('%','%25')
    print(f'::{kind}::{line}',flush=True)

def info(p):
    try:return p.read_text()
    except (OSError,ValueError):return ''

def stat(p,name):
    v=re.search(r'(?m)^'+name+r':?\s+(\d+)',info(p))
    return int(v[1]) if v else 0

def snapshot(pid=None):
    avail=stat(Path('/proc/meminfo'),'MemAvailable')//1024
    free=stat(Path('/proc/meminfo'),'SwapFree')//1024
    cap=info(CG/'memory.max').strip()
    used=info(CG/'memory.current').strip()
    if cap.isdigit() and used.isdigit():
        reclaim=stat(CG/'memory.stat','inactive_file')
        avail=min(avail,max(0,(int(cap)-int(used)+reclaim)//MiB))
    rss=anon=0
    if pid is not None:
        for ident in [str(pid)]+info(Path(f'/proc/{pid}/task/{pid}/children')).split():
            status=Path(f'/proc/{ident}/status')
            rss+=stat(status,'VmRSS')//1024
            anon+=stat(status,'RssAnon')//1024
    events=stat(CG/'memory.events','oom_kill')
    return avail,rss,anon,f'MiB available={avail} swap={free} RSS={rss} anon={anon} cgroup_kills={events}'

def settle(name,deadline=60):
    until=time.monotonic()+deadline
    while True:
        avail,_,_,detail=snapshot()
        if avail>=3200:return
        if time.monotonic()>=until:raise RuntimeError(f'{name} host still under pressure, {detail}')
        time.sleep(1)

def run_child(name,idx,attempt):
    # The unmodified verify_one selects and compares the prepared source, calls
    # Lean, checks the axiom report, and installs the object only on success.
    heap=10000 if attempt==1 else 11500
    cmd=[sys.executable,'-B',__file__,'child',str(idx),str(heap)]
    env=dict(os.environ,LEAN_NUM_THREADS='1',MALLOC_ARENA_MAX='1',OMP_NUM_THREADS='1',
             OPENBLAS_NUM_THREADS='1',MIMALLOC_EAGER_COMMIT='0')
    if attempt==2:
        env.update(MIMALLOC_PURGE_DELAY='0',MIMALLOC_ABANDONED_PAGE_PURGE='1',
                   MALLOC_TRIM_THRESHOLD_='0',MALLOC_MMAP_THRESHOLD_='65536')
    log=LOG/f'{idx+1:02}-{name}-{attempt}.log'
    settle(name)
    start=time.monotonic()
    msg('notice',f'Start {idx+1}/{COUNT} {name}, attempt={attempt}, heap={heap}, {snapshot()[3]}')
    peak=anonpeak=0
    pressure=0
    stop=''
    next_report=20
    with log.open('w') as dest:
        child=subprocess.Popen(cmd,stdout=dest,stderr=subprocess.STDOUT,env=env,start_new_session=True)
        try:
            while child.poll() is None:
                elapsed=time.monotonic()-start
                avail,rss,anon,detail=snapshot(child.pid)
                peak=max(peak,rss);anonpeak=max(anonpeak,anon)
                if elapsed>=next_report:
                    msg('notice',f'{name} at {elapsed:.1f}s, {detail}, peak={peak}')
                    next_report=elapsed+60
                # Reclaimable mapped pages contribute to RSS. Limit anonymous
                # memory separately and stop before the entire runner is lost.
                threshold=1800 if attempt==1 else 1150
                pressure=pressure+1 if avail<threshold else 0
                if avail<700 or pressure>=3 or anon>13000:
                    stop='low-memory stop '+detail
                    break
                if elapsed>=3680:
                    stop='wall-clock stop'
                    break
                try:child.wait(timeout=.40)
                except subprocess.TimeoutExpired:pass
        finally:
            if child.poll() is None:
                try:os.killpg(child.pid,signal.SIGKILL)
                except ProcessLookupError:pass
                child.wait()
    output=log.read_text(errors='replace')
    summary=f'{name} after {time.monotonic()-start:.1f}s, peak={peak} MiB anonpeak={anonpeak} MiB exit={child.returncode}'
    if not stop and child.returncode==0:
        ci.require(output.count('Accepted '+name+' with ')==1 and '::error::' not in output,'No acceptance for '+name)
        msg('notice','Accepted '+summary)
        return True
    transient=bool(stop or child.returncode in (-9,-15,137,143,124) or TRANSIENT.search(output))
    detail=summary+' '+stop+' '+output[-750:]
    if attempt==1 and transient:
        msg('warning',detail+' Retrying this root once in a fresh process.')
        return False
    raise RuntimeError(detail)

def verify(names,a,b):
    ci.require(0<=a<b<=len(names),'Invalid interval')
    LOG.mkdir(exist_ok=True)
    for idx in range(a,b):
        name=list(names)[idx]
        marker=LOG/(name+'.json')
        ci.require(not marker.exists(),'Repeated chart '+name)
        if not run_child(name,idx,1):
            time.sleep(6)
            ci.require(run_child(name,idx,2),'Retry did not pass')
        module=ci.PREFIX+name
        obj=ci.BASE/ci.path(module,'.olean')
        linked=ci.LIB/ci.path(module,'.olean')
        ci.require(obj.stat().st_size and ci.digest(obj)==ci.digest(linked),'Object was not installed by Lean for '+name)
        marker.write_text(json.dumps(dict(root=name,idx=idx,sha256=ci.digest(obj)))+'\n')

def ready(names):
    ci.require({p.stem for p in LOG.glob('*.json')}==set(names),'Missing or extra acceptance records')
    for i,name in enumerate(names):
        root=ci.PREFIX+name
        check=json.loads((LOG/(name+'.json')).read_text())
        ci.require(check==dict(root=name,idx=i,sha256=ci.digest(ci.BASE/ci.path(root,'.olean'))),
                   'Unexpected object before joining '+name)
    msg('notice',f'All {len(names)} roots passed the original Lean and axiom checks. Running the original index audit.')

def install():
    # Main shard 13 is the only changed shard in this runner's private checkout.
    ci.require(int(os.environ['MAIN_SHARD'])==13 and ci.digest(ci.SCRIPT)==ORIGINAL,'Wrong driver or shard')
    old=Path('Levine/ChartWalshData/StarBatch6_610.lean')
    proof=Path('handoff/ci_main610.lean')
    ci.require(not old.is_symlink() and not ci.MANIFEST.is_symlink(),'Unexpected input link')
    ci.require(ci.digest(old)=='d4fc18c38f675d7cb86d7e9f1ddcbe78d754cb73fbbfd859feeda97d95d76061' and ci.digest(ci.MANIFEST)=='9424f797c641e4c1153b604ae01b6a511cbb7c7246535b0bdbe5368f3fb38698','Prior sources changed')
    ci.require(ci.digest(proof)=='826d6e5888cbfd3962367a3a970e3abdbdf195590329acf7ba6ac3de93e07292','6/610 proof changed')
    initial=ci.load(13)
    ci.chart('StarBatch6_610',initial['StarBatch6_610'])
    revised=ci.MANIFEST.read_text().replace('fd1cdbe2b89ce59de5c06d495e48f60e25d530ddb4501db8efcaa1a77c2ee31a','200014636efea4337f20758c55d9162a6791cb06a7d46f76578b47f06b14c2dd')
    ci.require(sha256(revised.encode()).hexdigest()==MANIFEST,'Unexpected replacement entry')
    old.write_bytes(proof.read_bytes())
    ci.MANIFEST.write_text(revised)
    names=ci.load(13)
    ci.require(ci.index(13,initial)==ci.index(13,names),'Changed ordered index')
    ci.chart('StarBatch6_610',names['StarBatch6_610'])
    msg('notice','Pinned lower-memory 6/610 proof with the identical statement and ordered indices.')

def main():
    if sys.argv[1:]==['install']:
        install()
        return
    names=check_inputs()
    mode,*args=sys.argv[1:]
    if mode=='child':
        idx,heap=map(int,args)
        ci.require(0<=idx<len(names) and heap in (10000,11500),'Bad isolated task')
        name=list(names)[idx]
        if not ci.verify_one((name,names[name],heap)):raise SystemExit(1)
    elif mode=='verify':verify(names,*map(int,args))
    elif mode=='ready':ready(names)
    elif mode=='check':
        subprocess.run(['sha256sum','--quiet','--check',str(ci.BASE/'sources.sha256')],check=True)
        msg('notice',f'Pinned {len(names)} original chart roots and {sum(len(v[1]) for v in names.values())} chart IDs')
    else:raise ValueError('Unknown mode')

if __name__=='__main__':
    try:main()
    except Exception as exc:
        msg('error',exc)
        raise
