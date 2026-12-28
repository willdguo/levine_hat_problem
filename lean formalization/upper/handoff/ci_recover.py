"""Recover exactly one failed foundation group using the original cache format."""
from pathlib import Path
import os
import re
import signal
import subprocess
import sys
import time

import ci_branches as b

GROUPS = (*b.BRANCHES, 'join')
MARKER = Path(__file__).with_name('ci_recover.tsv')


def read_target():
    name, attempt = MARKER.read_text().strip().split('\t')
    b.require(name in GROUPS and re.fullmatch(r'[1-9][0-9]*', attempt), 'Invalid recovery request')
    return name


def mebibytes(path):
    try:
        return int(Path(path).read_text()) // 2**20
    except (FileNotFoundError, ValueError):
        return 0


def fields(path):
    try:
        text = Path(path).read_text()
    except (FileNotFoundError, ProcessLookupError):
        return {}
    return {k: int(n)//1024 for k,n in re.findall(r'(?m)^(\w+):\s+(\d+) kB', text)}


def lean_budget():
    physical = fields('/proc/meminfo').get('MemTotal', 15000)
    limit = mebibytes('/sys/fs/cgroup/memory.max')
    total = min(physical, limit or physical)
    b.require(total >= 4096, f'Insufficient memory on this runner ({total} MiB)')
    return min(10500, total - max(2048, total // 4))


class Progress:
    def __init__(self, group, count):
        self.group, self.count = group, count
        self.done, self.last, self.active = 0, 'none', 'initialization'
        self.child, self.last_report = None, 0.0
        self.started = time.monotonic()

    def report(self, force=False, severity='notice'):
        now = time.monotonic()
        if not force and now-self.last_report < 55:
            return
        self.last_report = now
        proc = fields(f'/proc/{self.child.pid}/status') if self.child else {}
        free = fields('/proc/meminfo').get('MemAvailable', '?')
        print(f'::{severity}::{self.group} {self.done}/{self.count} complete. '
              f'Last {self.last}. Active {self.active} for {now-self.started:.0f}s. '
              f'RSS {proc.get("VmRSS",0)} MiB, anonymous {proc.get("RssAnon",0)} MiB, '
              f'available {free} MiB.', flush=True)

    def stop(self, signum, frame):
        self.report(True, 'error')
        if self.child and self.child.poll() is None:
            self.child.terminate()
        raise SystemExit(128 + signum)


def execute(progress, command, log, timeout):
    with log.open('w') as out:
        progress.child = child = subprocess.Popen(command, stdout=out, stderr=subprocess.STDOUT)
        try:
            while child.poll() is None:
                progress.report()
                if time.monotonic()-progress.started > timeout:
                    raise TimeoutError(f'{progress.active} exceeded {timeout} seconds')
                try:
                    child.wait(timeout=4)
                except subprocess.TimeoutExpired:
                    pass
        finally:
            if child.poll() is None:
                child.kill()
                child.wait()
            progress.child = None
    report = log.read_text(errors='replace')
    if child.returncode or re.search(r"\b(?:sorry|sorryAx|native_decide|admit)\b|error:", report):
        print(report[-5000:], flush=True)
        detail = ' '.join(report[-700:].split()).replace('%','%25')
        raise RuntimeError(f'{progress.active} exited {child.returncode}. {detail}')


def verify(group):
    modules, deps, hashes = b.read_group(group)
    progress = Progress(group, len(modules))
    signal.signal(signal.SIGTERM, progress.stop)
    signal.signal(signal.SIGINT, progress.stop)
    budget = lean_budget()
    print(f'::notice::{group} using one Lean process, {budget} MiB Lean allocation limit.', flush=True)
    os.environ['LEAN_PATH'] = str(b.LIB.resolve()) + os.pathsep + os.environ['LEAN_PATH']
    log = Path('.lake/recovery-last.log')
    try:
        # The original inventory validates every dependency in this order.
        for module in modules:
            progress.active, progress.started = module, time.monotonic()
            dest = b.obj(module)
            b.require(not dest.exists() and not dest.is_symlink(), f'Unexpected prior object {dest}')
            for dep in deps[module]:
                b.require(b.obj(dep).is_file(), f'Missing prerequisite {dep} for {module}')
            dest.parent.mkdir(parents=True,exist_ok=True)
            command = ['lean', '-j1', '-s131072', f'-M{budget}', '-R', '.', '-o', str(dest), str(b.source(module))]
            print('+', module, flush=True)
            execute(progress, command, log, 3600)
            b.require(dest.is_file() and dest.stat().st_size, f'Missing verified output {dest}')
            progress.done += 1
            progress.last = module
            print(f'[{progress.done}/{len(modules)}] {module} {time.monotonic()-progress.started:.1f}s', flush=True)
        if group == 'join':
            progress.active, progress.started = 'foundational axiom reports', time.monotonic()
            progress.report(True)
            b.audit_join()
        progress.active, progress.started = 'source validation and compression', time.monotonic()
        progress.report(True)
        b.require(b.read_group(group)[2] == hashes, 'Sources changed during verification')
        b.pack(group,modules,hashes)
        archive = Path(f'.lake/foundation-{group}.tar.zst')
        print(f'::notice::Verified {group} with {len(modules)} Lean modules. '
              f'{archive.stat().st_size} bytes, SHA256 {b.digest(archive)}.', flush=True)
    except Exception as exc:
        progress.report(True, 'error')
        print('::error::'+' '.join(str(exc).split())[:850], flush=True)
        raise


if __name__=='__main__':
    target = read_target()
    if sys.argv[1:] == ['target']:
        print(f'::notice::Requested foundation recovery for {target}.', flush=True)
        with open(os.environ['GITHUB_OUTPUT'],'a') as out:
            print('group='+target,file=out)
    elif sys.argv[1:] == ['verify']:
        b.require(target == os.environ['FOUNDATION_GROUP'], 'Recovery target mismatch')
        verify(target)
    else:
        sys.exit('Expected target or verify')
