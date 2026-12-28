"""Check rank seven in disjoint stages, preserving the original 167-module checkpoint."""
from pathlib import Path
import os
import re
import signal
import subprocess
import sys
import time

import ci_piece as cp
from ci_foundation import HANDOFF
from ci_piece import b, monitor, need

GROUP = 'seven'
PLAN = 'ci_parts_sevenfix.tsv'
ORIGINAL = '74ecf4fe2745443bb558847d474906894e393f1ac47eeee535acc902a7be5589'
SPECIAL = 'Levine.RankSevenSixteen.FullFirst'
BOUNDED = 'fab75bfa88d8c469d6304c082f3e1e00d5d27b24cfc81a2791e3595432d738fa'
INPUTS = ('ci_parts_seven.tsv', 'ci_seven.py', 'ci_seven.lean')
AUDIT = """import Levine.RankSevenSixteen.Checked
open Levine
example : RankSeven.LiftBatch.slice (RankSeven.Sixteen.prices true) 66 0 = true := RankSeven.Sixteen.first
example : PhysicalChartRanks.Checked (SpaceCensus.Archive.basis 7 16) := RankSeven.Sixteen.checked
#print axioms Levine.RankSeven.Sixteen.first
#print axioms Levine.RankSeven.Sixteen.full
#print axioms Levine.RankSeven.Sixteen.checked
"""


def partition(prior):
    prefix, rest = prior
    need(len(prefix) == len(rest) == 167 and rest[137] == SPECIAL and
         rest[142] == 'Levine.RankSevenSixteen.Full' and
         rest[-1] == 'Levine.RankSevenSixteen.Checked', 'Unexpected seven-module boundary')
    return [prefix, rest[:137], rest[137:143], rest[143:]]


def serialize(blocks, directory):
    rows = [f'input\t{name}\t{b.digest(directory / name)}\n' for name in INPUTS]
    rows += [f'seven\t{i}\t{m}\n' for i, block in enumerate(blocks) for m in block]
    return ''.join(rows).encode()


def read_plan():
    need(b.digest(cp.plan_file(GROUP)) == ORIGINAL, 'Changed successful checkpoint assignment')
    need(b.digest(cp.HERE / 'ci_seven.lean') == BOUNDED, 'Changed bounded proof')
    prior, hashes, data = cp.validated(GROUP)
    need(data is None, 'Unexpected rank-seven input format')
    blocks = partition(prior)
    need((cp.HERE / PLAN).read_bytes() == serialize(blocks, cp.HERE), 'Changed recovery plan or inputs')
    # Retain the original manifest and source checks, and also commit to the
    # recovery worker, partition and actual bounded Lean proof in every new receipt.
    expanded = dict(hashes)
    for name in (*INPUTS, PLAN):
        p = HANDOFF / name
        expanded[p] = b.digest(p)
    return blocks, hashes, expanded


def restore_seven(stop=4):
    need(1 <= stop <= 4, 'Incorrect number of seven checkpoints')
    blocks, original, expanded = read_plan()
    for i in range(stop):
        cp.restore(GROUP, i, blocks, original if i == 0 else expanded, None)
    need(cp.consumed(GROUP, stop) <= cp.LIMITS[GROUP]*10**6, 'Oversized seven branch')


def prepare(index):
    cp.WORK.mkdir(exist_ok=True, parents=True)
    base, _, hashes = b.read_group('base')
    b.restore('base', base, hashes)
    restore_seven(index)
    _, _, roots, _ = b.inventory(GROUP)
    subprocess.run(['lake', 'exe', 'cache', 'get', *roots], check=True)


def bounded_source(module):
    if module != SPECIAL:
        return Path('.')
    source = cp.HERE / 'ci_seven.lean'
    text = source.read_text()
    original = b.source(module).read_text()
    target = 'theorem first : LiftBatch.slice (prices true) 66 0 = true := by'
    need(b.digest(source) == BOUNDED and target in original and text.count(target) == 1 and
         text.count('private theorem part0_') == 16 and
         cp.old.IMPORTS.findall(original) == cp.old.IMPORTS.findall(text),
         'Changed target, dependencies or partition of the bounded proof')
    root = cp.WORK / 'bounded'
    output = root / b.source(module)
    output.parent.mkdir(exist_ok=True, parents=True)
    with output.open('xb') as out:
        out.write(source.read_bytes())
    need(b.digest(output) == BOUNDED, 'Bounded proof copy changed')
    return root


def audit(text, report):
    cp.old.audit(text, report)
    need("'Levine.RankSeven.Sixteen.first' depends on axioms: [propext]" in ' '.join(report.split()),
         'Missing or unexpected axiom report for first')
    for line in report.splitlines():
        if line.startswith("'Levine."):
            print('::notice::' + cp.escape(line), flush=True)


def verify(index):
    blocks, _, hashes = read_plan()
    modules = blocks[index]
    progress = monitor.Progress(f'seven checkpoint {index}', len(modules))
    signal.signal(signal.SIGTERM, progress.stop)
    signal.signal(signal.SIGINT, progress.stop)
    log = cp.WORK / 'current.log'
    os.environ['LEAN_PATH'] = str(b.LIB.resolve()) + os.pathsep + os.environ['LEAN_PATH']
    lean = ['lean', '-j1', '-s131072', f'-M{monitor.lean_budget()}']
    try:
        for module in modules:
            progress.active, progress.started = module, time.monotonic()
            root = bounded_source(module)
            source = root / b.source(module)
            target = b.obj(module)
            need(not target.exists() and not target.is_symlink(), 'Existing output ' + module)
            target.parent.mkdir(exist_ok=True, parents=True)
            text = source.read_text()
            for dep in cp.old.IMPORTS.findall(text):
                if dep.startswith('Levine.'):
                    need(b.obj(dep).is_file(), f'Missing import {dep} for {module}')
            print('+', module, flush=True)
            monitor.execute(progress, [*lean, '-R', str(root), '-o', str(target), str(source)], log, 5400)
            need(target.is_file() and target.stat().st_size, 'Missing output ' + module)
            if module == SPECIAL:
                need(b.digest(source) == BOUNDED, 'Proof changed during compilation')
                audit(text, log.read_text())
            progress.done += 1
            progress.last = module
            print(f'[{progress.done}/{len(modules)}] {module} {time.monotonic()-progress.started:.1f}s',
                  flush=True)
        if index == len(blocks) - 1:
            progress.active, progress.started = 'checking rank-seven statements and axioms', time.monotonic()
            query = cp.WORK / 'SevenAudit.lean'
            query.write_text(AUDIT)
            monitor.execute(progress, [*lean, str(query)], log, 1200)
            audit(AUDIT, log.read_text())
        progress.active, progress.started = 'validating inputs and compressing', time.monotonic()
        progress.report(True)
        need(read_plan()[2] == hashes, 'Changed inputs during verification')
        cp.pack(GROUP, index, blocks, hashes, None)
    except Exception:
        progress.report(True, 'error')
        if log.exists():
            print('::error::Lean output ' + cp.escape(log.read_text(errors='replace')[-1800:]), flush=True)
        raise


if __name__ == '__main__':
    try:
        index = int(os.environ['PIECE_INDEX'])
        need(os.environ['PIECE_GROUP'] == GROUP and index in (1, 2, 3) and
             re.fullmatch(r'seven\t[1-9][0-9]*\n', (cp.HERE / 'ci_piece.tsv').read_text()),
             'Wrong rank-seven recovery request')
        if sys.argv[1:] == ['prepare']:
            prepare(index)
        elif sys.argv[1:] == ['verify']:
            verify(index)
        else:
            raise ValueError('Unknown seven action')
    except Exception as exc:
        print('::error::' + cp.escape(f'{type(exc).__name__}: {exc}')[:1800], flush=True)
        raise
