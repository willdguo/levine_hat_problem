"""Check chart 5/47 with the standard rank-five audits and exact intermediate receipts."""
from concurrent.futures import ThreadPoolExecutor, wait, FIRST_COMPLETED
from hashlib import sha256
from pathlib import Path
import hashlib
import json
import os
import re
import subprocess
import sys
import tarfile
import time

HERE = Path(__file__).resolve().parent
MANIFEST = HERE / 'ci_retry_rows_forty.json'
INPUTS = HERE / 'ci_rows_forty'
TOOLS = HERE / 'r5retry'
sys.path.insert(0, str(TOOLS))
import ci_five as ci
import ci_fixed as fixed
from cache_identity import identifier

FIXED = 'Levine.FixedSpaces.'
STAGES = ('base', 'tail', 'finish')
CAP = {'base': 84_000_000, 'tail': 62_000_000}


def digest(path):
    with path.open('rb') as src:
        return hashlib.file_digest(src, 'sha256').hexdigest()


def checked_record():
    if (Path(ci.split.__file__).resolve() != TOOLS / 'rank5_parallel.py'
            or Path(fixed.__file__).resolve() != HERE / 'ci_fixed.py'
            or Path(ci.__file__).resolve() != HERE / 'ci_five.py'):
        raise ValueError('Wrong rank-five tools')
    if os.environ.get('CASE_KEY') != '47':
        raise ValueError('Unexpected case number')
    os.environ['CASE_SHARDS'] = '1'
    record, = ci.load_manifest(MANIFEST, 0)
    if (record['key'] != 47 or record['family'] != 'rows' or record['fixed'] != 1357
            or record['modules'] != 463 or not 0 < record['budget'] <= 175_000_000):
        raise ValueError('Unexpected chart inventory or storage budget')
    identity = identifier(record, TOOLS, HERE.parent/'Levine', HERE/'page_guide.py')
    if record['cache'] != identity:
        raise ValueError('The graph, certificates or producer changed')
    return record


def partition(graph):
    parts = {stage: set() for stage in STAGES}
    for name in graph:
        local = re.fullmatch(r'Levine\.FixedSpaces\.Chart5_47Local(\d+)', name)
        if local:
            stage = 'base' if int(local[1]) < 400 else 'tail'
        elif name.startswith(FIXED) and not re.search('Routes|Index|Relabel', name):
            stage = 'base'
        else:
            stage = 'finish'
        parts[stage].add(name)
    if [len(parts[s]) for s in STAGES] != [1045, 257, 518]:
        raise ValueError('Changed checkpoint partition')
    done = set()
    for stage in STAGES:
        done |= parts[stage]
        if any(not graph[m] <= done for m in parts[stage]):
            raise ValueError('Out of order dependency at '+stage)
    return parts


def archive(stage):
    return Path('.lake') / ('forty-' + stage + '.tar.zst')


def receipt(stage):
    return ci.STAGE / ('forty-' + stage + '.json')


def save(stage, record, outputs):
    """Publish only Lean-checked .olean objects, with a digest for each exact module."""
    path = archive(stage)
    info = receipt(stage)
    ci.put(info, json.dumps(dict(stage=stage, source=record, objects=outputs), sort_keys=True)+'\n')
    with subprocess.Popen(['zstd', '-15', '-T2', '--long=26', '-o', str(path)],
                          stdin=subprocess.PIPE) as process:
        with process.stdin, tarfile.open(fileobj=process.stdin, mode='w|', dereference=True) as bundle:
            bundle.add(info, arcname=info.name, recursive=False)
            for name in sorted(outputs):
                source = ci.obj(name)
                if source.is_symlink() or not source.is_file() or digest(source) != outputs[name]:
                    raise ValueError('Object changed before packaging '+name)
                bundle.add(source, arcname=name+'.olean', recursive=False)
        if process.wait():
            raise RuntimeError('Compression failed')
    if not 0 < path.stat().st_size < CAP[stage]:
        raise ValueError('Oversized partial archive '+stage)
    return digest(path)


def restore(stage, record, expected, checksum):
    """Require an exact archive from a successful upstream job in this workflow run."""
    path = archive(stage)
    if (not 0 < path.stat().st_size < CAP[stage] or digest(path) != checksum):
        raise ValueError('Corrupt partial archive '+stage)
    with subprocess.Popen(['zstd','-d','-c','--long=26',str(path)], stdout=subprocess.PIPE) as child:
        with child.stdout, tarfile.open(fileobj=child.stdout, mode='r|') as bundle:
            def consume(name):
                item = bundle.next()
                if (item is None or item.name != name or not item.isreg()
                        or not 0 < item.size <= 256*2**20):
                    raise ValueError('Unexpected checkpoint entry '+name)
                return bundle.extractfile(item).read()
            info = json.loads(consume(receipt(stage).name))
            outputs = info['objects']
            if info['source'] != record or info['stage'] != stage or set(outputs) != expected:
                raise ValueError('Incomplete or incorrect checkpoint '+stage)
            for name in sorted(expected):
                data = consume(name+'.olean')
                if sha256(data).hexdigest() != outputs[name]:
                    raise ValueError('Checkpoint digest failed '+name)
                target = ci.obj(name)
                target.parent.mkdir(parents=True, exist_ok=True)
                if target.is_symlink():
                    raise ValueError('Unexpected symlink '+name)
                target.write_bytes(data)
            if bundle.next() is not None:
                raise ValueError('Unexpected extra checkpoint entries')
            child.stdout.read()
        if child.wait():
            raise ValueError('Checkpoint decompression failed')
    return outputs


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


def build(graph, sizes, prior, targets):
    """Schedule at most two normal workers. Retry a watchdog stop only in isolation."""
    weights = {}
    for mod in reversed(graph):
        weights[mod] = weights.get(mod, 0) + 1 + sizes[mod]//40000
        for dep in graph[mod]:
            weights[dep] = max(weights.get(dep, 0), weights[mod])
    waiting = {m: graph[m] for m in graph if m in targets}
    single = {m for m in waiting if m.endswith(('Chart5_47Index','Local578','_RoutesData'))}
    finished = dict(prior)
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
    if finished.keys() != prior.keys() | targets:
        raise ValueError('Incomplete stage')
    return {m: finished[m] for m in targets}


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
    if mode not in STAGES:
        raise ValueError('Unknown stage')
    graph,sizes,_ = fixed.plan(record, INPUTS, ci.put)
    parts = partition(graph)
    outputs = {}
    for s in STAGES[:STAGES.index(mode)]:
        outputs.update(restore(s, record, parts[s], os.environ['SHA_'+s.upper()]))
    fresh = build(graph, sizes, outputs, parts[mode])
    if mode != 'finish':
        checksum = save(mode, record, fresh)
        with Path(os.environ['GITHUB_OUTPUT']).open('a') as out:
            out.write('receipt='+checksum+'\n')
    else:
        outputs.update(fresh)
        if outputs.keys() != graph.keys():
            raise ValueError('Incomplete final chart')
        ci.audit([47])
        ci.put(ci.STAGE/'47.verified',json.dumps(outputs, sort_keys=True)+'\n')
        print('::notice::Verified all 1820 modules for 5/47',flush=True)


if __name__ == '__main__':
    try:
        main()
    except Exception as exc:
        detail = ' '.join(str(exc).split())[:950].replace('%', '%25')
        print(f'::error::{type(exc).__name__} {detail}',flush=True)
        raise
