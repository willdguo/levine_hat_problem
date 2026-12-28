"""Use ordinary Lean under lake env for the remaining imports, aggregate indices and final axiom reports."""
from pathlib import Path
import json, os, re, subprocess, sys, time, shutil, hashlib
from consume import inside, HERE, LIB, STATE, require, digest, obj, canon
from audit_join import audit
from unrestricted import build
OUT=Path('.lake/unrestricted')
def validate(plan,inventory):
    require(plan['inventory_sha256']==digest(HERE/'inventory.json'),'Wrong frozen proof inventory')
    for n,h in inventory['config'].items():
        require(digest(Path(n))==h,'Changed project input '+n)
    for m in plan.get('probe_support',inventory['support']):
        f=Path(*m.split('.')).with_suffix('.lean')
        require(digest(f)==inventory['graph'][m][0],'Changed additional source '+m)
def closure(inventory,missing):
    ordered=[]
    for m in inventory['support']:
        required=inventory['graph'][m][1]
        if set(required)&missing:
            missing.add(m)
        else:ordered.append(m)
    return ordered
def report_capacity(count):
    # Report limits only. Changing kernel settings is outside the assembly job.
    mapping=Path('/proc/sys/vm/max_map_count')
    memory=Path('/sys/fs/cgroup/memory.max')
    if mapping.exists():
        limit=int(mapping.read_text())
        cap=memory.read_text().strip() if memory.exists() else 'unknown'
        print(f'::notice::Before aggregate imports: {count} project objects, map limit {limit}, '
              f'cgroup memory limit {cap} bytes.',flush=True)
        if count+4500>=limit:
            print('::warning::The loaded object count is close to the mapping limit. '
                  'Check mapped modules and anonymous memory during the final import.',flush=True)
def inspect(plan,inventory):
    objects={};packed=raw=0
    evidence={}
    for row in plan['archives']:
        rec=json.loads((STATE/(row['name']+'.receipt')).read_text())
        require(not objects.keys() & rec['objects'].keys(),'Overlapping caches')
        objects.update(rec['objects']);packed+=rec['size'];raw+=rec['bytes']
        evidence[row['name']]=rec['archive']
        print(row['name'],rec['archive'])
    expected={str(obj(m)) for m in objects}
    for actual in (LIB/'Levine').rglob('*.olean'):
        name=str(actual)
        require(name in expected,'Unlisted project object '+name)
        expected.remove(name)
    require(not expected,'Missing project objects')
    print('::notice::Loaded',len(objects),'objects from',len(evidence),'archives,',
          f'{packed/1e9:.3f} GB compressed, {raw/1e9:.3f} GB logical, {shutil.disk_usage(LIB).free/1e9:.2f} GB free')
    print(f'::notice::Archive expansion {raw/packed:.2f}x. Workspace usage {shutil.disk_usage(LIB).used/1e9:.2f} GB. '
          f'Loaded {len(objects)} Levine objects in the shared package.',flush=True)
    print('Archive inventory sha256',canon(evidence),'object inventory sha256',canon(objects),flush=True)
    return objects
def run(cmd,env,label):
    log=STATE/(label+'.log')
    start=time.monotonic()
    peak={};last_notice=start
    with log.open('w') as f:
        child=subprocess.Popen(cmd,env=env,stdout=f,stderr=subprocess.STDOUT)
        try:
            while child.poll() is None:
                try:
                    status=Path(f'/proc/{child.pid}/status').read_text()
                    for k,n in re.findall(r'(?m)^(VmRSS|VmSize|VmHWM|RssAnon|RssFile|VmSwap):\s*(\d+)',status):
                        peak[k]=max(int(n)//1024,peak.get(k,0))
                except (FileNotFoundError,ProcessLookupError):pass
                if time.monotonic()-last_notice>=55:
                    if label in ('Probe','CIJoin'):
                        try:
                            with Path(f'/proc/{child.pid}/maps').open() as regions:
                                peak['maps_count']=max(peak.get('maps_count',0),sum(1 for _ in regions))
                        except (FileNotFoundError,ProcessLookupError):pass
                    print(f'::notice::Checking {label}, elapsed {time.monotonic()-start:.0f}s, memory MiB and map count {peak}',flush=True)
                    last_notice=time.monotonic()
                try:child.wait(timeout=1)
                except subprocess.TimeoutExpired:pass
        finally:
            if child.poll() is None:child.kill();child.wait()
    text=log.read_text()
    if label in ('CIJoin','GraphBatch','Probe'):
        for line in text.splitlines():
            if line.startswith(('number of ','trust level:',"'Levine.")) and not line.startswith('number of imported entries:'):
                print(line,flush=True)
    if child.returncode or label.startswith(('New','Earlier')):
        print(text[-6500:],flush=True)
    print(f'{label} {time.monotonic()-start:.1f}s, peak memory MiB and map count {peak}',flush=True)
    if label in ('CIJoin','Probe','GraphBatch'):
        stats=re.findall(r'(?m)^number of (imported modules|memory-mapped modules|imported bytes|imported consts):\s*(\d+)',text)
        print(f'::notice::{label} '+', '.join(f'{count} {name}' for name,count in stats)+f'. Peak memory MiB and map count {peak}',flush=True)
    if child.returncode:
        print('::error::'+label+' '+(' '.join(text.split())[:1800].replace('%','%25')),flush=True)
    require(child.returncode==0,'Lean failed for '+label+' (exit '+str(child.returncode)+')')
    return text
def compile_module(src,target,base,env,label):
    require(not target.exists(),'Duplicate output '+str(target))
    inside(target).parent.mkdir(exist_ok=True,parents=True)
    cmd=['lean','-j1','-s131072','-R',str(base.resolve()),'-o',str(target.resolve())]
    if label in ('CIJoin','Probe','GraphBatch'):cmd.append('--stats')
    return run([*cmd,str(src.resolve())],env,label)
def finish(plan,inventory):
    objects=inspect(plan,inventory)
    require('LEAN_PATH' in os.environ,'Use lake env')
    env=dict(os.environ,LEAN_NUM_THREADS='1',LEAN_PATH=os.pathsep.join([str(OUT.resolve()),str(LIB.resolve()),os.environ['LEAN_PATH']]))
    roots=[Path(p).resolve() for p in env['LEAN_PATH'].split(os.pathsep) if p]
    primary=next((root for root in roots if (root/'Levine').is_dir()),None)
    require(primary==LIB.resolve() and not (OUT/'Levine').exists(),'Shadowed Levine package')
    print(f'::notice::First Levine import directory is {primary}/Levine. GraphJoin is kept separate.',flush=True)
    if plan.get('probe'):
        # A probe imports the saved objects and reports environment size only.
        unsup=set(inventory['graph'])-set(inventory['support'])-set(objects)
    else:
        unsup=set()
        expected=set((HERE/'expected.txt').read_text().splitlines())
        require(len(expected)==778 and all('Levine.ChartWalshData.StarBatch'+k.replace('/','_') in objects
                for k in expected),'Missing a new chart')
        for row in inventory['archives']:
            require(set(row['modules'])<=objects.keys(),'Missing required archive '+row['name'])
    support=closure(inventory,unsup)
    if plan.get('probe') and all(r['kind']=='foundation' for r in plan['archives']):support=[]
    if 'probe_support' in plan:
        selected=set(plan['probe_support'])
        require(selected<=set(support),'Probe dependencies missing')
        support=[m for m in support if m in selected]
    available=set(objects)
    for m in support:
        require(set(inventory['graph'][m][1])<=available,'Unknown or unordered support dependency '+m)
        available.add(m)
        src=Path(*m.split('.')).with_suffix('.lean')
        compile_module(src,obj(m),Path('.'),env,m)
    report_capacity(len(available))
    if not plan.get('probe'):
        del objects,available
    inside(OUT).mkdir(exist_ok=False)
    if plan.get('small'):
        from probe import run as check_probe
        check_probe(plan,OUT,env,compile_module)
        return
    if plan.get('probe'):
        probe=OUT/'Probe.lean'
        probe.write_text(''.join('import '+m+'\n' for m in sorted(objects) if m.startswith(('Levine.ChartWalshData.','Levine.FixedSpaces.')))+'\n#check True\n')
        compile_module(probe,probe.with_suffix('.olean'),OUT,env,'Probe')
        print('::notice::Import capacity test only. The unrestricted theorem has not been checked.')
        return
    compile_module(Path('Levine/GraphBatch.lean'),obj('Levine.GraphBatch'),Path('.'),env,'GraphBatch')
    build(OUT)
    require((OUT/'expected.txt').read_bytes()==(HERE/'expected.txt').read_bytes() and not (OUT/'missing.txt').read_bytes(),
            'The reference theorem inventory has changed')
    modules=(OUT/'order.txt').read_text().splitlines()
    require(len(modules)==28 and len(set(modules))==28 and modules[-1]=='CIJoin','Wrong assembly order')
    manifest={}
    for m in modules:
        src=OUT/'GraphJoin'/(m+'.lean')
        code=src.read_text()
        require(not re.search(r'\b(?:axiom|sorry|sorryAx|admit|native_decide|unsafe|ofReduceBool)\b',code),'Unexpected command in '+m)
        names=re.findall(r'^#print axioms ([\w.]+)$',code,re.M)
        if m=='CIJoin':
            require({'Levine.CI.'+n for n in ['graphs','upper','value','total','Plan.exact4','Plan.exact5','Plan.exact6']}==set(names),
                    'Wrong final targets')
            require('OfMissing' not in code and 'theorem graphs : PhysicalRemainder.Required :=' in code and
                    'theorem upper : UnrestrictedUpperBound :=' in code and 'theorem value : gameValue = 7 / 20 :=' in code,
                    'Changed unrestricted statements')
        out=src.with_suffix('.olean')
        report=compile_module(src,out,OUT,env,m)
        audit(report,names)
        if m=='CIJoin':
            for name in ['Levine.CI.upper','Levine.CI.value']:
                actual=re.search(r"'"+re.escape(name)+r"' depends on axioms: \[[^\]]*\]",' '.join(report.split()))
                require(actual is not None,'Cannot report final dependencies')
                print('::notice::'+actual[0],flush=True)
        for f in (src,out):manifest[str(f)]=digest(f)
    print('Aggregate proof inventory sha256',canon(manifest))
    print('::notice::Lean checked 3,882 chart proofs, the unrestricted upper bound and gameValue = 7/20.')
def diagnose(t,v,tb):
    msg=' '.join((t.__name__+' '+str(v)).split()).replace('%','%25')[:1500]
    print('::error::'+msg,flush=True)
    sys.__excepthook__(t,v,tb)
sys.excepthook=diagnose
if __name__=='__main__':
    plan=json.loads((HERE/'ci_final.json').read_text())
    inventory=json.loads((HERE/'inventory.json').read_text())
    validate(plan,inventory)
    if sys.argv[1]=='dependencies':
        import resource
        def metric(p):
            path=Path(p)
            return path.read_text().strip() if path.is_file() else 'unknown'
        print(f"::notice::Runner map limit {metric('/proc/sys/vm/max_map_count')}, "
              f"open files {resource.getrlimit(resource.RLIMIT_NOFILE)}, "
              f"cgroup RAM cap {metric('/sys/fs/cgroup/memory.max')}, "
              f"free scratch {shutil.disk_usage('.').free/1e9:.2f} GB",flush=True)
        subprocess.run(['lake','exe','cache','get',*inventory['external']],check=True)
    elif sys.argv[1]=='finish':finish(plan,inventory)
    else:raise ValueError('Unknown mode')
