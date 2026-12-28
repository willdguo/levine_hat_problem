"""Pure Lean source preparation for the eleven literal charts and rank three."""
from collections import OrderedDict
from pathlib import Path
import hashlib
import re

PREFIX = 'Levine.ChartWalshData.'
IMPORTS = re.compile(r'^import ([\w.]+)$', re.M)
R3JOIN = 'Levine.RankThreeConditionalJoin'
CASES = {'lit0': (8,), 'lit1': (22, 37, 67, 177, 241, 440), 'lit2': (110, 210, 239, 240)}
LIMIT = {'lit0': 166, 'lit1': 92, 'lit2': 92, 'rank3': 300}


def require(ok, why):
    if not ok:
        raise ValueError(why)


def source(mod):
    return Path(*mod.split('.')).with_suffix('.lean')


def digest(p):
    h = hashlib.sha256()
    with p.open('rb') as stream:
        for block in iter(lambda: stream.read(1<<20), b''):
            h.update(block)
    return h.hexdigest()


def rank3(members):
    # Reproduce handoff/pack_rank_three.py with a frozen list of input files.
    # An unrelated preexisting .olean never controls which declarations get packed.
    import pack_rank_three as pack
    nodes, active = {}, set()
    def visit(mod):
        if mod not in members or mod in nodes:
            return
        require(mod not in active, f'Import cycle at {mod}')
        active.add(mod)
        deps, body = [], []
        for line in source(mod).read_text().splitlines(keepends=True):
            header = re.fullmatch(r'import ([\w.]+)', line.strip())
            if header:
                deps.append(header[1])
                visit(header[1])
            else:
                require(not line.lstrip().startswith(('import ', 'public import ', 'module ')), mod)
                body.append(line)
        nodes[mod] = (deps, ''.join(body))
        active.remove(mod)
    visit(R3JOIN)
    require(set(nodes) == members and len(nodes) == 10144, 'Rank-three source closure changed')
    owner, packed = pack.groups(nodes, 8)
    plan = pack.plan(nodes, owner, packed, R3JOIN)
    require(len(plan) == 465, 'Unexpected number of rank-three groups')
    return {m: t for m, (_, t) in plan.items()}


def literal(k):
    """Pack supports in dependency order. Keep duplicate private names in separate files."""
    root = PREFIX + f'SignedPivot6_{k}'
    nodes, active = {}, set()
    def visit(m):
        if m in nodes:
            return
        require(m not in active, f'Cycle at {m}')
        active.add(m)
        raw = source(m).read_bytes()
        text = raw.decode()
        deps = IMPORTS.findall(text)
        require(len(deps)==text.count('import '), f'Nonstandard import in {m}')
        for d in deps:
            if d.startswith(PREFIX):
                require(d.startswith((root+'Parts.', root+'Literals.', root+'PaidLiterals.')), d)
                visit(d)
        ns, names = [], set()
        for line in text.splitlines():
            if line.startswith('namespace '):
                ns.append(line.split()[1])
            elif line.startswith('end ') and ns:
                ns.pop()
            elif line.startswith('open private '):
                require(root not in line, f'Private declaration would change module in {m}')
            else:
                decl = re.match(r'^(?:private |noncomputable )*(?:theorem|lemma|def|abbrev) (\w+)', line)
                if decl:
                    full = '.'.join([*ns, decl[1]])
                    require(full not in names, f'Duplicate declaration {full}')
                    names.add(full)
        require(not ns, f'Unbalanced namespace in {m}')
        nodes[m] = deps, text, len(raw), names
        active.remove(m)
    visit(root)
    final, = nodes[root][0]
    parent, = (m for m in nodes[final][0] if m in nodes)
    require(list(nodes)[-3:] == [parent, final, root], f'Changed terminal chain for {k}')
    groups, chunk, names, total = [], [], set(), 0
    for mod, (_, _, n, own) in nodes.items():
        if mod in (root, final):
            continue
        if chunk and (total+n>260000 or names & own):
            groups.append(chunk)
            chunk, names, total = [], set(), 0
        chunk.append(mod)
        names.update(own)
        total += n
    groups.append(chunk)
    owner = {m: g[-1] for g in groups for m in g}
    output = {}
    for group in groups:
        imports, bodies = {}, []
        for m in group:
            deps, text, _, _ = nodes[m]
            for dep in deps:
                target = owner.get(dep, dep)
                if target != group[-1]:
                    require(dep not in owner or target in output, f'Forward import {dep}')
                    imports[target] = None
            body = ''.join(s for s in text.splitlines(keepends=True) if not s.strip().startswith('import '))
            bodies.append(f'-- {m}\n' + body)
        output[group[-1]] = ''.join(f'import {d}\n' for d in imports) + '\n' + '\n'.join(bodies)
    require(owner[parent] == parent, f'Final support import moved for {k}')
    # The root is an import-only wrapper. Retain the original final theorem and
    # its direct import of the last checked group, under the public module name.
    require(not IMPORTS.sub('', nodes[root][1]).strip(), f'Unexpected root body in {root}')
    deps, text, _, _ = nodes[final]
    tail = ''.join(s for s in text.splitlines(keepends=True) if not s.strip().startswith('import '))
    require(tail.count(f'theorem checked : PhysicalChartRanks.Checked (Archive.basis 6 {k})') == 1, root)
    output[root] = ''.join(f'import {d}\n' for d in deps) + f'\n-- {final}\n' + tail
    return set(nodes), output


def literal_audit(group):
    keys = sorted(CASES[group])
    ns = 'Levine.LiteralAudit' + group[-1]
    imports = [f'import {PREFIX}SignedPivot6_{k}' for k in keys]
    thms = [f'Levine.ChartWalshPrice.SignedPivot6_{k}.checked' for k in keys]
    rows = ',\n  '.join(f'⟨{k}, {thm}⟩' for k, thm in zip(keys, thms))
    bits = sum(1 << k for k in keys)
    lines = ['import Levine.OrderedGraphIndex', *imports, 'namespace ' + ns,
             'open MiddleRankIndex', 'set_option maxHeartbeats 0',
             'set_option maxRecDepth 65536', 'set_option Elab.async false',
             f'def rank6 : Verified 6 := Verified.ordered [\n  {rows}]',
             f'theorem exactMask : rank6.bits = {bits:#x} := by decide +kernel',
             'end ' + ns, *(f'#print axioms {t}' for t in thms), f'#print axioms {ns}.rank6']
    return ns, '\n'.join(lines) + '\n'


RANK_AUDIT = '''import Levine.RankThreeConditionalJoin

namespace Levine.FullThreeAudit
open SpaceCensus PhysicalChartRanks

def needed (k : ℕ) : Bool :=
  MarkedCensus.remaining 3 k && !RankThreeVerified.index.bits.testBit k

theorem count : ((List.range (Archive.count 3)).filter needed).length = 419 :=
  RankThreeVerified.count

theorem checked (k : Fin (Archive.count 3)) (h : needed k.val = true) :
    Checked (Archive.basis 3 k.val) :=
  RankThreeConditionalCoverage.complete k (Bool.and_eq_true_iff.mp h).1

end Levine.FullThreeAudit
#print axioms Levine.RankThreeConditionalCoverage.complete
#print axioms Levine.FullThreeAudit.count
#print axioms Levine.FullThreeAudit.checked
'''


def render(group, members=None):
    if group == 'rank3':
        files = rank3(members)
        files['Levine.FullThreeAudit'] = RANK_AUDIT
    else:
        inputs, files = set(), {}
        for key in CASES[group]:
            raw, packed = literal(key)
            require(not (raw & inputs) and not (set(packed)&set(files)), f'Overlapping literals {key}')
            inputs.update(raw)
            files.update(packed)
        require(members is None or members == inputs, f'Changed sources for {group}')
        members = inputs
        audit, text = literal_audit(group)
        files[audit] = text
    return members, files
