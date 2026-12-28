"""Recover an exact branch of the book proof DAG, with disjoint Lean checkpoints."""
from pathlib import Path
import os
import re
import signal
import subprocess
import sys
import time

import ci_piece as cp
from ci_piece import b, monitor, need

GROUP = 'book'
INPUTS = ('ci_base.tsv', 'ci_foundation.py', 'ci_branches.tsv', 'ci_branches.py',
          'ci_piece.py', 'ci_recover.py', 'ci_book.py', 'ci_book_limits.tsv')


def read_plan():
    modules, deps, hashes = b.read_group(GROUP)
    plan = cp.plan_file(GROUP)
    lines = plan.read_text().splitlines()
    for filename in INPUTS:
        need(lines.pop(0) == f'input\t{filename}\t{b.digest(cp.HERE / filename)}',
             f'Changed book dependency {filename}')
    blocks = {}
    for line in lines:
        group, key, module = line.split('\t')
        need(group == GROUP and key.isdigit(), 'Bad book plan row')
        blocks.setdefault(int(key), []).append(module)
    need(list(blocks) == list(range(len(blocks))) and len(blocks) >= 4 and
         sorted(sum(blocks.values(), [])) == sorted(modules), 'Incorrect book coverage')
    table = (cp.HERE / 'ci_book_limits.tsv').read_text().splitlines()
    labels, caps = [], []
    for i, row in enumerate(table):
        k, label, cap = row.split('\t')
        need(int(k) == i and int(cap) > 0, 'Bad book cap')
        labels.append(label)
        caps.append(int(cap))
    need(len(caps) == len(blocks) and sum(caps) <= b.LIMITS[GROUP] * 10**6,
         'Book plan exceeds aggregate budget')
    own = set(modules)
    for i, part in blocks.items():
        available = {m for j in imports(i, len(blocks)) for m in blocks[j]}
        for m in part:
            need(set(deps[m]) & own <= available, f'Unresolved import in book piece {i} at {m}')
            available.add(m)
    return blocks, labels, caps, deps, hashes


def imports(index, count):
    return range(index if index == count - 1 else min(index, 2))


def restore_book(index=None):
    parts, _, caps, _, hashes = read_plan()
    for i in (range(len(parts)) if index is None else imports(index, len(parts))):
        need(cp.checkpoint(GROUP, i).stat().st_size <= caps[i], f'Oversized book checkpoint {i}')
        cp.restore(GROUP, i, parts, hashes, None)


def prepare(index):
    cp.WORK.mkdir(exist_ok=True, parents=True)
    base, _, hashes = b.read_group('base')
    b.restore('base', base, hashes)
    restore_book(index)
    _, _, roots, _ = b.inventory(GROUP)
    subprocess.run(['lake', 'exe', 'cache', 'get', *roots], check=True)


def pack(index, modules, hashes, cap):
    files, receipts = cp.paths(GROUP, modules, hashes, None)
    receipts[cp.body(GROUP) / 'objects.sha256'] = {str(p): b.digest(p) for p in files}
    for file, digests in receipts.items():
        file.parent.mkdir(parents=True, exist_ok=True)
        file.write_text(''.join(f'{h}  {p}\n' for p, h in sorted(digests.items())))
    listing = cp.WORK / 'members'
    listing.write_text(''.join(f'{p}\n' for p in sorted(files | receipts.keys())))
    archive = cp.checkpoint(GROUP, index)
    for level in (12, 17, 19):
        with subprocess.Popen(['tar', '--no-recursion', '-cf', '-', '-T', str(listing)],
                              stdout=subprocess.PIPE) as tar:
            code = subprocess.run(['zstd', '-q', '-f', '-T1', f'-{level}', '-o', str(archive)],
                                  stdin=tar.stdout).returncode
            tar.stdout.close()
            need(tar.wait() == code == 0, 'Cannot compress book checkpoint')
        size = archive.stat().st_size
        if 0 < size <= cap:
            print(f'::notice::Book piece {index} checked {len(modules)} modules, '
                  f'{size}/{cap} bytes. SHA256 {b.digest(archive)}.', flush=True)
            return
    raise RuntimeError(f'Book piece {index} requires {size} bytes, above {cap} bytes')


def verify(index):
    blocks, labels, caps, deps, hashes = read_plan()
    modules = blocks[index]
    label = labels[index]
    budget = monitor.lean_budget()
    progress = monitor.Progress(f'book {index} {label}', len(modules))
    signal.signal(signal.SIGTERM, progress.stop)
    signal.signal(signal.SIGINT, progress.stop)
    log = cp.WORK / 'current.log'
    os.environ['LEAN_PATH'] = str(b.LIB.resolve()) + os.pathsep + os.environ['LEAN_PATH']
    print(f'::notice::Book {index} {label}. One Lean worker, {budget} MiB, {len(modules)} modules.', flush=True)
    try:
        for module in modules:
            progress.active, progress.started = module, time.monotonic()
            root = Path('.')
            if label in ('integer', 'pilot', 'residual'):
                from ci_book_windows import render
                root = render(module, b.source(module), cp.WORK)
            target = b.obj(module)
            need(not target.exists() and not target.is_symlink(), 'Unexpected object ' + module)
            target.parent.mkdir(parents=True, exist_ok=True)
            src = root / b.source(module)
            needed = {m for m in cp.old.IMPORTS.findall(src.read_text()) if m.startswith('Levine.')}
            need(set(deps[module]) <= needed, 'Lost Lean import in ' + module)
            for dep in needed:
                need(b.obj(dep).is_file(), f'Missing {dep} for {module}')
            args = ['lean', '-j1', '-DElab.async=false', '-s131072', f'-M{budget}',
                    '-R', str(root), '-o', str(target), str(src)]
            print('+', module, flush=True)
            monitor.execute(progress, args, log, 7200)
            need(target.is_file() and target.stat().st_size, 'Missing output ' + module)
            progress.done += 1
            progress.last = module
            print(f'[{progress.done}/{len(modules)}] {module} {time.monotonic()-progress.started:.1f}s', flush=True)
        progress.active, progress.started = 'checking inputs and compressing', time.monotonic()
        progress.report(True)
        need(read_plan()[-1] == hashes, 'Book sources changed during proof')
        pack(index, modules, hashes, caps[index])
    except Exception:
        progress.report(True, 'error')
        if log.exists():
            print('::error::Lean output ' + cp.escape(log.read_text(errors='replace')[-1800:]), flush=True)
        raise


def main():
    index = int(os.environ['PIECE_INDEX'])
    marker = (cp.HERE / 'ci_piece.tsv').read_text()
    need(os.environ['PIECE_GROUP'] == GROUP and re.fullmatch(r'book\t[1-9][0-9]*\n', marker),
         'Wrong book target')
    if sys.argv[1:] == ['prepare']:
        prepare(index)
    elif sys.argv[1:] == ['verify']:
        verify(index)
    else:
        raise ValueError('Unrecognized book step')


if __name__ == '__main__':
    try:
        main()
    except Exception as exc:
        print('::error::' + cp.escape(f'{type(exc).__name__}: {exc}')[:1800], flush=True)
        raise
