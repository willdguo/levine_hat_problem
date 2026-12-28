"""Linux host and cgroup v2 pressure signals for the Lean DAG runner.

Sampling only affects scheduling. A stopped child never supplies an object
receipt. Its entire module must finish successfully on a later isolated run.
"""
from pathlib import Path
from collections import Counter
from dataclasses import dataclass
from threading import RLock
import os
import re
import signal
import subprocess
import sys
import time

MIB=1<<20
UNBOUNDED=1<<40


def read(path):
    try:
        return path.read_text().strip()
    except (OSError,UnicodeError):
        return ''


def fields(path):
    return {k:int(v) for k,v in re.findall(r'(?m)^([\w.]+):?\s+(\d+)',read(path))}


def as_mib(path,default=None):
    t=read(path)
    return int(t)//MIB if t.isdigit() else default


def cgroups(proc,cgroup):
    """The task may be in a delegated slice with a limit on its parent."""
    leaf=cgroup
    for line in read(proc/'self/cgroup').splitlines():
        if line.startswith('0::'):
            target=(cgroup/line[3:].lstrip('/')).resolve()
            if target.is_relative_to(cgroup.resolve()) and target.is_dir():
                leaf=target
            break
    found=[]
    while True:
        if (leaf/'memory.current').is_file():
            found.append(leaf)
        if leaf==cgroup or leaf.parent==leaf:
            break
        leaf=leaf.parent
    return found


def psi(path):
    m=re.search(r'(?m)^full avg10=([0-9.]+)',read(path))
    return float(m[1]) if m else 0.0


@dataclass
class Snapshot:
    available: int
    soft: int
    host: int
    swap: int
    current: int
    limit: int
    peak: int
    events: Counter
    stall: float

    def summary(self):
        avail=str(self.available) if self.available!=UNBOUNDED else 'unknown'
        cap=str(self.limit) if self.limit!=UNBOUNDED else 'max'
        return (f'MiB available={avail} host={self.host} swap={self.swap} '
                f'cgroup={self.current}/{cap} peak={self.peak} '
                f'oom={self.events["oom"]} kills={self.events["oom_kill"]} '
                f'high={self.events["high"]} max_events={self.events["max"]} '
                f'full_psi_10s={self.stall:.2f}')


def snapshot(proc,groups):
    h=fields(proc/'meminfo')
    host=h.get('MemAvailable',-1024)//1024
    free=host if host>=0 else UNBOUNDED
    soft=limit=UNBOUNDED
    current=peak=0
    events=Counter()
    stall=psi(proc/'pressure/memory')
    tight=UNBOUNDED
    for i,g in enumerate(groups):
        now=as_mib(g/'memory.current')
        if now is None:
            continue
        cap=as_mib(g/'memory.max',UNBOUNDED)
        high=as_mib(g/'memory.high',UNBOUNDED)
        # memory.current includes cold filesystem pages. Discount only the
        # inactive portion, reserving another 10% of that cache as a margin.
        inactive=min(now,fields(g/'memory.stat').get('inactive_file',0)//MIB)
        working=now-9*inactive//10
        if cap!=UNBOUNDED:
            free=min(free,cap-working)
        if high!=UNBOUNDED:
            soft=min(soft,high-working)
        if i==0 or cap-working<tight:
            tight=cap-working
            current,limit=now,cap
            peak=as_mib(g/'memory.peak',now)
        # memory.events is hierarchical. Report the maximum across slices
        # rather than counting the same kill once per ancestor.
        events|=Counter(fields(g/'memory.events'))
        stall=max(stall,psi(g/'memory.pressure'))
    return Snapshot(free,soft,host,h.get('SwapFree',0)//1024,current,limit,peak,events,stall)


def report(kind,text):
    clean=' '.join(text.split()).replace('%','%25')
    print(f'::{kind}::{clean[:950]}',flush=True)


@dataclass
class Child:
    process: object
    start: float
    rss: int=0
    peak: int=0
    anonymous: int=0
    stopped: str=''
    parallel: bool=False


class Pressure:
    """Track only subprocesses launched by this scheduler instance."""
    def __init__(self,args,key,jobs,total,proc=Path('/proc'),cgroup=Path('/sys/fs/cgroup')):
        self.enabled=sys.platform.startswith('linux') and args.guard is None
        self.conservative=bool(getattr(args,'solo_memory',0))
        self.label=f'Chart 6/{key}'
        self.proc=proc
        self.groups=cgroups(proc,cgroup) if self.enabled else []
        self.jobs=jobs
        self.total=total
        self.lock=RLock()
        self.children={}
        self.exclusive=set()
        if self.conservative:
            # A direct kernel reduction can consume several GiB in seconds.
            # Wide signed packets are also safer in a process of their own.
            self.exclusive.update(n for n,j in jobs.items() if
                                  j['role']=='direct' or
                                  (j['role']=='packet' and j['reserve']>=5300))
        self.peak=Counter()
        self.cooldown=self.last=self.last_sample=self.critical_since=0.0
        self.start=time.monotonic()
        self.events=Counter()
        self.msg=self.label
        self.state=None
        self.old_handler=None

    def __enter__(self):
        self.install()
        return self

    def __exit__(self,exc_type,exc,tb):
        self.close()

    def install(self):
        if not self.enabled:
            return
        self.state=snapshot(self.proc,self.groups)
        self.events=self.state.events
        self.old_handler=signal.getsignal(signal.SIGTERM)
        def terminated(sig,frame):
            kind='warning' if time.monotonic()-self.start>280*60 else 'error'
            text=f'::{kind}::SIGTERM received by Lean scheduler. Last sample: {self.msg}\n'
            os.write(1,text[:1050].encode())
            signal.signal(sig,signal.SIG_DFL)
            os.kill(os.getpid(),sig)
        signal.signal(signal.SIGTERM,terminated)

    def close(self):
        if self.old_handler is not None:
            signal.signal(signal.SIGTERM,self.old_handler)
            self.old_handler=None

    def reserve(self,name):
        job=self.jobs[name]
        return max(job['reserve'], int(self.peak[job['role']]*1.12))

    def allow(self,name,outstanding,free):
        if outstanding and (name in self.exclusive or self.exclusive.intersection(outstanding)):
            return False
        if not self.enabled:
            return not outstanding or self.jobs[name]['reserve']<=free
        if not outstanding:
            return self.state.available>=(6500 if name in self.exclusive and self.conservative else 2200)
        s=self.state
        if (time.monotonic()<self.cooldown or s.stall>=1.0 or
                name in self.exclusive or self.exclusive.intersection(outstanding)):
            return False
        with self.lock:
            growth=sum(max(0,self.reserve(m)-(self.children[m].anonymous if m in self.children else 0))
                       for m in outstanding)
        headroom=4000 if self.conservative else 2200
        return self.reserve(name)<=min(free,s.available-headroom-growth,s.soft-768-growth)

    def tick(self,done,cached,force=False):
        if not self.enabled:
            return
        now=time.monotonic()
        if not force and now-self.last_sample<(0.28 if self.conservative else 0.65):
            return
        self.last_sample=now
        s=self.state=snapshot(self.proc,self.groups)
        changed=s.events-self.events
        self.events=s.events
        danger=(s.available<(3600 if self.conservative else 1450) or (s.available<4400 and s.stall>=4.0)
                or changed['oom'] or changed['oom_kill'])
        if s.available<700:
            self.critical_since=self.critical_since or now
        else:
            self.critical_since=0.0
        if s.available<2500 or s.soft<550 or changed['high'] or danger:
            self.cooldown=now+45
        labels=[]
        with self.lock:
            live=[]
            for name,child in self.children.items():
                if child.process.poll() is not None:
                    continue
                status=fields(self.proc/str(child.process.pid)/'status')
                child.rss=status.get('VmRSS',0)//1024
                child.anonymous=status.get('RssAnon',0)//1024
                child.peak=max(child.peak,child.rss,status.get('VmHWM',0)//1024)
                role=self.jobs[name]['role']
                self.peak[role]=max(self.peak[role],child.peak)
                labels.append(f'{role}/{name.rsplit(".",1)[-1]} age={int(now-child.start)}s '
                              f'rss={child.rss} peak={child.peak}')
                if not child.stopped:
                    live.append((name,child))
            self.msg=(f'{self.label} completed={done}/{self.total} reused={cached} '
                      f'elapsed={int(now-self.start)}s {s.summary()} '
                      f'active={", ".join(labels) or "none"}')
            if force or not self.last or now-self.last>=(120 if self.conservative else 210):
                self.last=now
                peaks=' '.join(f'{r}:{n}' for r,n in self.peak.most_common(6))
                report('notice',self.msg+' role peaks '+peaks)
            if changed['oom'] or changed['oom_kill']:
                report('warning',self.msg+' cgroup reported a new OOM event')
            if danger and len(live)>1:
                name,child=max(live,key=lambda item:item[1].start)
                report('warning',self.msg+' stopping newest Lean child for an isolated retry: '+name)
                child.stopped='retry'
                child.process.kill()
                self.cooldown=now+120
            elif len(live)==1 and self.critical_since and now-self.critical_since>=2:
                name,child=live[0]
                report('error',self.msg+' sustained critical pressure in a single Lean job: '+name)
                child.stopped='critical'
                child.process.kill()

    def execute(self,name,command,env,out,timeout):
        if not self.enabled:
            return subprocess.run(command,env=env,stdout=out,stderr=subprocess.STDOUT,timeout=timeout).returncode
        start=time.monotonic()
        with self.lock:
            p=subprocess.Popen(command,env=env,stdout=out,stderr=subprocess.STDOUT)
            child=Child(p,start,parallel=bool(self.children))
            for other in self.children.values():
                other.parallel=True
            self.children[name]=child
        try:
            try:
                status=p.wait(timeout=timeout)
            except subprocess.TimeoutExpired:
                p.kill()
                p.wait()
                raise RuntimeError(f'Lean timed out at {name} after {timeout}s, {self.msg}')
        finally:
            with self.lock:
                del self.children[name]
        if child.stopped=='critical':
            raise RuntimeError(f'Insufficient memory for {name} alone. {self.msg}')
        if child.stopped=='retry' or (status in (-9,137) and child.parallel and name not in self.exclusive):
            report('warning',f'{self.label} retrying {name} alone after child status {status}. {self.msg}')
            return None
        if status:
            report('error',f'{self.label} {self.jobs[name]["role"]} {name} failed with {status} '
                   f'child peak={child.peak} MiB. '+snapshot(self.proc,self.groups).summary())
        return status
