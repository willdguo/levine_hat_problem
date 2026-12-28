"""Replay a rank6_grid import DAG with several one-thread Lean processes.

Run the common and dependencies commands from the Lean upper project.
Use lake env for all build commands. The optional base/worker/join split
assumes caches from the same toolchain and repository revision.
"""
from concurrent.futures import FIRST_COMPLETED, ThreadPoolExecutor, wait
from collections import Counter
from hashlib import sha256
from pathlib import Path
import argparse
import json
import os
import re
import subprocess
import sys
import time

from rank6_grid import ROOT, UNSAFE, digest, rel


def require(ok, detail):
    if not ok:
        raise ValueError(detail)


def reserve(job, text):
    """Estimate peak memory in MiB for dispatch, independent of proof validity."""
    kind=job['role']
    if kind=='packet':
        # One especially wide signed packet can need more than its neighbours combined.
        sizes=[len(piece) for piece in text.split('noncomputable def extendPacket')[1:]]
        size=max(sizes or [len(text)])
        if size>900_000:
            return 7900
        if size>620_000:
            return 5300
        if size>350_000:
            return 3550
        return 2300
    if kind=='prices':
        return 3800 if 'Payments.Triple.checked ' in text else 1900
    if kind=='page':
        return 3600
    if kind=='narrowGuard':
        return 3900
    if kind in {'lookup','base','direct','mask','paid'}:
        return 2950
    return 2300


def details(path):
    cfg=json.loads((path/'manifest.json').read_text())
    jobs=cfg['jobs']
    key=cfg['key']
    rank=cfg.get('rank',6)
    require(rank in (4,5,6) and isinstance(key,int) and key>=0,'Bad chart rank or key')
    root=f'Levine.ChartWalshData.StarBatch{rank}_{key}'
    require(cfg['root']==root and root in jobs, 'Incorrect chart identity')
    require(list(jobs)==(path/'plan').read_text().splitlines(), 'Plan changed')
    seen=set()
    for mod,j in jobs.items():
        require(mod==root or re.fullmatch(re.escape(root)+r'Parts\.Part\d+',mod)
                or re.fullmatch(rf'Levine\.FixedSpaces\.Batch{rank}_{key}(?:Part\d+)?',mod),mod)
        f=path/'src'/rel(mod)
        require(digest(f)==j['sha256'], f'Changed source {mod}')
        text=f.read_text()
        require(not UNSAFE.search(text), f'Unexpected proof command in {mod}')
        imports=re.findall(r'(?m)^import (\S+)$',text)
        require(imports==j['imports'] and all(re.fullmatch(r'Levine(?:\.\w+)+',d) for d in imports),
                f'Changed imports in {mod}')
        local=[d for d in imports if d in jobs]
        require(all(x in seen for x in local), 'Unordered dependency in '+mod)
        if j['unit']!='join':
            require(all(jobs[d]['unit'] in ('base',j['unit']) for d in local),
                    'Unscheduled branch dependency in '+mod)
        j['deps']=local
        j['reserve']=reserve(j,text)
        seen.add(mod)
    needed={root}
    for m in reversed(jobs):
        if m in needed:
            needed.update(jobs[m]['deps'])
    require(needed==seen, 'Chart root does not import every generated proof')
    return cfg


def external(jobs):
    roots=set(x for j in jobs.values() for x in j['imports'] if x not in jobs)
    local,math={},set()
    queue=list(roots)
    while queue:
        n=queue.pop()
        if n in local:
            continue
        if n.startswith('Levine.'):
            require(n not in jobs, 'External module imports the chart it supplies')
            file=rel(n)
            local[n]=digest(file)
            queue.extend(re.findall(r'(?m)^import\s+([\w.]+)',file.read_text()))
        elif n.startswith(('Mathlib.', 'Batteries.')):
            math.add(n)
    require(local and math, 'Missing dependency closure')
    return sorted(roots),local,sorted(math)


def split(jobs,n,feeders=0):
    weights=Counter()
    for j in jobs.values():
        if j['unit'] not in ('base','join'):
            weights[j['unit']]+=j['weight']
    require(0<n<=len(weights),'Choose a shard count between 1 and '+str(len(weights)))
    order=[0]*n
    assign={'base':'base','join':'join'}
    for unit,cost in sorted(weights.items(),key=lambda t:(-t[1],t[0])):
        slot=min(range(n),key=order.__getitem__)
        assign[unit]=f'worker-{slot:03}'
        order[slot]+=cost
    mapping={m:assign[j['unit']] for m,j in jobs.items()}
    if feeders:
        # The packet and pool declarations have only a small set of shared
        # ancestors. Keep those ancestors in their own reproducible prefix,
        # rather than building competing copies of the same dependency.
        candidates={m for m,j in jobs.items() if mapping[m]=='base' and
                    (j['role'] in ('packet','pool') or (j['role']=='parity' and not j['deps']))}
        seed=closure(jobs,{d for m in candidates for d in jobs[m]['deps']})
        candidates-=seed
        require(seed and 1<=feeders<=len(candidates), 'Unavailable feeder split')
        for m in seed:
            mapping[m]='seed'
        order=[0]*feeders
        for m in sorted(candidates,key=lambda x:(-jobs[x]['weight'],x)):
            slot=min(range(feeders),key=order.__getitem__)
            mapping[m]=f'feeder-{slot:03}'
            order[slot]+=jobs[m]['weight']
        for m in candidates:
            require(all(d in seed for d in jobs[m]['deps']), 'Missing shared feeder input')
    return mapping


def closure(jobs,targets):
    out=set(targets)
    for m in reversed(jobs):
        if m in out:
            out.update(jobs[m]['deps'])
    return out


def report(jobs,mapping,cores):
    for lane in sorted(set(mapping.values())):
        group=[m for m in jobs if mapping[m]==lane]
        durations={}
        for m in group:
            durations[m]=jobs[m]['weight']+max((durations.get(d,0) for d in jobs[m]['deps']), default=0)
        print(lane,len(group),'modules,',len(set(jobs[m]['unit'] for m in group)),'units,',
              sum(jobs[m]['size'] for m in group)//2**20,'MiB source,',
              'longest path weight',max(durations.values()),
              'total weight / cores',sum(jobs[m]['weight'] for m in group)//cores,flush=True)


def link(src,dest):
    dest.parent.mkdir(parents=True,exist_ok=True)
    if dest.is_symlink():
        require(src.resolve()==dest.resolve(),f'Incorrect link {dest}')
    else:
        require(not dest.exists(),f'Cache collision {dest}')
        dest.symlink_to(src.resolve())


def safe(log):
    flat=' '.join(log.split())
    require(not re.search(r'\b(?:sorry|sorryAx|native_decide|admit|unsafe)\b|error:',flat),flat[-450:])


def verify_join(cfg, command, env, timeout):
    key=cfg['key']
    rank=cfg.get('rank',6)
    thms=[f'Levine.ChartWalshPrice.SignedPivot{rank}_{key}.checked',
          f'Levine.ChartWalshPrice.StarBatch{rank}_{key}.index']
    code=(f'import {cfg["root"]}\nopen Levine Levine.SpaceCensus\n'
          f'example : PhysicalChartRanks.Checked (Archive.basis {rank} {key}) := {thms[0]}\n'
          f'example : {thms[1]}.bits = {hex(1 << key)} := by decide +kernel\n'
          + ''.join(f'#print axioms {t}\n' for t in thms))
    proc=subprocess.run([*command,'--stdin'],input=code,text=True,stdout=subprocess.PIPE,
                        stderr=subprocess.STDOUT,env=env,timeout=timeout)
    print(proc.stdout,flush=True)
    proc.check_returncode()
    safe(proc.stdout)
    for t in thms:
        expected=f"'{t}' depends on axioms: [propext, Classical.choice, Quot.sound]"
        require(expected in ' '.join(proc.stdout.split()), 'Unexpected axiom report '+t)
    print(f'::notice::Combined proof and index accepted for {rank}/{key}',flush=True)


def check(args,cfg,local,mapping):
    root=args.folder.resolve()
    jobs=cfg['jobs']
    key=cfg['key']
    manifest=digest(root/'manifest.json')
    lane=f'{args.mode}-{args.shard:03}' if args.mode in ('worker','feeder') else args.mode
    complete=lane in {'all','verify','join'} and not args.target
    allowed={m for m in jobs if lane in ('all','verify') or mapping[m]==lane}
    require(allowed, 'Empty lane')
    if args.target:
        require(lane in ('all','verify') and set(args.target)<=set(jobs),
                'Named targets are restricted to the all and verify commands')
        allowed=closure(jobs,args.target)
    needed=closure(jobs,allowed)
    require(not complete or needed==set(jobs), 'Incomplete join')
    cache=root/'cache'
    lib=root/'view'
    logs=root/'logs'
    logs.mkdir(exist_ok=True)
    require('LEAN_PATH' in os.environ,'Run the build command under lake env')
    # Lean resolves a directory by its first name component. Use an overlay
    # so independent CI stages can restore disjoint subsets of the tree.
    common=Path('.lake/build/lib/lean').resolve()
    required=set(x for j in jobs.values() for x in j['imports'] if x not in jobs)
    common_inputs=[]
    for n in sorted(local):
        p=rel(n,'.olean')
        if args.packed_common and n not in required and not (common/p).is_file():
            continue
        require((common/p).is_file(),'Build common imports first: '+n)
        if args.packed_common:
            common_inputs.append((n,digest(common/p)))
        link(common/p,lib/p)
        for suffix in ('.olean.server','.olean.private','.ir'):
            q=rel(n,suffix)
            if (common/q).is_file():
                link(common/q,lib/q)
    env=dict(os.environ,LEAN_NUM_THREADS='1',LEAN_PATH=str(lib)+os.pathsep+os.environ['LEAN_PATH'])
    tool=subprocess.check_output(['lean','--version'],text=True).strip()
    identity=[manifest,tool,sorted(local.items()),common_inputs]+[digest(Path(n)) for n in
                ('lean-toolchain','lakefile.toml','lake-manifest.json')]
    context=sha256(json.dumps(identity).encode()).hexdigest()
    command=['lean'] if not args.guard else [sys.executable,'-B',str(args.guard)]
    command+=['-j1','-s131072','-M'+str(args.memory)]
    from grid_pressure import Pressure
    pressure=Pressure(args,key,jobs,len(needed))
    pressure.label=f"Chart {cfg.get('rank',6)}/{key}"
    checkpoint=time.monotonic()+60*args.checkpoint_minutes if args.checkpoint_minutes else None
    signatures={}
    def run(m):
        j=jobs[m]
        obj=cache/mapping[m]/rel(m,'.olean')
        stamp=obj.with_suffix('.json')
        inp=root/'src'/rel(m)
        identity=[context, m, j['sha256'], [(d,signatures[d]) for d in j['deps']]]
        claim=sha256(json.dumps(identity).encode()).hexdigest()
        if stamp.is_file() and obj.is_file():
            data=json.loads(stamp.read_text())
            if data.get('input')==claim and data.get('output')==digest(obj):
                link(obj,lib/rel(m,'.olean'))
                return data['output'],True
        require(m in allowed and args.mode!='verify',f'Missing or stale {mapping[m]} cache: {m}')
        obj.parent.mkdir(parents=True,exist_ok=True)
        log=logs/(m+'.log')
        start=time.monotonic()
        print('checking',mapping[m],j['role'],m,flush=True)
        isolated=bool(args.solo_memory and m in pressure.exclusive)
        limit=args.solo_memory if isolated else args.memory
        child=[*command[:-1],f'-M{limit}']
        with log.open('w') as out:
            status=pressure.execute(m,[*child,'-R',str(root/'src'),'-o',str(obj),str(inp)],
                                    env,out,args.timeout)
        if status is None:
            return None
        transcript=log.read_text()
        if (args.solo_memory and not isolated and status and
            (status in (-9,137) or re.search('out of memory|memory limit|maximum memory',transcript,re.I))):
            print(f'::warning::Retrying {m} in an isolated Lean process with a higher ceiling',flush=True)
            return None
        require(status==0 and obj.is_file() and obj.stat().st_size,
                f'{m} exited {status}: {transcript[-620:]}')
        safe(transcript)
        require(digest(inp)==j['sha256'],'Source changed while checking '+m)
        data={'input':claim,'output':digest(obj)}
        tmp=stamp.with_suffix('.tmp')
        tmp.write_text(json.dumps(data)+'\n')
        tmp.replace(stamp)
        link(obj,lib/rel(m,'.olean'))
        print('accepted',m,round(time.monotonic()-start,1),'seconds',flush=True)
        return data['output'],False

    todo=set(needed)
    future={}
    cached=0
    priority=Counter()
    for m in reversed(jobs):
        if m in needed:
            priority[m]+=jobs[m]['weight']
            for dep in jobs[m]['deps']:
                priority[dep]=max(priority[dep],priority[m])
    idle_since=None
    with pressure, ThreadPoolExecutor(max_workers=args.jobs) as pool:
        while todo or future:
            pressure.tick(len(signatures),cached)
            pause=checkpoint is not None and time.monotonic()>=checkpoint
            if pause and not future:
                # Complete records only. The workflow requires strictly more
                # verified receipts and the next window checks all of them.
                print(f'::notice::{pressure.label} stopping between modules after '
                      f'{len(signatures)} checks, {cached} reused, {len(todo)} still pending',flush=True)
                raise SystemExit(124)
            ready=[m for m in todo if all(d in signatures for d in jobs[m]['deps'])]
            free=args.pool-sum(pressure.reserve(m) for m in future.values())
            for m in sorted(ready,key=lambda x:(-priority[x],x)):
                if pause or len(future)==args.jobs:
                    break
                if not pressure.allow(m,set(future.values()),free):
                    continue
                todo.remove(m)
                free-=pressure.reserve(m)
                future[pool.submit(run,m)]=m
            if not future:
                require(ready,'Dependency cycle')
                if idle_since is None:
                    idle_since=time.monotonic()
                require(time.monotonic()-idle_since<90,'No available memory to launch Lean. '+pressure.msg)
                time.sleep(1)
                continue
            idle_since=None
            for f in wait(future,timeout=0.32 if args.solo_memory else 1,return_when=FIRST_COMPLETED).done:
                name=future.pop(f)
                result=f.result()
                if result is None:
                    require(name not in pressure.exclusive,'Repeated resource failure for '+name)
                    pressure.exclusive.add(name)
                    priority[name]=max(priority.values())+1
                    todo.add(name)
                    continue
                sig,hit=result
                signatures[name]=sig
                cached+=int(hit)
        pressure.tick(len(signatures),cached,force=True)
    require(set(signatures)==needed,'Some proof files were missed')
    print('Accepted',len(needed),'modules including',cached,'cached inputs',flush=True)
    if complete:
        verify_join(cfg,command,env,args.timeout)


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('mode', choices=['dependencies','common','stats','all','seed','feeder','base','worker','join','verify'])
    parser.add_argument('folder', type=Path)
    parser.add_argument('--jobs', type=int, default=4)
    parser.add_argument('--shards', type=int, default=1)
    parser.add_argument('--shard', type=int, default=0)
    parser.add_argument('--feeders',type=int,default=0,
                        help='optionally put packets, pools and parity leaves in N independent jobs')
    parser.add_argument('--target', action='append')
    parser.add_argument('--memory',type=int,default=3300)
    parser.add_argument('--solo-memory',type=int,default=0,
                        help='use a higher Lean memory ceiling only for an exclusive process')
    parser.add_argument('--checkpoint-minutes',type=int,default=0,
                        help='stop dispatching after this many minutes and return 124 between modules')
    parser.add_argument('--timeout',type=int,default=3600)
    parser.add_argument('--pool',type=int,default=13900,help='total estimated memory budget in MiB')
    parser.add_argument('--packed-common',action='store_true',
                        help='local builds with packed dependencies, bind receipts to their object hashes')
    parser.add_argument('--guard',type=Path,help='local optional subprocess monitor')
    args=parser.parse_args()
    require((args.solo_memory==0 or args.solo_memory>=args.memory) and
            (args.checkpoint_minutes==0 or 0<args.checkpoint_minutes and args.mode=='all'),
            'Bad isolated memory or checkpoint interval')
    lanes=args.feeders if args.mode=='feeder' else args.shards
    require(0<=args.shard<lanes and min(args.jobs,args.pool,args.timeout,args.memory)>0
            and args.feeders>=0, 'Invalid runner limits')
    cfg=details(args.folder)
    jobs=cfg['jobs']
    mapping=split(jobs,args.shards,args.feeders)
    if args.mode=='stats':
        return report(jobs,mapping,args.jobs)
    roots,local,math=external(jobs)
    if args.mode=='dependencies':
        return subprocess.run(['lake','exe','cache','get',*math],check=True)
    if args.mode=='common':
        return subprocess.run(['lake','build',*['+'+n+':olean' for n in roots]],check=True)
    check(args,cfg,local,mapping)


if __name__=='__main__':
    try:
        main()
    except Exception as exc:
        details = ' '.join(str(exc).split())[:950].replace('%', '%25')
        print(f'::error::{type(exc).__name__} {details}', flush=True)
        raise
