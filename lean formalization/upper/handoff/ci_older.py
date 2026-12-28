"""Independent Linux Lean checks for historical literals and the rank-three replay."""
from concurrent.futures import ThreadPoolExecutor, wait, FIRST_COMPLETED
from collections import defaultdict
from pathlib import Path
import hashlib
import os
import re
import subprocess
import sys
import time

from ci_oldpack import (CASES, LIMIT, IMPORTS, R3JOIN, digest, render, require, source)

HERE = Path(__file__).resolve().parent.relative_to(Path.cwd().resolve())
LIB = Path('.lake/build/lib/lean')
EXPECTED = {
    # Original inputs, dependency-only inputs, extra support objects, generated modules
    'rank3': (10144, 1881, 451, 466),
    'lit0': (1020, 564, 1, 165),
    'lit1': (818, 572, 1, 124),
    'lit2': (833, 571, 0, 117),
}


def obj(m):
    return LIB / source(m).with_suffix('.olean')


def area(group):
    return Path('.lake/older') / group


def sha(text):
    return hashlib.sha256(text.encode()).hexdigest()


def load(group):
    require(group in EXPECTED, 'Invalid replay group')
    literal = group != 'rank3'
    src = HERE / ('ci_literal.tsv' if literal else 'ci_rank3.tsv')
    assigned = defaultdict(dict)
    keys = set()
    config = {'lake-manifest.json', 'lean-toolchain', 'lakefile.toml'}
    if not literal:
        config.add('handoff/pack_rank_three.py')
    for row in src.read_text().splitlines():
        job, kind, item, h = row.split('\t')
        require(re.fullmatch('[0-9a-f]{64}', h), f'Bad digest in {row}')
        if kind == 'config':
            require(job == 'both' and item in config, f'Invalid config row {item}')
        else:
            require(job in (CASES if literal else ['rank3']) and kind in ('common','input','support','output'),
                    f'Wrong manifest row {item}')
            require(re.fullmatch(r'Levine(?:\.[A-Za-z0-9_]+)+', item), f'Bad module name {item}')
        if job in (group,'both'):
            require(item not in assigned[kind], f'Duplicate {kind} row {item}')
            assigned[kind][item] = h
        if kind in ('output','support'):
            require(item not in keys, f'Competing cached charts for {item}')
            keys.add(item)
    require(set(assigned['config']) == config, 'Incomplete project hashes')
    stats = tuple(len(assigned[k]) for k in ('input','common','support','output'))
    require(stats == EXPECTED[group], f'Wrong counts for {group}: {stats}')
    expected = {Path(p): h for p,h in assigned['config'].items()}
    for kind in ('common','support','input'):
        for mod,h in assigned[kind].items():
            p = source(mod)
            require(p not in expected, f'Duplicate input file {p}')
            expected[p] = h
    for p,h in expected.items():
        require(digest(p) == h, f'Changed proof input {p}')
    for p in (src,HERE/'ci_older.py',HERE/'ci_oldpack.py'):
        expected[p] = digest(p)
    return assigned, expected


def prepared(group, assigned, write=False):
    inputs = set(assigned['input'])
    if write:
        _, fresh = render(group, inputs)
        require(set(fresh) == set(assigned['output']), 'Generated module names differ')
    root = area(group) / 'src'
    direct = set(assigned['common']) | set(assigned['support'])
    packed = set(assigned['output'])
    require(not direct & packed, 'A generated module also occurs among its prerequisites')
    reached, external, roots, dependencies = set(), set(), set(), {}
    for mod in [*assigned['common'], *assigned['support'], *assigned['output']]:
        generated = mod in packed
        src = root / source(mod) if generated else source(mod)
        text = fresh[mod] if write and generated else src.read_text()
        if generated:
            require(sha(text) == assigned['output'][mod], f'Unexpected generated source {mod}')
            require(not re.search(r'\b(?:unsafe|sorry|sorryAx|axiom|admit|native_decide|ofReduceBool)\b',text),
                    f'Unexpected proof construct in {mod}')
            if write:
                src.parent.mkdir(exist_ok=True, parents=True)
                src.write_text(text)
            dependencies[mod] = []
        for dep in IMPORTS.findall(text):
            if dep.startswith('Levine.'):
                if generated and dep in packed:
                    dependencies[mod].append(dep)
                else:
                    require(dep in direct, f'Unknown support {dep} in {mod}')
                    if generated:
                        roots.add(dep)
                    else:
                        reached.add(dep)
            elif dep.startswith(('Mathlib.', 'Batteries.')):
                external.add(dep)
    require(direct == reached | roots, 'Unused or missing support source')
    require(external and roots, 'Empty dependency closure')
    if write:
        (area(group) / 'roots').write_text(''.join(m + '\n' for m in sorted(roots)))
    return dependencies, sorted(external)


def audit(text, report):
    clean = ' '.join(report.split())
    require(not re.search(r'\b(?:sorry|sorryAx|admit|native_decide)\b|error:',clean), clean[-1000:])
    standard = {'propext', 'Classical.choice', 'Quot.sound'}
    for name in re.findall(r'^#print axioms ([\w.]+)$', text, re.M):
        hits = re.findall(rf"'{re.escape(name)}' (?:depends on axioms: \[([^\]]*)\]|does not depend on any axioms)",clean)
        require(len(hits)==1, f'Expected one axiom report for {name}')
        used = {n.strip() for n in hits[0].split(',') if n.strip()}
        require(used <= standard, f'Unexpected axiom in {name}: {used}')
        if name.endswith(('.complete','.checked','.rank6','.index')):
            require(used == standard, f'Unexpected axiom report for {name}: {used}')


def verify_one(group, mod, expected, memory):
    directory = area(group) / 'src'
    src = directory / source(mod)
    text = src.read_text()
    require(sha(text) == expected, f'Changed source for {mod}')
    target = obj(mod)
    require(not target.exists() and not target.is_symlink(), f'Unexpected restored object for {mod}')
    target.parent.mkdir(parents=True, exist_ok=True)
    args = ['lean','-j1','-s131072',f'-M{memory}','-R',str(directory),'-o',str(target),str(src)]
    start = time.monotonic()
    res = subprocess.run(args,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,timeout=3900)
    if res.returncode or not target.is_file() or not target.stat().st_size:
        raise RuntimeError(f'{mod}: Lean exit {res.returncode}: {res.stdout[-1200:]}')
    audit(text, res.stdout)
    if '#print axioms ' in text:
        print(res.stdout,flush=True)
    return round(time.monotonic()-start, 1)


def schedule(group, outputs, deps, workers=2):
    children, left = defaultdict(list), {}
    size = {}
    for mod, inputs in deps.items():
        left[mod] = len(set(inputs))
        for name in set(inputs):
            children[name].append(mod)
        n = (area(group) / 'src' / source(mod)).stat().st_size
        size[mod] = min(workers, 2 if n>440000 or len(inputs)>75 else 1)
    pending = {m for m in deps if left[m]==0}
    active, free, done = {}, workers, 0
    with ThreadPoolExecutor(max_workers=workers) as pool:
        while pending or active:
            for m in sorted(pending, key=lambda m: (-len(children[m]), m)):
                n = size[m]
                if n > free:
                    continue
                pending.remove(m)
                active[pool.submit(verify_one,group,m,outputs[m],10600 if n>1 else 5300)] = m
                free -= n
                if free == 0:
                    break
            require(active, 'No eligible task')
            for result in wait(active,return_when=FIRST_COMPLETED)[0]:
                m = active.pop(result)
                elapsed = result.result()
                done += 1
                print(f'[{done}/{len(outputs)}] {m} {elapsed}s',flush=True)
                free += size[m]
                for child in children[m]:
                    left[child] -= 1
                    if left[child] == 0:
                        pending.add(child)
    require(done == len(outputs), 'Incomplete graph or cycle')


def checksums(path, hashes):
    path.write_text(''.join(f'{h}  {p}\n' for p,h in sorted(hashes.items())))


def archive(group, assignment, sources, external):
    work = area(group)
    members = [obj(m) for kind in ('output','support') for m in assignment[kind]]
    require(len(members)==len(set(members)), 'Duplicate object paths')
    checksums(work/'objects.sha256',{p:digest(p) for p in members})
    checksums(work/'sources.sha256',sources)
    checksums(work/'common.sha256',external)
    members += [work/f'{name}.sha256' for name in ('objects','sources','common')]
    (work/'members').write_text(''.join(str(f)+'\n' for f in sorted(members)))
    out = Path(f'.lake/older-{group}.tar.zst')
    for level in (9,16,19):
        with subprocess.Popen(['tar','--no-recursion','-cf','-','-T',str(work/'members')],
                              stdout=subprocess.PIPE) as tar:
            result = subprocess.run(['zstd','-q','-f',f'-{level}','-T2','-o',str(out)],stdin=tar.stdout)
            tar.stdout.close()
            require(tar.wait() == result.returncode == 0, 'Packing failed')
        n = out.stat().st_size
        print(f'{group} level {level}: {n} archive bytes',flush=True)
        if n<=LIMIT[group]*1000000:
            print(f'{digest(out)}  {out}',flush=True)
            return
    raise RuntimeError(f'{group} cache exceeds {LIMIT[group]} MB')


def main():
    mode = sys.argv[1]
    group = os.environ['OLDER_GROUP']
    assigned, hashes = load(group)
    if mode == 'dependencies':
        _, external = prepared(group,assigned,write=True)
        subprocess.run(['lake','exe','cache','get', *external],check=True)
    elif mode == 'common':
        roots = (area(group)/'roots').read_text().splitlines()
        require(roots and set(roots) <= set(assigned['support']) | set(assigned['common']), 'Unexpected build roots')
        subprocess.run(['lake','build', *['+'+m+':olean' for m in roots]],check=True)
    elif mode == 'verify':
        deps,_ = prepared(group,assigned)
        os.environ['LEAN_PATH'] = str(LIB.resolve()) + os.pathsep + os.environ['LEAN_PATH']
        known = {obj(m):digest(obj(m)) for m in assigned['common']}
        schedule(group,assigned['output'],deps)
        require(load(group)[1] == hashes, 'Sources changed during replay')
        require(all(digest(p)==h for p,h in known.items()), 'Shared dependency changed')
        archive(group,assigned,hashes,known)
    else:
        sys.exit('Expected dependencies, common or verify')


if __name__ == '__main__':
    main()
