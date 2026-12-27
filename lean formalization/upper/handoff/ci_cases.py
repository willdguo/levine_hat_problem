"""Check the selected Lean chart modules from the upper project directory.

The Linux runner starts without any local Levine build products. Only
mathlib and its dependencies may use the upstream Lean cache.
"""
import argparse
from collections import deque
from pathlib import Path
import re
import subprocess
import sys
import time

CASES = [(4, 2189), (4, 3886), (4, 781), (4, 552)]
MODULES = [f'Levine.ChartWalshData.StarBatch{r}_{k}' for r, k in CASES]


def source(module):
    return Path(*module.split('.')).with_suffix('.lean')


def imports(module):
    return re.findall(r'^import\s+([\w.]+)', source(module).read_text(), re.M)


def dependencies():
    seen, external = set(), set()
    queue = deque(MODULES)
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
        sys.exit(f'::error::{diagnostic}')
    return ''.join(tail)


def verify():
    for (r, key), mod in zip(CASES, MODULES, strict=True):
        text = source(mod).read_text()
        if re.search(r'\b(axiom|admit|sorry|sorryAx|native_decide|unsafe)\b', text):
            sys.exit(f'::error::Unexpected proof construct in {mod}')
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
                sys.exit(f'::error::Unexpected axiom report for {name}')
        print(f'::notice::Verified {r}/{key} in {time.monotonic()-start:.1f}s', flush=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('mode', choices=['dependencies', 'common', 'check'])
    args = parser.parse_args()
    if args.mode == 'dependencies':
        run('lean', '--version')
        run('lake', 'exe', 'cache', 'get', *dependencies())
    if args.mode == 'common':
        roots = sorted({i for mod in MODULES for i in imports(mod) if i.startswith('Levine.')})
        run('lake', 'build', *['+' + name + ':olean' for name in roots])
    if args.mode == 'check':
        verify()


if __name__ == '__main__':
    main()
