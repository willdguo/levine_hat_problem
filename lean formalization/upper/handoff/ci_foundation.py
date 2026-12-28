"""Check pinned Linux source groups and package only verified objects and hashes."""
from pathlib import Path
import hashlib
import os
import re
import subprocess
import sys

HANDOFF = Path(__file__).resolve().parent.relative_to(Path.cwd().resolve())
BASE = HANDOFF / 'ci_base.tsv'
OTHER = HANDOFF / 'ci_branches.tsv'
LIB = Path('.lake/build/lib/lean')
LIMITS = {'base': 210, 'book': 360, 'counts': 245, 'middle': 400, 'seven': 175, 'three': 340, 'join': 165}
COUNTS = {'base': 920, 'book': 1346, 'counts': 1006, 'middle': 1338, 'seven': 334, 'three': 1142, 'join': 108}
IMPORTS = re.compile(r'^import ([\w.]+)$', re.M)


def require(ok, msg):
    if not ok:
        raise RuntimeError(msg)


def source(m):
    return Path(*m.split('.')).with_suffix('.lean')


def obj(m):
    return LIB / source(m).with_suffix('.olean')


def digest(p):
    h = hashlib.sha256()
    with p.open('rb') as f:
        for data in iter(lambda: f.read(1 << 20), b''):
            h.update(data)
    return h.hexdigest()


def inventory(group):
    require(group in LIMITS, 'Invalid group')
    using = ['base'] if group == 'base' else list(COUNTS) if group == 'join' else ['base', group]
    manifests = [BASE] if group == 'base' else [BASE, OTHER]
    groups = {k: [] for k in COUNTS}
    hashes = {p: digest(p) for p in [*manifests, HANDOFF / 'ci_foundation.py']}
    config = set()
    seen = set()
    for manifest in manifests:
        for row in manifest.read_text().splitlines():
            tag, m, sha = row.split('\t')
            require(m not in seen and re.fullmatch('[a-f0-9]{64}', sha), f'Invalid manifest row {m}')
            seen.add(m)
            require((tag in ('base','config')) == (manifest == BASE), f'Wrong manifest {m}')
            if tag == 'config':
                config.add(m)
                hashes[Path(m)] = sha
                continue
            require(tag in COUNTS and re.fullmatch(r'Levine(?:\.[A-Za-z0-9_]+)+', m), f'Invalid module {m}')
            groups[tag].append(m)
            if tag in using:
                hashes[source(m)] = sha
    require(config == {'lean-toolchain', 'lakefile.toml', 'lake-manifest.json'}, 'Invalid project hashes')
    for tag in using:
        require(len(groups[tag]) == COUNTS[tag], f'Missing {tag} modules')
    for p, expected in hashes.items():
        require(digest(p) == expected, f'Changed source {p}')
    available, external, dependencies = set(), set(), {}
    for tag in using:
        for m in groups[tag]:
            imports = IMPORTS.findall(source(m).read_text())
            deps = [d for d in imports if d.startswith('Levine.')]
            require(set(deps) <= available, f'Unresolved imports for {m}: {set(deps)-available}')
            external.update(d for d in imports if d.startswith(('Mathlib.', 'Batteries.')))
            available.add(m)
            if tag == group:
                dependencies[m] = deps
    require(external, 'Missing external package roots')
    return groups[group], dependencies, sorted(external), hashes


def targets(modules, dependencies):
    used = {dep for deps in dependencies.values() for dep in deps}
    return [m for m in modules if m not in used]


def write_sha(file, records):
    file.write_text(''.join(f'{sha}  {p}\n' for p, sha in sorted(records.items())))


def pack(group, modules, hashes):
    root = Path('.lake/foundation') / group
    root.mkdir(parents=True, exist_ok=True)
    objs = [obj(m) for m in modules]
    for file in objs:
        require(file.is_file() and not file.is_symlink() and file.stat().st_size > 0,
                f'Invalid or absent object {file}')
    write_sha(root / 'objects.sha256', {f:digest(f) for f in objs})
    write_sha(root / 'sources.sha256', hashes)
    members = [*objs, root / 'objects.sha256', root / 'sources.sha256']
    (root / 'members').write_text(''.join(str(m)+'\n' for m in members))
    output = Path(f'.lake/foundation-{group}.tar.zst')
    for level in (9, 16, 19):
        with subprocess.Popen(['tar', '--no-recursion', '-cf', '-', '-T', str(root / 'members')],
                              stdout=subprocess.PIPE) as tar:
            result = subprocess.run(['zstd', '-q', '-f', f'-{level}', '-T2', '-o', str(output)], stdin=tar.stdout)
            tar.stdout.close()
            require(tar.wait() == result.returncode == 0, 'Archive generation failed')
        n = output.stat().st_size
        print(f'{group} level {level} compressed {len(objs)} objects to {n} bytes', flush=True)
        if n <= LIMITS[group] * 1000000:
            print(f'{digest(output)}  {output}', flush=True)
            return
    raise RuntimeError(f'{group} exceeded its {LIMITS[group]} MB cap')


def main():
    group = os.environ['FOUNDATION_GROUP']
    mode = sys.argv[1]
    modules, deps, external, hashes = inventory(group)
    roots = targets(modules, deps)
    print(f'{group}: {len(modules)} modules, {len(roots)} targets, {len(external)} mathlib roots', flush=True)
    if mode == 'dependencies':
        subprocess.run(['lake', 'exe', 'cache', 'get', *external], check=True)
    elif mode == 'base':
        require(group == 'base' and len(roots) == 23, 'Wrong foundation targets')
        subprocess.run(['lake','build', *['+' + m + ':olean' for m in roots]], check=True)
    elif mode == 'pack':
        pack(group, modules, hashes)
    elif mode == 'plan':
        print(*roots, sep='\n')
    else:
        sys.exit('Invalid mode')


if __name__ == '__main__':
    main()
