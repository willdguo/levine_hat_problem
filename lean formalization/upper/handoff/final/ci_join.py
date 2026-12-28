"""Generate a proof-carrying partition and final Lean join from exact chart manifests.

Run from the upper project root. --stars accepts r/k lines. --signed also accepts
SignedPivotr_k. Main and Replayed are included unless --without-main is given.
A nonempty residual keeps every missing proof an explicit argument.
"""
import argparse
from dataclasses import dataclass
from pathlib import Path
import re
import shutil

ranks = {4: ('Four', 1722), 5: ('Five', 1478), 6: ('Six', 263)}
options = ['set_option maxHeartbeats 0', 'set_option maxRecDepth 65536',
           'set_option Elab.async false']


def masks():
    result = {}
    for r, (name, count) in ranks.items():
        src = Path(f'Levine/OldMiddleRank{name}Masks.lean').read_text()
        bits, = re.findall(r'^def openMask : ℕ := (0x[0-9a-fA-F]+)$', src, re.M)
        result[r] = int(bits, 16)
        if result[r].bit_count() != count:
            raise ValueError(f'Unexpected count for rank {r}')
    return result


@dataclass(frozen=True)
class Segment:
    name: str
    module: str
    index: str
    proof: str
    mask: int


def main_index(stem, ns, label):
    src = Path(f'Levine/{stem}.lean').read_text().split('def mask : ℕ → ℕ', 1)[1].split('| _', 1)[0]
    for r, bits in re.findall(r'^  \| ([456]) => (0x[0-9a-fA-F]+)$', src, re.M):
        yield int(r), Segment(label + r, 'Levine.' + stem, f'({ns}.index {r})',
                              f'({ns}.bits_eq {r})', int(bits, 16))


def read_manifest(path, signed):
    rows = []
    for i, line in enumerate(path.read_text().splitlines(), start=1):
        m = re.fullmatch(r'([456])/(0|[1-9][0-9]*)', line)
        if signed and not m:
            m = re.fullmatch(r'SignedPivot([456])_(0|[1-9][0-9]*)', line)
        if not m:
            raise ValueError(f'{path}:{i}: malformed chart ID')
        rows.append(tuple(map(int, m.groups())))
    if not rows or len(set(rows)) != len(rows):
        raise ValueError(f'{path}: empty manifest or repeated chart')
    return rows


def emit_index(name, kind, cases):
    imports = [f'import Levine.ChartWalshData.{kind}{r}_{k}' for r, k in sorted(cases)]
    ns = f'Levine.CI.{name}'
    lines = ['import Levine.OrderedGraphIndex', *imports, '', f'namespace {ns}',
             'open MiddleRankIndex ChartWalshPrice', *options]
    checks = []
    pieces = []
    for r in ranks:
        keys = sorted(k for j, k in cases if j == r)
        if not keys:
            continue
        bits = sum(1 << k for k in keys)
        rows = ',\n  '.join(f'⟨{k}, SignedPivot{r}_{k}.checked⟩' for k in keys)
        lines += ['', f'def rank{r} : Verified {r} := Verified.ordered [\n  {rows}]',
                  f'theorem bits{r} : rank{r}.bits = {bits:#x} := by decide +kernel']
        checks.append(f'#print axioms {ns}.rank{r}')
        pieces.append((r, Segment(name + 'r' + str(r), 'GraphJoin.' + name,
                                  f'{ns}.rank{r}', f'{ns}.bits{r}', bits)))
    return lines + ['', 'end ' + ns, '', *checks], pieces


def emit_partition(seg):
    lines = ['import GraphJoin.CIIndex', *(f'import Levine.OldMiddleRank{s}Masks'
              for s, _ in ranks.values()), '', 'namespace Levine.CI.Plan', *options]
    for r, (word, count) in ranks.items():
        parts = seg[r]
        for p in parts:
            lines.append(f'def {p.name} : ℕ := {p.mask:#x}')
        labels = ', '.join(p.name for p in parts)
        lines += ['', f'def masks{r} : List ℕ := [{labels}]',
                  f'theorem exact{r} : Partition {r} OldMiddleRank{word}.openMask {count} masks{r} := by',
                  '  refine ⟨?_, ?_, ?_⟩ <;> decide +kernel']
        args = [f'    (h_{p.name} : Covers {r} {p.name})' for p in parts]
        terms = ['    ' + '.cons h_' + p.name + ' (' for p in parts]
        lines += ['', f'theorem combine{r}', *args,
                  f'    : Covers {r} OldMiddleRank{word}.openMask :=',
                  f'  exact{r}.sound (', *terms, '    .nil' + ')' * (len(parts) + 1)]
        for p in parts:
            if not p.module:
                lines += ['', f'theorem missingCount{r} : rows {r} {p.name} = {p.mask.bit_count()} := by',
                          '  decide +kernel']
    return lines + ['', 'end Levine.CI.Plan']


def emit_join(seg):
    modules = sorted({p.module for parts in seg.values() for p in parts if p.module})
    lines = ['import GraphJoin.CIPartition', 'import GraphJoin.CIBridge',
             'import Levine.RankThreeConditionalJoin', *(f'import {m}' for m in modules),
             '', 'namespace Levine.CI', 'open Plan', *options]
    args, values = [], []
    for r in ranks:
        for p in seg[r]:
            if p.module:
                lines += ['', f'private theorem proof_{p.name} : Covers {r} {p.name} :=',
                          f'  ofIndex {p.index} {p.proof}']
            else:
                args.append(f' (proof_{p.name} : Covers {r} {p.name})')
                values.append(' proof_' + p.name)
    suffix = 'OfMissing' if args else ''
    params, use = ''.join(args), ''.join(values)
    lines += ['', f'theorem graphs{suffix}{params} : PhysicalRemainder.Required :=',
              '  physical RankThreeConditionalCoverage.complete']
    for r in ranks:
        lines.append(f'    (combine{r}' + ''.join(' proof_' + p.name for p in seg[r]) + ')')
    lines += ['', f'theorem upper{suffix}{params} : UnrestrictedUpperBound :=',
              f'  unrestrictedUpperBound_of_physicalRemainder (graphs{suffix}{use})',
              '', f'theorem value{suffix}{params} : gameValue = 7 / 20 :=',
              f'  gameValue_eq_of_unrestrictedUpperBound (upper{suffix}{use})',
              '', 'end Levine.CI', '', '#print axioms Levine.CI.total',
              *(f'#print axioms Levine.CI.Plan.exact{r}' for r in ranks),
              *(f'#print axioms Levine.CI.{t}{suffix}' for t in ('graphs', 'upper', 'value'))]
    return lines


def generate(opt):
    left = masks()
    seg = {r: [] for r in ranks}
    outputs = {}
    def add(parts):
        for r, p in parts:
            conflict = p.mask & ~left[r]
            if conflict:
                k = (conflict & -conflict).bit_length() - 1
                raise ValueError(f'{p.name}: repeated or non-open chart {r}/{k}')
            left[r] ^= p.mask
            seg[r].append(p)
    if not opt.without_main:
        add(main_index('GraphBatch', 'GraphBatch', 'main'))
        add(main_index('GraphBatchReplayed', 'GraphBatch.Replayed', 'replayed'))
    for kind, files in (('SignedPivot', opt.signed), ('StarBatch', opt.stars)):
        for i, path in enumerate(files):
            cases = read_manifest(path, kind == 'SignedPivot')
            if any(k > left[r].bit_length() for r, k in cases):
                raise ValueError(f'{path}: chart outside open or already assigned range')
            for j in range(0, len(cases), opt.block):
                name = f'{kind}Set{i}Part{j // opt.block}'
                outputs[name], parts = emit_index(name, kind, cases[j:j + opt.block])
                add(parts)
    missing = []
    for r, bits in left.items():
        if bits:
            seg[r].append(Segment(f'missing{r}', '', '', '', bits))
            missing += [f'{r}/{k}' for k in range(bits.bit_length()) if (bits >> k) & 1]
        print(f'rank {r}  {ranks[r][1] - bits.bit_count()} assigned  {bits.bit_count()} missing')
    if missing and opt.require_complete:
        raise ValueError('Missing proofs for ' + str(len(missing)) + ' charts')
    outputs['CIPartition'] = emit_partition(seg)
    outputs['CIJoin'] = emit_join(seg)
    dest = opt.out / 'GraphJoin'
    dest.mkdir(parents=True, exist_ok=True)
    for template in ('CIIndex.lean', 'CIBridge.lean'):
        src = Path(__file__).with_name('GraphJoin') / template
        if src.resolve() != (dest / template).resolve():
            shutil.copyfile(src, dest / template)
    for name, lines in outputs.items():
        (dest / (name + '.lean')).write_text('\n'.join(lines) + '\n')
    (opt.out / 'missing.txt').write_text(''.join(row + '\n' for row in missing))
    order = ['CIIndex', 'CIPartition', 'CIBridge', *(n for n in outputs if n != 'CIPartition')]
    (opt.out / 'order.txt').write_text(''.join(n+'\n' for n in order))
    print('Conditional join' if missing else 'All graph masks assigned, Lean proofs still required')


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--out', type=Path, required=True)
    parser.add_argument('--without-main', action='store_true')
    parser.add_argument('--signed', type=Path, action='append', default=[])
    parser.add_argument('--stars', type=Path, action='append', default=[])
    parser.add_argument('--require-complete', action='store_true')
    parser.add_argument('--block', type=int, default=96)
    opt = parser.parse_args()
    if not 1 <= opt.block <= 256:
        parser.error('--block must lie between 1 and 256')
    generate(opt)


if __name__ == '__main__':
    main()
