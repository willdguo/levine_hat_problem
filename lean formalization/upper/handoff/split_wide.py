"""Split a rank-five graph search at complete theorem boundaries.

Run from the upper Lean project, for example

    python3 -B handoff/split_wide.py 2 --tables-only --out .lake/try --write

Omit --tables-only to include signed checks, validity, routes and the final
relabeling proof. Omit --write to compare generated modules with saved files.
The default output is Levine/FixedSpaces. No Lean process is started here.
"""
from argparse import ArgumentParser
from ast import literal_eval
from pathlib import Path
import re

import fixed_space as fixed
import fixed_step


def cost(statement, roots):
    """Estimate a segment by its subtree sizes. The proof does not use this estimate."""
    check = re.search(r'@segment _ (\d+) (\d+) ', statement)
    if not check:
        if not ('table.stage_of_children ' in statement or 'table.wideSimple_of_stage ' in statement):
            raise ValueError('Unexpected step theorem')
        return 0
    start, width = map(int, check.groups())
    prefix = re.search(r'allowed target leaf (\d+) (\[.*?\])\)', statement)
    if prefix:
        entries = [roots[int(prefix[1])]]
        for i in reversed(literal_eval(prefix[2])):
            entries = entries[i][1]
    elif 'table.wideSimpleSlot' in statement:
        entries = roots
    else:
        raise ValueError('Unknown segment')
    if start + width > len(entries):
        raise ValueError('Segment leaves its prefix')
    return sum(n for n, _ in entries[start:start+width])


def blocks(proofs, roots, target):
    """Keep every proof and its original order, including all split and merge steps."""
    work, count, block = 0, 0, []
    for statement in proofs.strip().split('\n\n'):
        if not statement.startswith('private theorem '):
            raise ValueError('Missing segment theorem')
        size = cost(statement, roots)
        if work and work + size > target:
            yield '\n\n'.join(block)
            work, block = 0, []
        block.append(statement.removeprefix('private '))
        work += size
        count += size
    if block:
        yield '\n\n'.join(block)
    if count + proofs.count('table.stage_of_children ') != sum(n for n, _ in roots):
        raise ValueError('The proposed partition omits a search node')


def table_parts(key, dual, source, target):
    """Only the table data, allowed mask and segment lemmas need new public names."""
    name = fixed.module(5, key, dual)
    prefix = f'namespace Levine.FixedSpaces.{name}\n'
    head, tail = source.split('private theorem part0 ', 1)
    declarations, finish = ('private theorem part0 ' + tail).split('theorem run :', 1)
    if head.count('private def allowed ') != 1 or head.count('private theorem possible ') != 1:
        raise ValueError('Unexpected table definitions')
    header = prefix + head.split(prefix, 1)[1].split('def target : Nat', 1)[0]
    end = f'end Levine.FixedSpaces.{name}\n'
    data = head.replace('private def allowed ', 'def allowed ').replace(
        'private theorem possible ', 'theorem possible ')
    previous = name + 'Data'
    yield previous, data + end
    roots = fixed_step.search(fixed.space(5, key, dual), fixed.REPLAY)[-1]
    for i, body in enumerate(blocks(declarations, roots, target)):
        part = name + f'Block{i:03}'
        yield part, f'import Levine.FixedSpaces.{previous}\n\n' + header + body + '\n\n' + end
        previous = part
    yield name, f'import Levine.FixedSpaces.{previous}\n\n' + header + 'theorem run :' + finish


def modules(key, tables_only=False, target=900):
    if (5, key) not in fixed.WIDE_STEPS or target <= 0:
        raise ValueError('Expected a stepped chart and positive module size')
    duals = fixed.FIXED[5, key]
    if tables_only:
        inputs = {fixed.module(5, key, dual): fixed.generate(5, key, dual)[1] for dual in duals}
    else:
        import fixed_signed
        inputs = fixed_signed.all_sources(5, key, duals)
    for dual in duals:
        name = fixed.module(5, key, dual)
        if name in inputs:
            yield from table_parts(key, dual, inputs.pop(name), target)
    yield from inputs.items()


def main():
    p = ArgumentParser(description=__doc__)
    p.add_argument('key', type=int)
    p.add_argument('--out', type=Path, default=fixed.OUT)
    p.add_argument('--tables-only', action='store_true')
    p.add_argument('--target', type=int, default=900)
    p.add_argument('--write', action='store_true')
    args = p.parse_args()
    if args.write:
        args.out.mkdir(exist_ok=True, parents=True)
    seen = set()
    for name, text in modules(args.key, args.tables_only, args.target):
        if name in seen:
            raise ValueError('Duplicate module ' + name)
        seen.add(name)
        path = args.out / (name + '.lean')
        if args.write and not path.exists():
            path.write_text(text)
        elif path.read_text() != text:
            raise ValueError('Different source in ' + str(path))
        print(name)


if __name__ == '__main__':
    main()
