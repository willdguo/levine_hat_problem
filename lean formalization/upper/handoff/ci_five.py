"""Check independent rank-five graph modules with the Lean kernel.

Dependencies and common are invoked from the project root. The verify and
join steps use lake env. Each job reads its own manifest group. Source,
module and object digests are compared before a combined check.
"""
from argparse import ArgumentParser
from concurrent.futures import ThreadPoolExecutor, wait, FIRST_COMPLETED
from hashlib import sha256
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import time

import rank5_parallel as split

HERE = Path(__file__).resolve().parent
STAGE = Path('.lake/ci-five')
SRC = STAGE/'src'
LIB = Path('.lake/build/lib/lean')
AUDIT = '[propext, Classical.choice, Quot.sound]'


def load_manifest(manifest, shard):
    groups = json.loads(manifest.read_text())
    if len(groups)!=int(os.environ.get('CASE_SHARDS',len(groups))):
        raise ValueError('Workflow and manifest disagree on the number of shards')
    keys = [r['key'] for group in groups for r in group]
    if not (all(isinstance(k,int) and 0 <= k < 10000 for k in keys) and
            0 <= shard < len(groups) and all(groups) and len(keys) == len(set(keys))):
        raise ValueError('Invalid or duplicate chart IDs')
    for record in groups[shard]:
        if any(not re.fullmatch('[0-9a-f]{64}', record[k]) for k in ('source','graph')):
            raise ValueError('Missing input digest')
    return groups[shard]


def location(module, root=SRC, suffix='.lean'):
    return root/Path(*module.split('.')).with_suffix(suffix)


def put(path, text):
    path.parent.mkdir(exist_ok=True, parents=True)
    if path.exists():
        if path.read_text() != text:
            raise ValueError('Changed source '+str(path))
    else:
        path.write_text(text)


def prepare(selected, inputs):
    roots = {'Levine.OrderedGraphIndex'}
    for record in selected:
        k = record['key']
        chart = f'StarBatch5_{k}'
        stem = split.DATA + chart
        path = inputs/(chart+'.lean.gz')
        source = split.read(k,path)
        suffix = f'\n#print axioms Levine.ChartWalshPrice.StarBatch5_{k}.index\n'
        if sha256((source+suffix).encode()).hexdigest() != record['source']:
            raise ValueError(f'Source digest mismatch in 5/{k}')
        graph = sha256()
        names = []
        for name, body in split.validate(k,split.modules(k,source)):
            graph.update(name.encode()+b'\0'+body.encode()+b'\0')
            put(location(name), body)
            names.append(name)
            roots.update(m for m in split.dependencies(body) if not m.startswith(stem+'Parts.'))
        if graph.hexdigest() != record['graph'] or len(names) != record['modules']:
            raise ValueError(f'Split inventory changed in 5/{k}')
        put(STAGE/f'{k}.plan',''.join(name+'\n' for name in names))
        print(f'Prepared 5/{k} with {len(names)} modules',flush=True)
    put(STAGE/'roots',''.join(name+'\n' for name in sorted(roots)))
    waiting = list(roots)
    seen, external = set(), set()
    while waiting:
        name = waiting.pop()
        if name in seen:
            continue
        seen.add(name)
        if name.startswith('Levine.'):
            text = location(name,Path('.')).read_text()
            waiting += re.findall(r'(?m)^import\s+([\w.]+)',text)
        elif name.startswith(('Mathlib.','Batteries.')):
            external.add(name)
    if not external:
        raise ValueError('Missing external imports')
    return sorted(external)


def inputs_for(record):
    """Re-check all source digests on every invocation, including a later join."""
    key = record['key']
    names = (STAGE/f'{key}.plan').read_text().splitlines()
    digest = sha256()
    deps = {}
    stem = split.DATA + f'StarBatch5_{key}'
    for module in names:
        if not (module==stem or re.fullmatch(re.escape(stem)+r'Parts\.\w+',module)):
            raise ValueError('Unexpected module in plan')
        src = location(module).read_bytes()
        digest.update(module.encode()+b'\0'+src+b'\0')
        deps[module] = {m for m in split.dependencies(src.decode()) if m.startswith(stem+'Parts.')}
    if len(deps)!=record['modules'] or names[-1]!=stem or digest.hexdigest()!=record['graph']:
        raise ValueError(f'Source mismatch in 5/{key}')
    return deps


def obj(module):
    return location(module,LIB,'.olean')


def rss(pid):
    """Current resident KiB on the Linux runner."""
    try:
        text = Path(f'/proc/{pid}/status').read_text()
    except (FileNotFoundError, ProcessLookupError):
        return 0
    m = re.search(r'(?m)^VmRSS:\s*(\d+) kB',text)
    return int(m[1]) if m else 0


def compile_one(module):
    source, target = location(module), obj(module)
    target.parent.mkdir(exist_ok=True, parents=True)
    log = location(module,STAGE/'logs','.log')
    log.parent.mkdir(exist_ok=True, parents=True)
    start = time.monotonic()
    # Page checks enumerate a full address space. Give them the runner to themselves.
    single = bool(re.search(r'\.Page[0-9]+$', module))
    max_rss = 11000 if single else 5650
    memory = 8500 if single else 4300
    peak = 0
    with log.open('w') as handle:
        child = subprocess.Popen(['lean','-j1','-s131072',f'-M{memory}','-R',str(SRC.resolve()),
                                  '-o',str(target.resolve()),str(source.resolve())],
                                 stdout=handle,stderr=subprocess.STDOUT)
        try:
            while child.poll() is None:
                peak = max(peak,rss(child.pid))
                if peak > max_rss*1024:
                    raise RuntimeError(f'{module} exceeded the resident memory limit at {peak//1024} MiB')
                try:
                    child.wait(timeout=.5)
                except subprocess.TimeoutExpired:
                    pass
        finally:
            if child.poll() is None:
                child.kill()
                child.wait()
    report = log.read_text()
    if child.returncode or not target.is_file() or re.search(r'\b(sorry|sorryAx|admit|error)\b',report):
        print(report[:1200],flush=True)
        details = ' '.join(report.split())[:700].replace('%', '%25')
        print(f'::error::{module} returned {child.returncode}, {details}',flush=True)
        raise RuntimeError(f'Lean rejected {module} (exit {child.returncode})')
    print(f'Accepted {module} after {time.monotonic()-start:.1f}s, peak {peak//1024} MiB',flush=True)
    return sha256(target.read_bytes()).hexdigest()


def build(record, workers):
    """Launch a module only when every one of its generated imports passed."""
    pending = inputs_for(record)
    completed = {}
    with ThreadPoolExecutor(max_workers=workers) as pool:
        running = {}
        while pending or running:
            ready = [m for m,deps in pending.items() if deps <= completed.keys()]
            # Release packet and table work early. Run the longest ready inputs first.
            ready.sort(key=lambda m:(not re.search(r'\.(Rates|Tables\d+)$',m),-location(m).stat().st_size))
            pages = [m for m in ready if re.search(r'\.Page[0-9]+$', m)]
            # Drain the other workers before starting a full page.
            if pages or any(re.search(r'\.Page[0-9]+$', m) for m in running.values()):
                ready = [] if running else pages[:1]
            for mod in ready[:workers-len(running)]:
                del pending[mod]
                running[pool.submit(compile_one,mod)] = mod
            if not running:
                raise RuntimeError('Dependency cycle or missing generated import')
            done,_ = wait(running,return_when=FIRST_COMPLETED)
            for f in done:
                completed[running.pop(f)] = f.result()
    return completed


def audit(keys, combined=False):
    lines = [f'import {split.DATA}StarBatch5_{k}' for k in keys]
    if combined:
        lines.append('import Levine.OrderedGraphIndex')
    lines.extend(['open Levine Levine.SpaceCensus','set_option maxHeartbeats 0',
                  'set_option maxRecDepth 65536','set_option Elab.async false'])
    names = []
    for k in keys:
        proof = f'{split.NS}SignedPivot5_{k}.checked'
        index = f'{split.NS}StarBatch5_{k}.index'
        lines.append(f'example : PhysicalChartRanks.Checked (Archive.basis 5 {k}) := {proof}')
        names += [proof,index]
    if combined:
        rows = ',\n  '.join(f'⟨{k}, {split.NS}SignedPivot5_{k}.checked⟩' for k in sorted(keys))
        lines.extend(['open Levine.MiddleRankIndex',
                      f'def checkedFive : Verified 5 := Verified.ordered [\n  {rows}]',
                      f'example : checkedFive.bits = {hex(sum(1 << k for k in keys))} := by decide +kernel'])
        names.append('checkedFive')
    lines += ['#print axioms '+name for name in names]
    proc = subprocess.run(['lean','-j1','-s131072','-M3200','--stdin'],input='\n'.join(lines)+'\n',
                          stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
    print(proc.stdout[:4000],flush=True)
    report = ' '.join(proc.stdout.split())
    if (proc.returncode or re.search(r'\b(sorry|sorryAx|admit|error)\b',report) or
            any(f"'{t}' depends on axioms: {AUDIT}" not in report for t in names)):
        raise RuntimeError('Unexpected Lean result or axiom report')


def verify(record, workers):
    start = time.monotonic()
    outputs = build(record,workers)
    key = record['key']
    audit([key])
    put(STAGE/f'{key}.verified',json.dumps(outputs,sort_keys=True)+'\n')
    print(f'::notice::Verified 5/{key} in {time.monotonic()-start:.1f}s',flush=True)


def join(selected):
    paths = []
    for rec in selected:
        key = rec['key']
        modules = inputs_for(rec)
        outputs = json.loads((STAGE/f'{key}.verified').read_text())
        if outputs.keys()!=modules.keys():
            raise ValueError('Unverified modules')
        for module,digest in outputs.items():
            f = obj(module)
            if sha256(f.read_bytes()).hexdigest()!=digest:
                raise ValueError('Changed object '+module)
            paths.append(str(f))
    audit([r['key'] for r in selected],True)
    put(STAGE/'objects',''.join(p+'\n' for p in sorted(paths)))


def main():
    parser=ArgumentParser(description=__doc__)
    parser.add_argument('mode',choices=['prepare','dependencies','common','verify','join'])
    parser.add_argument('--manifest',type=Path,default=HERE/'ci_five.json')
    parser.add_argument('--inputs',type=Path,default=HERE/'ci_five')
    parser.add_argument('--shard',type=int,default=int(os.environ.get('CASE_SHARD','0')))
    parser.add_argument('--position',type=int)
    parser.add_argument('--workers',type=int,choices=[1,2],default=2)
    args=parser.parse_args()
    selected=load_manifest(args.manifest,args.shard)
    if args.mode in ('prepare','dependencies'):
        ext = prepare(selected,args.inputs)
        if args.mode == 'dependencies':
            subprocess.run(['lake','exe','cache','get',*ext],check=True)
    elif args.mode=='common':
        roots=(STAGE/'roots').read_text().splitlines()
        subprocess.run(['lake','build',*['+'+m+':olean' for m in roots]],check=True)
    elif args.mode=='verify':
        if args.position is None or args.position < 0:
            parser.error('Supply the zero-based position of a chart in the selected job')
        if args.position<len(selected):
            verify(selected[args.position],args.workers)
    else:
        join(selected)

if __name__=='__main__':
    try:
        main()
    except Exception as exc:
        details = ' '.join(str(exc).split())[:950].replace('%', '%25')
        print(f'::error::{type(exc).__name__} {details}', flush=True)
        raise
