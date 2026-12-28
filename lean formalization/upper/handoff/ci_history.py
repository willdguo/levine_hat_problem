"""Replay the original charts in independent, bounded Lean jobs."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import hashlib
import os
import re
import subprocess
import sys
import time

from history_pack import expand, case as chart_info

shard = int(os.environ['REPLAY_SHARD'])
names = Path(__file__).with_name('ci_history.txt').read_text().splitlines()
if not (0 <= shard < 12 and len(set(names)) == len(names) == 1307):
    sys.exit('Malformed archive selection')
if not all(re.fullmatch(r'(?:Unsigned4|Mixed5|ForcedK4|SignedPivot[456])_\d+', name) for name in names):
    sys.exit('Malformed archive names')
selected = names[shard::12]
base = Path('.lake/replay')
dest = base / 'Levine/ChartWalshData'
axioms = '[propext, Classical.choice, Quot.sound]'


def location(name):
    return base.joinpath(*chart_info(name)[2].split('.')).with_suffix('.lean')


def case(name):
    r, k, _, thm = chart_info(name)
    return r, k, thm


def declaration(name):
    r, k, thm = case(name)
    text, n = expand(name)
    if text.count(f'theorem checked : PhysicalChartRanks.Checked (Archive.basis {r} {k})') != 1:
        raise ValueError(f'Unexpected theorem {name}')
    if re.search(r'\b(sorry|sorryAx|unsafe|admit|axiom|native_decide)\b', text):
        raise ValueError(f'Unexpected proof construct in {name}')
    return (text + f'\nopen Levine Levine.SpaceCensus\n'
            f'example : PhysicalChartRanks.Checked (Archive.basis {r} {k}) := {thm}\n'
            f'#print axioms {thm}\n')


def prepare():
    dest.mkdir(parents=True, exist_ok=True)
    roots = {'Levine.OrderedGraphIndex'}
    for name in selected:
        text = declaration(name)
        roots.update(re.findall(r'^import (Levine\.[\w.]+)$', text, re.M))
        location(name).parent.mkdir(exist_ok=True, parents=True)
        location(name).write_text(text)
    (base / 'roots').write_text('\n'.join(sorted(roots)) + '\n')
    seen, external = set(), set()
    queue = list(roots)
    while queue:
        mod = queue.pop()
        if mod in seen:
            continue
        seen.add(mod)
        if mod.startswith('Levine.'):
            text = Path(*mod.split('.')).with_suffix('.lean').read_text()
            queue += re.findall(r'^import\s+([\w.]+)', text, re.M)
        elif mod.startswith(('Mathlib.', 'Batteries.')):
            external.add(mod)
    if not external:
        raise ValueError('Missing mathlib dependency closure')
    print(f'{len(selected)} charts, {len(roots)} direct imports, {len(external)} mathlib roots', flush=True)
    return sorted(external)


def check(report, thms):
    text = ' '.join(report.split())
    if re.search(r'\b(sorry|sorryAx|admit|native_decide|error)\b', text):
        raise RuntimeError(text[-500:])
    for thm in thms:
        if f"'{thm}' depends on axioms: {axioms}" not in text:
            raise RuntimeError(f'Unexpected axioms for {thm}: {text[-500:]}')


def run(name):
    start = time.monotonic()
    src = location(name)
    obj = src.with_suffix('.olean')
    try:
        if src.read_text() != declaration(name):
            raise ValueError(f'Packed source changed: {name}')
        result = subprocess.run(['lean', '-j1', '-s131072', '-M4200', '-R', str(base),
                                 '-o', str(obj), str(src)], text=True, stdout=subprocess.PIPE,
                                stderr=subprocess.STDOUT, timeout=1020)
        if result.returncode or not obj.is_file():
            raise RuntimeError(f'Lean exit {result.returncode}: {result.stdout[-500:]}')
        check(result.stdout, [case(name)[2]])
        print(f'Accepted {name} in {time.monotonic()-start:.1f}s', flush=True)
        return True
    except Exception as e:
        print(f'::error::{name} {str(e)[:600]}', flush=True)
        return False


def join():
    lines = ['import ' + chart_info(name)[2] for name in selected]
    ns = f'Levine.History{shard}'
    lines += ['import Levine.OrderedGraphIndex', 'namespace ' + ns,
              'open MiddleRankIndex', 'set_option maxHeartbeats 0',
              'set_option maxRecDepth 65536', 'set_option Elab.async false']
    thms = []
    for r in sorted({case(n)[0] for n in selected}):
        rows = sorted((k, thm) for j, k, thm in map(case, selected) if r == j)
        bits = hex(sum(1 << k for k, thm in rows))
        contents = ',\n  '.join(f'⟨{k}, {thm}⟩' for k, thm in rows)
        lines += [f'def rank{r} : Verified {r} := Verified.ordered [\n  {contents}]',
                  f'theorem bits{r} : rank{r}.bits = {bits} := by decide +kernel']
        thms += [f'{ns}.rank{r}']
    lines += ['end ' + ns] + [f'#print axioms {t}' for t in thms]
    src = base / f'Levine/History{shard}.lean'
    src.write_text('\n'.join(lines) + '\n')
    # Lean resolves each top-level namespace in the first package in the
    # search path. Install the new chart objects in the tree with the shared
    # imports. An extra path containing only the charts hides those imports.
    from shutil import copyfile
    shared = Path('.lake/build/lib/lean')
    for name in selected:
        obj = location(name).with_suffix('.olean')
        target = shared / obj.relative_to(base)
        target.parent.mkdir(exist_ok=True, parents=True)
        if target.exists() and target.read_bytes() != obj.read_bytes():
            raise ValueError(f'Conflicting archive object {target}')
        if not target.exists():
            copyfile(obj, target)
    env = os.environ.copy()
    proc = subprocess.run(['lean', '-j1', '-s131072', '-R', str(base),
                           '-o', str(src.with_suffix('.olean')), str(src)], text=True, env=env,
                          stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    report = proc.stdout
    if proc.returncode:
        print('::error::' + ' '.join(report.split())[:750], flush=True)
        proc.check_returncode()
    check(report, thms)
    print(report, flush=True)
    digests = [hashlib.sha256(f.read_bytes()).hexdigest() + '  ' + str(f)
               for f in sorted(base.rglob('*')) if f.suffix in ('.lean', '.olean')]
    (base/'verified.sha256').write_text('\n'.join(digests) + '\n')


if __name__ == '__main__':
    mode = sys.argv[1]
    if mode == 'dependencies':
        subprocess.run(['lake', 'exe', 'cache', 'get', *prepare()], check=True)
    elif mode == 'common':
        roots = (base/'roots').read_text().splitlines()
        subprocess.run(['lake', 'build', *['+' + m + ':olean' for m in roots]], check=True)
    elif mode == 'verify':
        a, b = map(int, sys.argv[2:])
        b = min(b, len(selected))
        if not 0 <= a < b <= len(selected):
            sys.exit('Bad archive interval')
        with ThreadPoolExecutor(max_workers=2) as pool:
            passed = list(pool.map(run, selected[a:b]))
        if not all(passed):
            sys.exit('One or more proofs failed')
    elif mode == 'join':
        join()
    else:
        sys.exit('Unknown mode')
