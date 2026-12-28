"""Validate and check one rank-five chart and its fixed-space proof DAG.

Run from the upper Lean project. Each job starts from compact Lean source.
The proof terms are checked by Lean. The archive IDs and imported axioms are
audited again before releasing the generated objects.
"""
from argparse import ArgumentParser
from concurrent.futures import ThreadPoolExecutor, wait, FIRST_COMPLETED
from hashlib import sha256
from pathlib import Path
import gzip
import json
import os
import re
import subprocess
import time

import ci_five as ci
import rank5_parallel as split

HERE = Path(__file__).resolve().parent
FIXED = 'Levine.FixedSpaces.'


def blob(path, expected):
    data = gzip.decompress(path.read_bytes())
    if sha256(data).hexdigest()!=expected:
        raise ValueError(f'Updated source at {path}')
    return data


def chart(record, inputs):
    k = record['key']
    root = f'StarBatch5_{k}'
    if k==62:
        # The local 5/62 proof uses its own exact interval partition.
        return json.loads(blob(inputs/(root+'.json.gz'),record['source'])).items()
    path = inputs/(root+'.lean.gz')
    suffix = f'\n#print axioms {split.NS}StarBatch5_{k}.index\n'
    raw = blob(path,record['source']).decode()
    if not raw.endswith(suffix):
        raise ValueError('Expected the original index audit')
    return split.modules(k, raw[:-len(suffix)])


def plan(record, inputs, emit):
    """Validate source identity, dependency order, reachability and coverage."""
    k = record['key']
    fixed = json.loads(blob(inputs/f'Chart5_{k}.json.gz',record['support']))
    stem = split.DATA + f'StarBatch5_{k}'
    roots = {'Levine.OrderedGraphIndex'}
    graph = {}
    sizes = {}

    def add(name, text):
        if name in graph or not re.fullmatch(r'Levine(?:\.\w+)+',name):
            raise ValueError('Invalid module '+name)
        if split.BAD.search(text) or re.search(r'(?m)^#',text):
            raise ValueError('Unexpected proof command in '+name)
        deps = set(split.dependencies(text))
        local = {m for m in deps if m.startswith((FIXED,split.DATA))}
        if not local<=graph.keys():
            raise ValueError('Missing or out-of-order imports for '+name)
        graph[name] = local
        roots.update(deps-local)
        sizes[name] = len(text)
        emit(ci.location(name),text)

    for name,text in fixed.items():
        if not re.fullmatch(r'Levine\.FixedSpaces\.(Chart|Row)5_'+str(k)+r'(?!\d)\w*', name):
            raise ValueError('Unexpected support '+name)
        add(name,text)
    if len(fixed)!=record['fixed'] or FIXED+f'Chart5_{k}Relabel' not in fixed:
        raise ValueError('Incomplete support')
    digest = sha256()
    for name,text in split.validate(k,chart(record,inputs)):
        digest.update(name.encode()+b'\0'+text.encode()+b'\0')
        add(name,text)
    if digest.hexdigest()!=record['graph'] or len(graph)!=record['modules']+record['fixed']:
        raise ValueError('Chart inventory changed')
    live = set()
    pending = [stem]
    while pending:
        name = pending.pop()
        if name not in live:
            live.add(name)
            pending.extend(graph[name])
    if live!=graph.keys():
        raise ValueError('Unreachable generated support')
    return graph,sizes,roots


def external(roots):
    seen = set()
    output = set()
    waiting = list(roots)
    while waiting:
        name = waiting.pop()
        if name in seen:
            continue
        seen.add(name)
        if name.startswith('Levine.'):
            source = ci.location(name,Path('.')).read_text()
            waiting += re.findall(r'(?m)^import\s+([\w.]+)',source)
        elif name.startswith(('Mathlib.','Batteries.')):
            output.add(name)
    if not output:
        raise ValueError('Missing external imports')
    return sorted(output)


def build(graph, sizes, workers):
    """Prioritize the longest estimated serial import chain at each step."""
    remaining = {}
    for mod in reversed(graph):
        delay = 1+sizes[mod]//40000
        if re.search(r'Block\d+$',mod):
            delay += 7
        remaining[mod] = remaining.get(mod,0)+delay
        for dep in graph[mod]:
            remaining[dep] = max(remaining.get(dep,0),remaining[mod])
    waiting = graph.copy()
    outputs = {}
    running = {}
    with ThreadPoolExecutor(max_workers=workers) as pool:
        while waiting or running:
            ready = [m for m,deps in waiting.items() if deps<=outputs.keys()]
            ready.sort(key=lambda m:-remaining[m])
            for m in ready[:workers-len(running)]:
                del waiting[m]
                running[pool.submit(ci.compile_one,m)] = m
            if not running:
                raise RuntimeError('No ready modules')
            done,_ = wait(running,return_when=FIRST_COMPLETED)
            for future in done:
                outputs[running.pop(future)] = future.result()
    return outputs


def main():
    parser=ArgumentParser(description=__doc__)
    parser.add_argument('mode',choices=['prepare','dependencies','common','verify','join'])
    parser.add_argument('--manifest',type=Path,default=HERE/'ci_fixed.json')
    parser.add_argument('--inputs',type=Path,default=HERE/'ci_fixed')
    parser.add_argument('--shard',type=int,default=int(os.environ.get('CASE_SHARD','0')))
    parser.add_argument('--workers',type=int,choices=[1,2,3],default=3)
    args=parser.parse_args()
    record, = ci.load_manifest(args.manifest,args.shard)
    key = record['key']
    stage = ci.STAGE
    if args.mode=='common':
        roots=(stage/'roots').read_text().splitlines()
        subprocess.run(['lake','build',*['+'+m+':olean' for m in roots]],check=True)
        return
    graph,sizes,roots = plan(record,args.inputs,ci.put)
    ci.put(stage/'roots',''.join(m+'\n' for m in sorted(roots)))
    print(f'Prepared {len(graph)} modules for 5/{key}',flush=True)
    if args.mode in ('prepare','dependencies'):
        targets = external(roots)
        if args.mode=='dependencies':
            subprocess.run(['lake','exe','cache','get',*targets],check=True)
        return
    verified = stage/f'{key}.verified'
    if args.mode=='verify':
        start=time.monotonic()
        outputs=build(graph,sizes,args.workers)
        ci.audit([key])
        ci.put(verified,json.dumps(outputs,sort_keys=True)+'\n')
        print(f'::notice::Verified 5/{key} in {time.monotonic()-start:.1f}s',flush=True)
        return
    outputs=json.loads(verified.read_text())
    if outputs.keys()!=graph.keys():
        raise ValueError('Missing verified modules')
    for mod,digest in outputs.items():
        if sha256(ci.obj(mod).read_bytes()).hexdigest()!=digest:
            raise ValueError('Changed verified object '+mod)
    ci.audit([key],True)
    ci.put(stage/'objects',''.join(str(ci.obj(m))+'\n' for m in sorted(outputs)))


if __name__=='__main__':
    try:
        main()
    except Exception as error:
        summary = ' '.join(str(error).split())[:950].replace('%','%25')
        print(f'::error::{type(error).__name__} {summary}',flush=True)
        raise
