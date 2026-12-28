"""Pack full-image lookups and split the final rank-five chart into smaller Lean files."""
import re

from full_image import split
from page_guide import dense_guide


def pack_address(text):
    """Decode the original match and check all 16 by 65,536 positions."""
    a = text.index('private noncomputable def address : ℕ → ℕ → ℕ\n')
    b = text.index('private noncomputable def lastPlan', a)
    clauses = text[a:b].strip().splitlines()[1:]
    if clauses.pop() != '  | _, _ => 0':
        raise ValueError('Expected a zero default')
    pointers = {}
    for row in clauses:
        m = re.fullmatch(r'  \| (\d+), (\d+) => (\d+)', row)
        if not m:
            raise ValueError('Unexpected page address')
        y,x,v = map(int,m.groups())
        if y >= 16 or x in pointers.setdefault(y,{}):
            raise ValueError('Duplicate or invalid page entry')
        pointers[y][x] = v
    print('Packing', len(clauses), 'nonzero pointers', flush=True)
    return text[:a] + dense_guide(pointers, page_count=16) + text[b:]


def modules(key, source, kib=512):
    root = f'Levine.ChartWalshData.StarBatch5_{key}'
    mark = f'namespace Levine.ChartWalshPrice.StarBatch5_{key}'
    body, index = source.split(mark)
    chunks = split(pack_address(body), kib*1024, 1)
    head = ''
    for i, chunk in enumerate(chunks):
        if i == len(chunks)-1:
            yield root, head + chunk + '\n' + mark + index
        else:
            name = root + f'Parts.Part{i:03}'
            yield name, head + chunk
            head = f'import {name}\n'


def page_blocks(source):
    """Select an exact mask for each page. Lean compares it to stackedRemaining."""
    rows = [[] for _ in range(16)]
    a = source.index('private noncomputable def address : ℕ → ℕ → ℕ\n')
    b = source.index('private noncomputable def lastPlan', a)
    for (y, x) in re.findall(r'^  \| (\d+), (\d+) => \d+$',source[a:b],re.M):
        rows[int(y)].append(int(x))
    return list(map(sorted,rows))


def paired(key, source, width=192, group=2):
    """Emit small scan proofs for full pages with a nonempty pointer table.

    A missing address would make the final mask equality fail in Lean.
    """
    if width < 1 or group < 1:
        raise ValueError('Expected a positive block size')
    rows = page_blocks(source)
    common = f"""namespace Levine.ChartWalshPrice.SignedPivot5_{key}
open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
open GraphCutSpan.Fixed
open LocalDoubleCut.Five.Page
"""
    end = f'end Levine.ChartWalshPrice.SignedPivot5_{key}\n'
    root = f'Levine.ChartWalshData.StarBatch5_{key}Parts.'
    for name, text in modules(key, source):
        match = re.search(r'(?m)^theorem page(\d+) : Segment checkPage ', text)
        if not match:
            yield name,text
            continue
        y = int(match[1])
        if y == 0:
            prev = root + 'Pages'
            head = text[:match.start()].replace('namespace Levine.ChartWalshPrice.',
                         'import Levine.ChartWalshFivePageScan\nnamespace Levine.ChartWalshPrice.',1)
            yield prev,head+end
        else:
            prev = text.splitlines()[0][len('import '):]
        remaining = text[text.index('\n',text.index('\n',match.start())+1)+1:]
        if not rows[y]:
            raise ValueError(f'No proposed witnesses on page {y}')
        masks = [sum(1 << a for a in rows[y][j:j+width]) for j in range(0,len(rows[y]),width)]
        chunks = []
        proofs = []
        for i,mask in enumerate(masks):
            label = f'live{y}_{i}'
            chunks.append(f"""noncomputable def {label} : ℕ := {mask:#x}
theorem {label}_ok : Parts.block (Parts.visit layout scheme guard address {y}) 16 0 {label} = true :=
  by kernel_check_true
""")
            proofs.append((label,label+'_ok'))
        for j in range(0,len(chunks),group):
            part = root + f'Page{y:02}Block{j//group:03}'
            yield part,f'import {prev}\n'+common+''.join(chunks[j:j+group])+end
            prev = part
        while len(proofs)>1:
            pairs=[]
            for i in range(1,len(proofs),2):
                a,ha = proofs[i-1]
                b,hb = proofs[i]
                pairs.append((f'({a} ||| {b})',f'(Parts.merge {ha} {hb})'))
            if len(proofs)%2:
                pairs.append(proofs[-1])
            proofs=pairs
        bits, proof = proofs[0]
        final = f"""theorem page{y} : Segment checkPage {y} {y+1} :=
  Parts.checked patterns5 grid4.rotate columns layout scheme lastPlan pagePrices pivots
    guard address {y} {bits} (by kernel_check_true)
    {proof}
"""
        yield name,f'import {prev}\n'+common+final+remaining


def selected(key, source):
    """Use the original guard on pages with few witnesses, including empty pages."""
    if key in {2, 62}:
        yield from paired(key, source)
    else:
        yield from modules(key, source)


def replay(out, key, original):
    """Check every saved module before returning the last file for comparison."""
    root = f"StarBatch5_{key}"
    directory = out / (root + "Parts")
    previous = None
    parts = set()
    last = None
    for name, text in selected(key, original):
        if last is not None or previous and not text.startswith(f"import {previous}\n"):
            raise ValueError(f"Unexpected import chain at {name}")
        previous = name
        if name == "Levine.ChartWalshData." + root:
            last = text
            continue
        path = directory / (name.split(".")[-1] + ".lean")
        if path in parts or path.read_bytes() != text.encode():
            raise ValueError(f"Repeated or changed part {path}")
        parts.add(path)
    if not parts or last is None or parts != set(directory.glob("*.lean")):
        raise ValueError(f"Incomplete split proof for {root}")
    return last


def main():
    from argparse import ArgumentParser
    from pathlib import Path
    parser = ArgumentParser(description=__doc__)
    parser.add_argument('key', type=int)
    parser.add_argument('--source', type=Path, required=True,
                        help='the compact importing StarBatch5 source with the original address match')
    parser.add_argument('--output', type=Path, required=True, help='directory containing src/ and plan')
    parser.add_argument('--write', action='store_true', help='write missing files before comparing them')
    args = parser.parse_args()
    source = args.source.read_text()
    if f'theorem checked : PhysicalChartRanks.Checked (Archive.basis 5 {args.key})' not in source:
        parser.error('The source has a different archive ID')

    def compare(path, text):
        if args.write and not path.exists():
            path.parent.mkdir(exist_ok=True, parents=True)
            with path.open('x') as out:
                out.write(text)
        if path.read_bytes() != text.encode():
            raise ValueError(f'Unexpected source at {path}')

    plan = []
    for name, body in selected(args.key, source):
        compare(args.output / 'src' / (name.replace('.', '/') + '.lean'), body)
        plan.append(name)
    compare(args.output / 'plan', '\n'.join(plan) + '\n')
    print(f'{len(plan)} source modules')


if __name__ == '__main__':
    main()
