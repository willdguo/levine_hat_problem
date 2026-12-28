"""Check all supplemental proof modules against the exact foundation base."""
from pathlib import Path
import hashlib
import os
import re
import signal
import subprocess
import sys
import time

import ci_branches as b
from ci_foundation import HANDOFF, IMPORTS, require

GROUP = 'support'
PLAN = HANDOFF / 'ci_supportcache.tsv'
SOFTWARE = ('ci_base.tsv', 'ci_foundation.py', 'ci_branches.py', 'ci_supportcache.py')
BASE_KEY = 'a3d59d8faf642f8b89036b1099e8b9c05a1ccbea5bbb96d8a9a12459706d6c39'
ROOT = Path('.lake/support-checks')
b.LIMITS[GROUP] = 190


def notice(msg, severity='notice'):
    print('::' + severity + '::' + str(msg).replace('%','%25').replace('\n','%0A').replace('\r','%0D')[:1800], flush=True)


def plan():
    base, _, roots, original = b.inventory('base')
    key = hashlib.sha256(b''.join(bytes.fromhex(b.digest(HANDOFF/n)) for n in SOFTWARE[:2])).hexdigest()
    require(key == BASE_KEY and len(base) == 920, 'Unexpected foundation base')
    hashes = dict(original)
    hashes[PLAN] = b.digest(PLAN)
    rows = PLAN.read_text().splitlines()
    for n in SOFTWARE:
        h = b.digest(HANDOFF/n)
        require(rows.pop(0) == f'input\t{n}\t{h}', 'Changed driver input ' + n)
        hashes[HANDOFF/n] = h
    deps, available, external = {}, set(base), set(roots)
    for line in rows:
        tag, m, h = line.split('\t')
        require(tag == GROUP and re.fullmatch(r'Levine(?:\.[A-Za-z0-9_]+)+',m) and m not in available,
                'Duplicate or unexpected module ' + m)
        f = b.source(m)
        require(f.is_file() and not f.is_symlink() and b.digest(f) == h, 'Changed source ' + m)
        hashes[f] = h
        imports = IMPORTS.findall(f.read_text())
        deps[m] = [d for d in imports if d.startswith('Levine.')]
        require(set(deps[m]) <= available, 'Unknown or unordered imports for ' + m)
        external.update(d for d in imports if d.startswith(('Mathlib.', 'Batteries.')))
        available.add(m)
    require(len(deps) == 316, 'Expected 316 supplemental modules')
    return base, original, sorted(external), deps, hashes


def prepare():
    base, original, roots, _, _ = plan()
    b.restore('base',base,original)
    notice('Verified the 920 base objects and their pinned source manifest.')
    subprocess.run(['lake','exe','cache','get',*roots],check=True)


def memfields(path):
    try:
        text = Path(path).read_text()
        return {k:int(v)//1024 for k,v in re.findall(r'(?m)^(\w+):\s+(\d+) kB',text)}
    except (FileNotFoundError,ProcessLookupError):
        return {}


def memory():
    mem = memfields('/proc/meminfo')
    total = mem.get('MemTotal',15000)
    free = mem.get('MemAvailable',total)
    # Charge anonymous memory to the limit. The file cache is reclaimable.
    try:
        cap = int(Path('/sys/fs/cgroup/memory.max').read_text())//2**20
        current = int(Path('/sys/fs/cgroup/memory.current').read_text())//2**20
        stats = dict(line.split() for line in Path('/sys/fs/cgroup/memory.stat').read_text().splitlines())
        free = min(free,cap-current+int(stats.get('inactive_file','0'))//2**20)
        total = min(total,cap)
    except (OSError,ValueError):
        pass
    return total,free


def compile_all(deps):
    total,_ = memory()
    require(total >= 4900,'Runner memory below minimum')
    workers = 3 if total >= 13000 else 2 if total >= 8800 else 1
    serial_limit = min(10500,total-max(2000,total//4))
    parallel_limit = min(4200,(total-2200)//workers)
    depth = {m:1 for m in deps}
    for m in reversed(deps):
        for d in deps[m]:
            if d in deps:
                depth[d] = max(depth[d],depth[m]+1)
    large = {m for m in deps if b.source(m).stat().st_size>300000 or len(deps[m])>28}
    pending, done, active, retry = set(deps), set(), {}, set()
    last, last_report = 'none', 0
    throttled = False
    notice(f'Checking {len(deps)} modules with up to {workers} Lean processes. '
           f'{len(large)} scheduled alone. Lean limits {parallel_limit}/{serial_limit} MiB.')
    def stop(sig,frame):
        raise RuntimeError(f'Signal {sig} while checking '+','.join(active))
    signal.signal(signal.SIGTERM,stop)
    signal.signal(signal.SIGINT,stop)
    def start(m,solo):
        limit = serial_limit if solo else parallel_limit
        src,target = b.source(m),b.obj(m)
        require(not target.exists() and not target.is_symlink(),'Existing object '+m)
        for d in deps[m]:
            require(b.obj(d).is_file() and not b.obj(d).is_symlink(),'Missing prerequisite '+d)
        target.parent.mkdir(exist_ok=True,parents=True)
        log = ROOT/(m+'.log')
        cmd = ['lean','-j1','-s131072',f'-M{limit}','-R','.', '-o',str(target),str(src)]
        with log.open('w') as out:
            proc = subprocess.Popen(cmd,stdout=out,stderr=subprocess.STDOUT)
        active[m] = (proc,time.monotonic(),log,solo)
        pending.remove(m)
        print('+',m,'solo' if solo else 'parallel',flush=True)
    try:
        while pending or active:
            now = time.monotonic()
            _,free = memory()
            rss = {m:memfields(f'/proc/{p.pid}/status').get('RssAnon',0) for m,(p,_,_,_) in active.items()}
            if now-last_report >= 55:
                notice(f'Support {len(done)}/{len(deps)} complete. Last {last}. Available {free} MiB. Active '+
                       ', '.join(f'{m} {now-t:.0f}s {rss[m]} MiB anonymous' for m,(_,t,_,_) in active.items()))
                last_report=now
            if len(active)>1 and (free<1450 or sum(rss.values())>total-2100):
                victim = max(active,key=lambda m:rss[m])
                p = active[victim][0]
                if p.poll() is None:
                    notice(f'Memory pressure. Retrying {victim} alone.','warning')
                    p.kill()
                    p.wait()
            for m,(p,t,log,solo) in list(active.items()):
                if p.poll() is None:
                    require(now-t<6300, 'Lean timeout '+m)
                    continue
                del active[m]
                report=log.read_text(errors='replace')
                target=b.obj(m)
                if p.returncode or not target.is_file() or not target.stat().st_size or re.search(
                    r'\b(?:sorry|sorryAx|native_decide|admit)\b|error:',report):
                    if not solo:
                        if target.exists():
                            require(not target.is_symlink(),'Unexpected symlink '+m)
                            target.unlink()
                        pending.add(m)
                        retry.add(m)
                        throttled=True
                        notice(f'{m} exited {p.returncode}. Retrying alone with {serial_limit} MiB. '+report[-500:],'warning')
                        continue
                    print(report[-6000:],flush=True)
                    raise RuntimeError(f'{m} Lean exit {p.returncode}. '+report[-1450:])
                done.add(m)
                last=m
                print(f'[{len(done)}/{len(deps)}] {m} {now-t:.1f}s',flush=True)
            ready = sorted((m for m in pending if all(d not in deps or d in done for d in deps[m])),
                           key=lambda m:(m not in retry,-depth[m],m))
            if not active and not ready:
                require(not pending,'Blocked supplemental import graph')
                break
            if not active and (workers==1 or ready[0] in large|retry or free<4500):
                start(ready[0],True)
            elif not any(v[3] for v in active.values()) and not retry.intersection(ready):
                for m in ready:
                    if len(active)>=(min(workers,2) if throttled else workers):break
                    if active and free < 3200+1100*len(active):break
                    if m not in large:start(m,False)
            time.sleep(0.4)
    finally:
        for p,_,_,_ in active.values():
            if p.poll() is None:p.kill()
            p.wait()
    require(done==set(deps),'Incomplete build')


def verify():
    base, original, _, deps, hashes = plan()
    lib = b.LIB.resolve()
    root = Path('.lake/foundation/base')
    require(b.digest_list(root/'sources.sha256')=={str(p):h for p,h in original.items()},'Changed base receipt')
    before = b.digest_list(root/'objects.sha256')
    require(set(before)=={str(b.obj(m)) for m in base},'Unexpected base objects')
    require({str(p) for p in (b.LIB/'Levine').rglob('*.olean')}==set(before),'Unexpected prior object')
    require(all(not Path(f).is_symlink() and b.digest(Path(f))==h for f,h in before.items()),'Base object mismatch')
    os.environ['LEAN_PATH'] = str(lib)+os.pathsep+os.environ['LEAN_PATH']
    ROOT.mkdir(exist_ok=False,parents=True)
    compile_all(deps)
    require(plan()[-1] == hashes, 'Changed sources during build')
    require(all(b.digest(Path(f))==h for f,h in before.items()),'Changed foundation objects')
    require({str(p) for p in (b.LIB/'Levine').rglob('*.olean')}==set(before)|{str(b.obj(m)) for m in deps},
            'Unexpected supplemental outputs')
    b.pack(GROUP,list(deps),hashes)
    archive=Path('.lake/foundation-support.tar.zst')
    notice(f'Verified 316 supplemental modules. {archive.stat().st_size} bytes, SHA256 {b.digest(archive)}.')


if __name__=='__main__':
    try:
        if sys.argv[1:]==['prepare']:prepare()
        elif sys.argv[1:]==['verify']:verify()
        else:raise ValueError('Expected prepare or verify')
    except Exception as exc:
        notice(str(exc),'error')
        raise
