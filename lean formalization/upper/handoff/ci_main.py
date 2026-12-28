"""Replay the chart roots imported by GraphBatch in sixteen independent jobs.

Run from the upper project. This driver reads only its assigned sources after
checking the union of every shard's IDs against the reviewed GraphBatch index.
"""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import hashlib
import os
import re
import subprocess
import sys
import time

SCRIPT = Path(__file__).resolve().relative_to(Path.cwd().resolve())
MANIFEST = SCRIPT.with_suffix('.tsv')
INDEX = Path('Levine/GraphBatch.lean')
BASE = Path('.lake/main')
SRC = BASE / 'src'
LIB = Path('.lake/build/lib/lean')
PREFIX = 'Levine.ChartWalshData.'
PROOF = 'Levine.ChartWalshPrice.'
SPECIAL = {f'SignedPivot6_{k}': n for k, n in [(61, 81), (140, 47), (383, 56), (408, 61)]}
AXIOMS = '[propext, Classical.choice, Quot.sound]'
FORBIDDEN = re.compile(r'\b(?:sorry|sorryAx|unsafe|admit|axiom|native_decide|ofReduceBool|implemented_by)\b|#print')
IMPORT = re.compile(r'^import ([\w.]+)$', re.M)
PROOFS = re.compile(r'^namespace Levine\.ChartWalshPrice\.((?:Mixed|SignedPivot)[456]_\d+)$', re.M)


def require(ok, reason):
    if not ok:
        raise ValueError(reason)


def path(mod, ext='.lean'):
    return Path(*mod.split('.')).with_suffix(ext)


def digest(file):
    h = hashlib.sha256()
    with file.open('rb') as stream:
        for buf in iter(lambda: stream.read(1 << 20), b''):
            h.update(buf)
    return h.hexdigest()


def case(label):
    m = re.fullmatch(r'(?:Mixed|SignedPivot)([456])_(0|[1-9][0-9]*)', label)
    require(m, f'Invalid theorem label {label}')
    return int(m[1]), int(m[2]), PROOF + label + '.checked'


def graph():
    text = INDEX.read_text()
    modules = re.findall(r'^import Levine\.ChartWalshData\.((?:StarBatch|SignedPivot|Mixed)[456]_\d+)$', text, re.M)
    require(len(set(modules)) == len(modules) == text.count('import ' + PREFIX) == 968, 'Chart import mismatch')
    labels = {}
    for k, label in re.findall(r'⟨(\d+), (\w+)\.checked⟩', text):
        rank, key, _ = case(label)
        require(k == str(key) and (rank, key) not in labels, f'Duplicate or wrong row {label}')
        labels[rank, key] = label
    require(len(labels) == text.count('.checked⟩') == 1367, 'Unexpected GraphBatch proof count')
    require([sum(r == rank for r, k in labels) for rank in (4, 5, 6)] == [879, 451, 37], 'Wrong rank counts')
    literals = text.split('def mask : ℕ → ℕ', 1)[1].split('| _', 1)[0]
    bits = {int(r): int(mask, 16) for r, mask in re.findall(r'\| ([456]) => (0x[0-9a-fA-F]+)', literals)}
    require(bits == {rank: sum(1 << k for r, k in labels if r == rank) for rank in (4, 5, 6)},
            'GraphBatch masks disagree with listed proofs')
    return set(modules), set(labels.values())


def load(shard):
    require(0 <= shard < 16, 'Invalid shard')
    modules, labels = graph()
    seen, proofs, names = set(), set(), {}
    counts = [0] * 16
    for line in MANIFEST.read_text().splitlines():
        job, name, sha, entries = line.split('\t')
        j = int(job)
        require(0 <= j < 16 and re.fullmatch('[0-9a-f]{64}', sha), f'Invalid manifest line for {name}')
        require(name in modules and name not in seen, f'Unexpected chart import {name}')
        seen.add(name)
        ids = entries.split(',')
        for label in ids:
            require(label in labels and label not in proofs, f'Unexpected or repeated proof {label}')
            proofs.add(label)
        counts[j] += 1
        if j == shard:
            names[name] = sha, ids
    require(modules == seen and labels == proofs and min(counts) >= 50 and max(counts) <= 75,
            'Incomplete manifest or unbalanced shards')
    return names


def gather(name):
    """Check chart-local import closure and preserve dependency order."""
    root = PREFIX + name
    nodes, active = {}, set()
    def visit(mod):
        if mod in nodes:
            return
        require(mod not in active, f'Import cycle at {mod}')
        active.add(mod)
        src = path(mod)
        raw = src.read_bytes()
        text = raw.decode()
        deps = IMPORT.findall(text)
        require(len(deps) == text.count('import ') and not FORBIDDEN.search(text),
                f'Unexpected import or proof construct in {mod}')
        for dep in deps:
            if dep.startswith(PREFIX):
                require(name in SPECIAL and re.fullmatch(re.escape(root) + r'[A-Z]\w*(?:\.\w+)+', dep),
                        f'Unexpected chart dependency {dep}')
                visit(dep)
        nodes[mod] = (deps, text, hashlib.sha256(raw).hexdigest(), len(raw))
        active.remove(mod)
    visit(root)
    require(len(nodes) == SPECIAL.get(name, 1), f'Changed chart closure for {name}')
    return nodes


def pack(name, nodes):
    """Use the checked 425000-byte grouping for four split rank-six roots."""
    root = PREFIX + name
    if name not in SPECIAL:
        return {root: nodes[root][1]}
    groups, chunk, size = [], [], 0
    for mod, (_, text, _, n) in nodes.items():
        require(not any(orig in nodes for orig in re.findall(r'^open private .* from (.*)$', text, re.M)),
                f'Private import whose owner would change in {mod}')
        if chunk and size + n > 425000 and mod != root:
            groups.append(chunk)
            chunk, size = [], 0
        chunk.append(mod)
        size += n
    groups.append(chunk)
    owner = {m: g[-1] for g in groups for m in g}
    result = {}
    for group in groups:
        out, imports, body = group[-1], {}, []
        for mod in group:
            deps, text, _, _ = nodes[mod]
            for dep in deps:
                target = owner.get(dep, dep)
                if target != out:
                    require(dep not in nodes or target in result, f'Forward dependency {dep}')
                    imports[target] = None
            tail = re.sub(r'^import [\w.]+\n', '', text, flags=re.M)
            require('import ' not in tail, f'Unexpected chart import in {mod}')
            if tail.strip():
                body.append(f'-- {mod}\n' + tail)
        result[out] = ''.join(f'import {d}\n' for d in imports) + '\n' + '\n'.join(body)
    seen, todo = set(), [root]
    while todo:
        mod = todo.pop()
        if mod not in seen:
            seen.add(mod)
            todo.extend(d for d in IMPORT.findall(result[mod]) if d in result)
    require(seen == set(result), f'Unreachable declarations in {name}')
    return result


def chart(name, expected=None):
    nodes = gather(name)
    labels = ([name] if name in SPECIAL else PROOFS.findall(next(iter(nodes.values()))[1]))
    require(labels and len(labels) == len(set(labels)), f'Unexpected proof namespaces in {name}')
    source_hashes = {path(m): v[2] for m, v in nodes.items()}
    sha = hashlib.sha256(''.join(f'{m}\t{v[2]}\n' for m, v in nodes.items()).encode()).hexdigest()
    if expected is not None:
        require((sha, labels) == expected, f'Changed chart inputs or theorem map for {name}')
    checks = []
    for label in labels:
        r, k, thm = case(label)
        stmt = f'theorem checked : PhysicalChartRanks.Checked (Archive.basis {r} {k})'
        require(sum(v[1].count(stmt) for v in nodes.values()) == 1, f'Missing or ambiguous statement {label}')
        checks.append(thm)
    if name.startswith('StarBatch'):
        checks.append(PROOF + name + '.index')
    files = pack(name, nodes)
    files[PREFIX + name] += '\n' + ''.join('#print axioms ' + t + '\n' for t in checks)
    return sha, labels, files, checks, source_hashes


def closure(roots):
    external, seen, queue = set(), set(), list(roots)
    while queue:
        mod = queue.pop()
        if mod in seen:
            continue
        seen.add(mod)
        if mod.startswith('Levine.'):
            require(not mod.startswith(PREFIX), f'Chart dependency escaped packing: {mod}')
            queue.extend(IMPORT.findall(path(mod).read_text()))
        elif mod.startswith(('Mathlib.', 'Batteries.')):
            external.add(mod)
    require(external, 'Missing mathlib dependencies')
    return sorted(external), sorted(m for m in seen if m.startswith('Levine.'))


def prepare(names):
    roots = {'Levine.OrderedGraphIndex'}
    sources = {p: digest(p) for p in (INDEX, SCRIPT, MANIFEST, Path('lean-toolchain'), Path('lake-manifest.json'))}
    for name, expected in names.items():
        _, _, files, _, inputs = chart(name, expected)
        sources.update(inputs)
        for mod, text in files.items():
            roots.update(d for d in IMPORT.findall(text) if d.startswith('Levine.') and d not in files)
            src = SRC / path(mod)
            src.parent.mkdir(parents=True, exist_ok=True)
            src.write_text(text)
    external, common = closure(roots)
    sources.update({path(m): digest(path(m)) for m in common})
    (BASE / 'roots').write_text(''.join(m + '\n' for m in sorted(roots)))
    (BASE / 'sources.sha256').write_text(''.join(f'{h}  {f}\n' for f, h in sorted(sources.items())))
    print(f'{len(names)} modules, {len(roots)} direct common imports, {len(common)} common sources', flush=True)
    return external


def audit(report, checks):
    text = ' '.join(report.split())
    if re.search(r'\b(sorry|sorryAx|admit|native_decide|error)\b', text):
        raise RuntimeError(text[-800:])
    for decl in checks:
        if text.count(f"'{decl}' depends on axioms: {AXIOMS}") != 1:
            raise RuntimeError(f'Unexpected axiom report for {decl}: {text[-800:]}')


def compile_one(mod, src, checks, memory, install=True):
    obj = BASE / path(mod, '.olean')
    obj.parent.mkdir(parents=True, exist_ok=True)
    args = ['lean', '-j1', '-s131072', f'-M{memory}', '-R', str(SRC), '-o', str(obj), str(src)]
    result = subprocess.run(args, text=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, timeout=3600)
    if result.returncode or not obj.is_file() or not obj.stat().st_size:
        raise RuntimeError(f'{mod} exit {result.returncode}: {result.stdout[-1200:]}')
    audit(result.stdout, checks)
    if install:
        # Lean resolves all Levine.* imports in the first package root it finds.
        target = LIB / path(mod, '.olean')
        target.parent.mkdir(parents=True, exist_ok=True)
        if target.exists():
            require(digest(target) == digest(obj), f'Conflicting shared cache at {target}')
        else:
            os.link(obj, target)
    return result.stdout


def verify_one(task):
    name, expected, memory = task
    start = time.monotonic()
    try:
        _, _, files, checks, _ = chart(name, expected)
        for mod, text in files.items():
            src = SRC / path(mod)
            require(src.read_text() == text, f'Prepared source differs for {mod}')
            compile_one(mod, src, checks if mod == PREFIX + name else [], memory)
        print(f'Accepted {name} with {len(expected[1])} chart proofs in {time.monotonic()-start:.1f}s', flush=True)
        return True
    except Exception as exc:
        print(f'::error::{name} {str(exc)[:1000]}', flush=True)
        return False


def verify(names, start, stop):
    interval = list(names)[start:min(stop, len(names))]
    require(start >= 0 and stop > start and interval, 'Bad chart interval')
    # The largest individual proofs may need most of the memory on a runner.
    heavy = [m for m in interval if re.match(r'\w+6_', m) or path(PREFIX + m).stat().st_size > 1400000]
    results = [verify_one((m, names[m], 10000)) for m in heavy]
    with ThreadPoolExecutor(max_workers=2) as pool:
        results += list(pool.map(verify_one, [(m, names[m], 5100) for m in interval if m not in heavy]))
    require(all(results), 'One or more chart proofs failed')


def index(shard, names):
    ns = f'Levine.MainReplay{shard}'
    rows = [case(label) for _, labels in names.values() for label in labels]
    checks = []
    lines = ['import Levine.OrderedGraphIndex', *('import ' + PREFIX + m for m in names),
             'namespace ' + ns, 'open MiddleRankIndex', 'set_option maxHeartbeats 0',
             'set_option maxRecDepth 65536', 'set_option Elab.async false']
    for r in sorted({r for r, _, _ in rows}):
        parts = sorted((k, t) for j, k, t in rows if j == r)
        bits = sum(1 << k for k, _ in parts)
        contents = ',\n  '.join(f'⟨{k}, {t}⟩' for k, t in parts)
        lines += [f'def rank{r} : Verified {r} := Verified.ordered [\n  {contents}]',
                  f'theorem bits{r} : rank{r}.bits = {bits:#x} := by decide +kernel']
        checks.append(f'{ns}.rank{r}')
    lines += ['end ' + ns] + [f'#print axioms {t}' for t in checks]
    return ns, '\n'.join(lines) + '\n', checks


def join(shard, names):
    subprocess.run(['sha256sum', '--quiet', '--check', str(BASE / 'sources.sha256')], check=True)
    objects = []
    for name, expected in names.items():
        for mod, text in chart(name, expected)[2].items():
            src, obj = SRC / path(mod), BASE / path(mod, '.olean')
            require(src.read_text() == text, f'Changed chart source {src}')
            require(digest(obj) == digest(LIB / path(mod, '.olean')), f'Changed chart object {obj}')
            objects.append(obj)
    ns, text, checks = index(shard, names)
    src = SRC / path(ns)
    src.write_text(text)
    print(compile_one(ns, src, checks, 10000, install=False), flush=True)
    objects.append(BASE / path(ns, '.olean'))
    require(len(set(objects)) == len(objects), 'Duplicate cache objects')
    (BASE / 'objects.sha256').write_text(''.join(f'{digest(obj)}  {obj}\n' for obj in sorted(objects)))
    members = [*sorted(objects), BASE / 'sources.sha256', BASE / 'objects.sha256']
    (BASE / 'members').write_text(''.join(str(obj) + '\n' for obj in members))
    print(f'::notice::Verified {len(names)} roots, {sum(len(ids) for _,ids in names.values())} proof IDs, '
          f'{len(objects)} objects', flush=True)


def main():
    shard = int(os.environ['MAIN_SHARD'])
    names = load(shard)
    mode = sys.argv[1]
    if mode == 'dependencies':
        subprocess.run(['lake', 'exe', 'cache', 'get', *prepare(names)], check=True)
    elif mode == 'common':
        roots = (BASE / 'roots').read_text().splitlines()
        subprocess.run(['lake', 'build', *['+' + m + ':olean' for m in roots]], check=True)
    elif mode == 'verify':
        verify(names, *map(int, sys.argv[2:]))
    elif mode == 'join':
        join(shard, names)
    else:
        sys.exit('Unknown command')


if __name__ == '__main__':
    main()
