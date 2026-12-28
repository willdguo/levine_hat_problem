"""Recheck the first successful Linux cases and retain their Lean objects.

Generate only the proof modules named in this manifest. The chart proofs and
combined index are checked against the exact archive IDs by Lean.
"""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import os
import re
import sys
import time
import ci_cases


def load():
    lines = Path(__file__).with_suffix('.txt').read_text().splitlines()
    n = int(os.environ['CASE_SHARDS'])
    shard = int(os.environ['CASE_SHARD'])
    size = int(os.environ['CASES_PER_SHARD'])
    if (len(set(lines)) != len(lines) or len(lines) != n * size
            or not 0 <= shard < n
            or not all(re.fullmatch(r'[456]/(0|[1-9][0-9]*)', line) for line in lines)):
        sys.exit('Invalid chart inventory')
    ci_cases.CASES = [tuple(map(int, key.split('/'))) for key in lines[shard::n]]
    ci_cases.MODULES = [f'Levine.ChartWalshData.StarBatch{r}_{k}' for r, k in ci_cases.CASES]
    return ci_cases.MODULES


def obj(mod):
    return Path('.lake/build/lib/lean') / ci_cases.source(mod).with_suffix('.olean')


def checked(i):
    r, k = ci_cases.CASES[i]
    mod = ci_cases.MODULES[i]
    src = ci_cases.source(mod)
    start = time.monotonic()
    if re.search(r'\b(axiom|admit|sorry|sorryAx|native_decide|unsafe)\b', src.read_text()):
        raise RuntimeError('Unexpected declaration in ' + mod)
    dest = obj(mod)
    dest.parent.mkdir(parents=True, exist_ok=True)
    ci_cases.run('lean', '-j1', '-s131072', '-M5500', '-R', '.', '-o', str(dest), str(src))
    proof = f'Levine.ChartWalshPrice.SignedPivot{r}_{k}.checked'
    index = f'Levine.ChartWalshPrice.StarBatch{r}_{k}.index'
    audit = (f'import {mod}\nopen Levine Levine.SpaceCensus\n'
             f'example : PhysicalChartRanks.Checked (Archive.basis {r} {k}) := {proof}\n'
             f'#print axioms {proof}\n#print axioms {index}\n')
    report = ci_cases.run('lean', '-j1', '-s131072', '--stdin', stdin=audit)
    for name in [proof, index]:
        expected = f"'{name}' depends on axioms: [propext, Classical.choice, Quot.sound]"
        if expected not in ' '.join(report.split()):
            raise RuntimeError(f'Unexpected axiom report for {name}')
    print(f'::notice::Verified {r}/{k} in {time.monotonic()-start:.1f}s', flush=True)


def verify(start, stop):
    if not 0 <= start < stop <= len(ci_cases.CASES):
        sys.exit('Invalid chart interval')
    failed = []
    with ThreadPoolExecutor(max_workers=2) as pool:
        jobs = {i:pool.submit(checked, i) for i in range(start, stop)}
        for i, work in jobs.items():
            try:
                work.result()
            except Exception as exc:
                r, k = ci_cases.CASES[i]
                print(f'::error::{r}/{k} {str(exc)[:700]}', flush=True)
                failed.append((r, k))
    if failed:
        sys.exit(f'Failed charts {failed}')


if __name__ == '__main__':
    modules = load()
    if sys.argv[1] == 'objects':
        for module in modules:
            if not obj(module).is_file():
                sys.exit(f'Missing Lean output {module}')
            print(obj(module))
    else:
        ci_cases.verify = verify
        ci_cases.main()
