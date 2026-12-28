"""Pack the chart roots of the checked GraphBatch inventory."""
from pathlib import Path
import hashlib, re
INDEX=Path('Levine/GraphBatch.lean')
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
