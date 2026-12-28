"""Check the selected Lean chart modules from the upper project directory.

The runner may restore the common imports from a previous build. Lake
checks the dependencies before the individual chart proofs are used.
"""
import argparse
from collections import deque
from pathlib import Path
import os
import re
import subprocess
import sys
import time

def selection():
    lines = Path(__file__).with_name('ci_cases.txt').read_text().splitlines()
    if not lines or any(not re.fullmatch(r'[456]/(0|[1-9][0-9]*)', line) for line in lines):
        sys.exit('Invalid chart manifest')
    if len(set(lines)) != len(lines):
        sys.exit('Duplicate chart identity')
    n = int(os.environ['CASE_SHARDS'])
    shard = int(os.environ['CASE_SHARD'])
    if not 0 <= shard < n <= len(lines):
        sys.exit('Invalid shard')
    return [tuple(map(int, key.split('/'))) for key in lines[shard::n]]


CASES = selection()
MODULES = [f'Levine.ChartWalshData.StarBatch{r}_{k}' for r, k in CASES]


def source(module):
    return Path(*module.split('.')).with_suffix('.lean')


def imports(module):
    return re.findall(r'^import\s+([\w.]+)', source(module).read_text(), re.M)


def dependencies():
    seen, external = set(), set()
    queue = deque(['Levine.OrderedGraphIndex', *MODULES])
    while queue:
        name = queue.popleft()
        if name in seen:
            continue
        seen.add(name)
        if name.startswith('Levine.'):
            queue.extend(imports(name))
        elif name.startswith(('Mathlib.', 'Batteries.')):
            external.add(name)
    return sorted(external)


def run(*args, stdin=None):
    """Stream build progress and expose the first diagnostic in the job results."""
    print('+', ' '.join(args), flush=True)
    proc = subprocess.Popen(args, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                            stdin=subprocess.PIPE if stdin else None, text=True)
    if stdin:
        proc.stdin.write(stdin)
        proc.stdin.close()
    tail = deque(maxlen=10)
    errors = []
    for line in proc.stdout:
        print(line[:500], end='', flush=True)
        tail.append(line[:200])
        if 'error:' in line.lower() and len(errors) < 6:
            errors.append(line[:300])
    if proc.wait():
        diagnostic = ' '.join(x.strip() for x in (errors or tail)).replace('%', '%25')
        raise RuntimeError(diagnostic)
    return ''.join(tail)


def verify_chart(r, key, mod):
    text = source(mod).read_text()
    if re.search(r'\b(axiom|admit|sorry|sorryAx|native_decide|unsafe)\b', text):
        raise RuntimeError(f'Unexpected proof construct in {mod}')
    start = time.monotonic()
    run('lake', 'build', '+' + mod + ':olean')
    proof = f'Levine.ChartWalshPrice.SignedPivot{r}_{key}.checked'
    index = f'Levine.ChartWalshPrice.StarBatch{r}_{key}.index'
    audit = (f'import {mod}\nopen Levine Levine.SpaceCensus\n'
             f'example : PhysicalChartRanks.Checked (Archive.basis {r} {key}) := {proof}\n'
             f'#print axioms {proof}\n#print axioms {index}\n')
    report = run('lake', 'env', 'lean', '-j1', '-s131072', '--stdin', stdin=audit)
    for name in [proof, index]:
        expected = f"'{name}' depends on axioms: [propext, Classical.choice, Quot.sound]"
        if expected not in ' '.join(report.split()):
            raise RuntimeError(f'Unexpected axiom report for {name}')
    print(f'::notice::Verified {r}/{key} in {time.monotonic()-start:.1f}s', flush=True)


def verify(start, stop):
    if not 0 <= start < stop <= len(CASES):
        sys.exit('Invalid case range')
    failures = []
    for i in range(start, stop):
        r, key = CASES[i]
        try:
            verify_chart(r, key, MODULES[i])
        except RuntimeError as error:
            print(f'::error::{r}/{key} {error}', flush=True)
            failures.append(f'{r}/{key}')
    if failures:
        sys.exit('Failed cases ' + ', '.join(failures))


def join():
    """Make Lean check the ordered index and its exact bit mask at each rank."""
    lines = [f'import {m}' for m in MODULES]
    lines += ['import Levine.OrderedGraphIndex', 'namespace Levine.CaseTest',
              'open MiddleRankIndex ChartWalshPrice', 'set_option maxHeartbeats 0',
              'set_option maxRecDepth 65536', 'set_option Elab.async false']
    names = []
    for r in sorted({r for r, _ in CASES}):
        keys = sorted(key for rank, key in CASES if rank == r)
        rows = ',\n  '.join(f'⟨{key}, SignedPivot{r}_{key}.checked⟩' for key in keys)
        lines += [f'def rank{r} : Verified {r} := Verified.ordered [\n  {rows}]',
                  f'example : rank{r}.bits = {hex(sum(1 << k for k in keys))} := by decide +kernel']
        names.append(f'Levine.CaseTest.rank{r}')
    lines += ['end Levine.CaseTest'] + [f'#print axioms {name}' for name in names]
    report = run('lake', 'env', 'lean', '-j1', '-s131072', '--stdin', stdin='\n'.join(lines)+'\n')
    for name in names:
        expected = f"'{name}' depends on axioms: [propext, Classical.choice, Quot.sound]"
        if expected not in ' '.join(report.split()):
            sys.exit(f'::error::Unexpected axiom report for {name}')
    print(f'::notice::Checked the exact index for {len(CASES)} charts', flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('mode', choices=['dependencies', 'common', 'check', 'join', 'objects'])
    parser.add_argument('--start', type=int, default=0)
    parser.add_argument('--stop', type=int, default=len(CASES))
    args = parser.parse_args()
    if len(CASES) != int(os.environ['CASES_PER_SHARD']):
        sys.exit('Workflow and manifest disagree on case count')
    if args.mode == 'objects':
        for module in MODULES:
            obj = Path('.lake/build/lib/lean') / source(module).with_suffix('.olean')
            if not obj.is_file():
                sys.exit(f'Missing Lean output {obj}')
            print(obj)
    if args.mode == 'dependencies':
        run('lean', '--version')
        run('lake', 'exe', 'cache', 'get', *dependencies())
    if args.mode == 'common':
        roots = sorted({i for mod in MODULES for i in imports(mod) if i.startswith('Levine.')})
        roots.append('Levine.OrderedGraphIndex')
        run('lake', 'build', *['+' + name + ':olean' for name in roots])
    if args.mode == 'check':
        verify(args.start, args.stop)
    if args.mode == 'join':
        join()


if __name__ == '__main__':
    main()
