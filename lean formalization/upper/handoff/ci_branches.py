"""Build independent Linux branches above the pinned foundation with ordinary Lean."""
from concurrent.futures import ThreadPoolExecutor, wait, FIRST_COMPLETED
from collections import defaultdict
from pathlib import Path
import hashlib
import os
import re
import shutil
import subprocess
import sys
import tarfile
import time

from ci_foundation import (BASE, OTHER, HANDOFF, LIB, COUNTS, LIMITS, inventory, require,
                           obj, source, digest, pack, targets)

SCRIPT = HANDOFF / 'ci_branches.py'
BRANCHES = tuple(g for g in COUNTS if g not in ('base', 'join'))


def digest_list(file):
    records = {}
    for line in file.read_text().splitlines():
        h, name = line.split('  ', 1)
        require(name not in records and re.fullmatch('[0-9a-f]{64}', h), f'Invalid digest in {file}')
        records[name] = h
    return records


def restore(group, expected, hashes):
    """Extract only the declared regular files and verify the recorded source and object hashes."""
    root = Path('.lake/foundation') / group
    archive = Path(f'.lake/foundation-{group}.tar.zst')
    metadata = {root / 'objects.sha256', root / 'sources.sha256'}
    allowed = {obj(m) for m in expected} | metadata
    require(0 < archive.stat().st_size <= LIMITS[group] * 1000000, f'Bad cache size for {group}')
    print(f'Restoring {group} from {digest(archive)}', flush=True)
    actual = {}
    with subprocess.Popen(['zstd', '-dc', str(archive)], stdout=subprocess.PIPE) as dec:
        with tarfile.open(fileobj=dec.stdout, mode='r|') as tar:
            for entry in tar:
                f = Path(entry.name)
                require(entry.isfile() and f in allowed and str(f) == entry.name, f'Unexpected cached file {f}')
                allowed.remove(f)
                f.parent.mkdir(parents=True, exist_ok=True)
                require(not f.exists() and not f.is_symlink(), f'Object path already present {f}')
                with tar.extractfile(entry) as data, f.open('xb') as out:
                    shutil.copyfileobj(data, out, 1 << 20)
                if f not in metadata:
                    actual[str(f)] = digest(f)
        while dec.stdout.read(1 << 20):
            pass
        require(dec.wait() == 0, f'Cannot decompress {archive}')
    require(not allowed, f'Incomplete cache for {group}')
    require(actual == digest_list(root / 'objects.sha256'), f'Changed objects in {group}')
    require({str(p): h for p, h in hashes.items()} == digest_list(root / 'sources.sha256'),
            f'Changed source inventory for {group}')


def read_group(group):
    modules, deps, _, hashes = inventory(group)
    if group != 'base':
        hashes[SCRIPT] = digest(SCRIPT)
    return modules, deps, hashes


def restore_inputs(group):
    for g in ['base', *(BRANCHES if group == 'join' else [])]:
        modules, _, hashes = read_group(g)
        restore(g, modules, hashes)


def verify_module(module, slots):
    dest = obj(module)
    require(not dest.exists() and not dest.is_symlink(), f'Unexpected prior object {dest}')
    dest.parent.mkdir(parents=True, exist_ok=True)
    args = ['lean', '-j1', '-s131072', f'-M{[0, 3650, 7000, 10500][slots]}', '-R', '.',
            '-o', str(dest), str(source(module))]
    start = time.monotonic()
    res = subprocess.run(args, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, timeout=3600)
    if res.returncode or not dest.is_file() or not dest.stat().st_size or re.search(
            r"\b(?:sorry|sorryAx|native_decide|admit)\b|error:", res.stdout):
        raise RuntimeError(f'{module} Lean exit {res.returncode}: {res.stdout[-1800:]}')
    return round(time.monotonic() - start, 1)


def schedule(modules, deps, workers=3):
    """A module becomes eligible only after every internal import succeeded."""
    own = set(modules)
    children = defaultdict(list)
    remaining = {}
    slots = {}
    for m in modules:
        internal = own.intersection(deps[m])
        for d in internal:
            children[d].append(m)
        remaining[m] = len(internal)
        size = source(m).stat().st_size
        slots[m] = min(workers, 3 if size > 1300000 or len(deps[m]) > 100 else
                       2 if size > 350000 or len(deps[m]) > 30 else 1)
    depth = {}
    for m in reversed(modules):
        depth[m] = 1 + max((depth[n] for n in children[m]), default=0)
    ready = {m for m in modules if not remaining[m]}
    busy = {}
    left, done = workers, 0
    with ThreadPoolExecutor(max_workers=workers) as pool:
        while ready or busy:
            for m in sorted(ready, key=lambda m: (-depth[m], m)):
                if slots[m] > left:
                    continue
                ready.remove(m)
                left -= slots[m]
                busy[pool.submit(verify_module, m, slots[m])] = m
                if left == 0:
                    break
            require(busy, 'No eligible module')
            for future in wait(busy, return_when=FIRST_COMPLETED)[0]:
                m = busy.pop(future)
                elapsed = future.result()
                done += 1
                print(f'[{done}/{len(modules)}] {m} {elapsed}s', flush=True)
                left += slots[m]
                for n in children[m]:
                    remaining[n] -= 1
                    if not remaining[n]:
                        ready.add(n)
    require(done == len(modules), 'Incomplete dependency graph')


def audit_join():
    names = ['Levine.PhysicalRemainder.openBits_eq',
             'Levine.unrestrictedUpperBound_of_physicalRemainder',
             'Levine.gameValue_eq_of_physicalRemainder']
    code = 'import Levine.GraphOpenMasks\nimport Levine.UpperGraphCases\n'
    code += ''.join(f'#print axioms {n}\n' for n in names)
    res = subprocess.run(['lean', '-j1', '-s131072', '--stdin'], input=code, text=True,
                         stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    print(res.stdout, flush=True)
    res.check_returncode()
    report = ' '.join(res.stdout.split())
    allowed = {'propext', 'Classical.choice', 'Quot.sound'}
    for name in names:
        matches = re.findall(rf"'{re.escape(name)}' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)", report)
        require(len(matches) == 1, f'Missing or duplicate axiom report for {name}')
        actual = {entry.strip() for entry in matches[0].split(',') if entry.strip()}
        require(actual <= allowed and (name == names[0] or actual == allowed),
                f'Unexpected axioms for {name}: {sorted(actual)}')


def main():
    group = os.environ['FOUNDATION_GROUP']
    require(group in (*BRANCHES, 'join'), 'Invalid group')
    modules, deps, hashes = read_group(group)
    mode = sys.argv[1]
    if mode == 'plan':
        print(f'{group} {len(modules)} modules, {len(targets(modules,deps))} roots')
        return
    if mode == 'restore':
        restore_inputs(group)
        return
    require(mode == 'verify', 'Unknown command')
    os.environ['LEAN_PATH'] = str(LIB.resolve()) + os.pathsep + os.environ['LEAN_PATH']
    for dep in {d for vals in deps.values() for d in vals} - set(modules):
        require(obj(dep).is_file(), f'Missing prerequisite {dep}')
    schedule(modules, deps)
    if group == 'join':
        audit_join()
    require(read_group(group)[2] == hashes, 'Sources changed during verification')
    pack(group, modules, hashes)


if __name__ == '__main__':
    main()
