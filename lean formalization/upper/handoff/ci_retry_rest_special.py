"""Check chart 5/173 with two workers, a serial recovery path and both standard audits."""
from concurrent.futures import ThreadPoolExecutor, wait, FIRST_COMPLETED
from pathlib import Path
import hashlib
import json
import os
import re
import subprocess
import sys
import time

HERE = Path(__file__).resolve().parent
MANIFEST = HERE / 'ci_retry_rest_special.json'
INPUTS = HERE / 'ci_rest_special'
TOOLS = HERE / 'r5retry'
sys.path.insert(0, str(TOOLS))
import ci_five as ci
import ci_fixed as fixed
from cache_identity import identifier

def digest(path):
    with path.open('rb') as src:
        return hashlib.file_digest(src, 'sha256').hexdigest()


def checked_record():
    if (Path(ci.split.__file__).resolve() != TOOLS / 'rank5_parallel.py'
            or Path(fixed.__file__).resolve() != HERE / 'ci_fixed.py'
            or Path(ci.__file__).resolve() != HERE / 'ci_five.py'):
        raise ValueError('Wrong rank-five tools')
    if os.environ.get('CASE_KEY') != '173':
        raise ValueError('Unexpected case number')
    os.environ['CASE_SHARDS'] = '1'
    record, = ci.load_manifest(MANIFEST, 0)
    if (record['key'] != 173 or record['family'] != 'rest' or record['fixed'] != 864
            or record['modules'] != 94 or not 0 < record['budget'] <= 175_000_000):
        raise ValueError('Unexpected chart inventory or storage budget')
    identity = identifier(record, TOOLS, HERE.parent/'Levine', HERE/'page_guide.py')
    if record['cache'] != identity:
        raise ValueError('The graph, certificates or producer changed')
    return record


def solo(module):
    """The same checks as ci.compile_one, with one active Lean child and a larger limit."""
    source, target = ci.location(module), ci.obj(module)
    target.parent.mkdir(exist_ok=True, parents=True)
    log = ci.location(module, ci.STAGE/'logs', '.log')
    log.parent.mkdir(exist_ok=True, parents=True)
    start = time.monotonic()
    peak = 0
    with log.open('w') as handle:
        child = subprocess.Popen(['lean','-j1','-s131072','-M8700','-R',str(ci.SRC.resolve()),
                                   '-o',str(target.resolve()),str(source.resolve())],
                                  stdout=handle, stderr=subprocess.STDOUT)
        try:
            while child.poll() is None:
                peak = max(peak, ci.rss(child.pid))
                if peak > 11000*1024:
                    raise RuntimeError(f'{module} exceeded solo RSS limit at {peak//1024} MiB')
                try:
                    child.wait(timeout=.5)
                except subprocess.TimeoutExpired:
                    pass
        finally:
            if child.poll() is None:
                child.kill()
                child.wait()
    report = log.read_text()
    if child.returncode or not target.is_file() or re.search(r'\b(sorry|sorryAx|admit|error)\b', report):
        print(report[:1200], flush=True)
        raise RuntimeError(f'Lean rejected {module} (exit {child.returncode})')
    print(f'Accepted {module} solo after {time.monotonic()-start:.1f}s, peak {peak//1024} MiB', flush=True)
    return digest(target)


def build(graph, sizes):
    """Schedule at most two normal workers. Retry a watchdog stop only in isolation."""
    weights = {}
    for mod in reversed(graph):
        weights[mod] = weights.get(mod, 0) + 1 + sizes[mod]//40000
        for dep in graph[mod]:
            weights[dep] = max(weights.get(dep, 0), weights[mod])
    waiting = graph.copy()
    single = {m for m in waiting if m.endswith(('Chart5_173Index','Local290','_RoutesData'))}
    finished = {}
    running = {}
    with ThreadPoolExecutor(max_workers=2) as pool:
        while waiting or running:
            ready = [m for m in waiting if waiting[m] <= finished.keys()]
            ready.sort(key=lambda m: (m not in single, -weights[m], -sizes[m]))
            if ready and ready[0] in single:
                if not running:
                    m = ready[0]
                    del waiting[m]
                    finished[m] = solo(m)
                    continue
            else:
                for m in ready[:2-len(running)]:
                    del waiting[m]
                    running[pool.submit(ci.compile_one, m)] = m
            if not running:
                raise ValueError('No available proof dependency')
            done, _ = wait(running, return_when=FIRST_COMPLETED)
            for future in done:
                name = running.pop(future)
                try:
                    finished[name] = future.result()
                except RuntimeError as exc:
                    if 'exceeded the resident memory limit' not in str(exc):
                        raise
                    print('Retrying alone after a watchdog stop '+name, flush=True)
                    single.add(name)
                    waiting[name] = graph[name]
    return finished


def main():
    mode, = sys.argv[1:]
    record = checked_record()
    if mode in ('cache','quota'):
        print(record['cache' if mode == 'cache' else 'budget'])
        return
    if mode in ('prepare','dependencies','common','join'):
        sys.argv = [sys.argv[0], mode, '--manifest',str(MANIFEST),'--shard','0',
                    '--inputs',str(INPUTS),'--workers','2']
        fixed.main()
        return
    if mode != 'verify':
        raise ValueError('Unknown workflow action')
    graph, sizes, _ = fixed.plan(record, INPUTS, ci.put)
    outputs = build(graph, sizes)
    if len(outputs) != 958 or outputs.keys() != graph.keys():
        raise ValueError('Incomplete final chart')
    ci.audit([173])
    ci.put(ci.STAGE/'173.verified',json.dumps(outputs, sort_keys=True)+'\n')
    print('::notice::Verified all 958 modules for 5/173',flush=True)


if __name__ == '__main__':
    try:
        main()
    except Exception as exc:
        detail = ' '.join(str(exc).split())[:950].replace('%', '%25')
        print(f'::error::{type(exc).__name__} {detail}',flush=True)
        raise
