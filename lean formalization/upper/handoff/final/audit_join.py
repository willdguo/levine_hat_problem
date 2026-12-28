"""Check generated modules with lean from lake env. No Lake rebuild of restored charts."""
import argparse
import hashlib
import os
from pathlib import Path
import re
import subprocess

STANDARD = {'propext', 'Classical.choice', 'Quot.sound'}


def audit(report, names):
    text = ' '.join(report.split())
    if re.search(r'\b(?:sorry|sorryAx|admit|native_decide|error)\b', text):
        raise ValueError('Lean diagnostic or forbidden proof dependency')
    for n in names:
        pat = rf"'{re.escape(n)}' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)"
        reports = re.findall(pat, text)
        if len(reports) != 1:
            raise ValueError(f'Expected one axiom report for {n}')
        deps = {dep.strip() for dep in reports[0].split(',') if dep.strip()}
        if deps - STANDARD:
            raise ValueError(f'{n}: unexpected dependencies {sorted(deps - STANDARD)}')
        if (n.startswith(('Levine.CI.value', 'Levine.CI.upper')) or '.rank' in n) and deps != STANDARD:
            raise ValueError(f'{n}: expected standard three axioms, got {sorted(deps)}')


def digest(path):
    h = hashlib.sha256()
    with path.open('rb') as f:
        for data in iter(lambda: f.read(1024 * 1024), b''):
            h.update(data)
    return h.hexdigest()


def bridge_audit(env):
    names = [f'Levine.CI.Plan.exact{r}' for r in (4, 5, 6)] + [
        'Levine.CI.total', 'Levine.CI.upper_of_segments', 'Levine.CI.value_of_segments']
    code = 'import GraphJoin.CIBridge\n\n' + ''.join(f'#print axioms {n}\n' for n in names)
    result = subprocess.run(['lean', '-j1', '-s131072', '--stdin'], input=code, text=True,
                            env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    print(result.stdout, flush=True)
    result.check_returncode()
    audit(result.stdout, names)


def check(base, mode):
    remaining = (base / 'missing.txt').read_text().splitlines()
    if mode == 'complete' and remaining:
        raise ValueError(f'Incomplete plan with {len(remaining)} unresolved charts')
    if (base / 'Levine').exists():
        raise ValueError('Keep generated GraphJoin files in a separate package root')
    modules = (base / 'order.txt').read_text().splitlines()
    required = {'CIIndex', 'CIBridge', 'CIPartition', 'CIJoin'}
    if (not required.issubset(modules) or modules[-1:] != ['CIJoin']
            or len(set(modules)) != len(modules)
            or not all(re.fullmatch('[A-Za-z][A-Za-z0-9]*', m) for m in modules)):
        raise ValueError('Invalid build order')
    if mode == 'partition':
        modules = ['CIIndex', 'CIPartition']
    if mode == 'bridge':
        modules = ['CIIndex', 'CIPartition', 'CIBridge']
    env = dict(os.environ, LEAN_PATH=str(base.resolve()) + os.pathsep + os.environ['LEAN_PATH'])
    manifest = []
    for mod in modules:
        src = base / 'GraphJoin' / (mod + '.lean')
        obj = src.with_suffix('.olean')
        code = src.read_text()
        if re.search(r'\b(?:axiom|sorry|sorryAx|admit|native_decide|unsafe)\b', code):
            raise ValueError(f'Unexpected construct in {src}')
        names = re.findall(r'^#print axioms ([\w.]+)$', code, re.M)
        if mod == 'CIJoin':
            suffix = 'OfMissing' if remaining else ''
            expected = {f'Levine.CI.{t}{suffix}' for t in ('graphs', 'upper', 'value')}
            if not expected.issubset(names):
                raise ValueError('Join targets and residual mask disagree')
        args = ['lean', '-j1', '-s131072', '-R', str(base), '-o', str(obj), str(src)]
        print('+', ' '.join(args), flush=True)
        res = subprocess.run(args, text=True, env=env, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        print(res.stdout, flush=True)
        res.check_returncode()
        audit(res.stdout, names)
        for path in (src, obj):
            manifest.append(f'{digest(path)}  {path}\n')
    if mode == 'bridge':
        bridge_audit(env)
    (base / f'{mode}.sha256').write_text(''.join(manifest))
    if mode == 'partition':
        print('Checked disjoint masks and counts only')
    elif mode == 'bridge':
        print('Checked the upper bound and game value conditional on rank three and all segment proofs')
    elif remaining:
        print(f'Checked a conditional result with {len(remaining)} outstanding chart proofs')
    else:
        print('Lean checked the closed upper bound and game value')


if __name__ == '__main__':
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('mode', choices=['partition', 'bridge', 'conditional', 'complete'])
    p.add_argument('base', type=Path)
    a = p.parse_args()
    check(a.base, a.mode)
