"""Recover counts in disjoint stages with the original first two checkpoints."""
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

GROUP = 'counts'
PLAN = 'ci_parts_countsfix.tsv'
ORIGINAL = '2329db5ccaae3f84f9ca5ccd97e6dd431fec296778655a1edd024a02a99bbb24'
SPECIAL = 'Levine.RankSevenGenuineSpectrum'
CORRECTED = 'b0dcec65c868533f47a71a74df37f996c42efac640061c609f2ff2beaec9dc94'
INPUTS = ('ci_parts_counts.tsv', 'ci_counts.py', 'ci_counts.lean')
STOPS = (0, 251, 503, 559, 600, 679, 709, 767, 813, 863, 928, 1006)
AUDIT = """import Levine.RankSevenGenuineMean
#print axioms Levine.RankSeven.GenuineSpectrum.columns_correct
#print axioms Levine.RankSeven.GenuineSpectrum.primal_correct
#print axioms Levine.RankSeven.GenuineSpectrum.spectrum
"""


def partition(prior):
    need(list(map(len, prior)) == [251, 252, 251, 252], 'Unexpected counts assignment')
    modules = sum(prior, [])
    need(modules[559] == SPECIAL and modules[560] == 'Levine.RankSevenGenuineMean' and
         modules[-1] == 'Levine.RankFiveDoubleMarkedData.Complete', 'Unexpected counts boundary')
    blocks = [modules[a:b] for a, b in zip(STOPS, STOPS[1:])]
    need(blocks[:2] == prior[:2] and sum(blocks, []) == modules, 'Changed or dropped counts modules')
    return blocks


def serialize(blocks, directory):
    rows = [f'input\t{name}\t{b.digest(directory / name)}\n' for name in INPUTS]
    rows += [f'counts\t{i}\t{m}\n' for i, block in enumerate(blocks) for m in block]
    return ''.join(rows).encode()


def read_plan():
    need(b.digest(cp.plan_file(GROUP)) == ORIGINAL, 'Changed successful checkpoint assignment')
    need(b.digest(cp.HERE / 'ci_counts.lean') == CORRECTED, 'Changed corrected proof')
    prior, hashes, data = cp.validated(GROUP)
    need(data is None, 'Unexpected counts input format')
    blocks = partition(prior)
    need((cp.HERE / PLAN).read_bytes() == serialize(blocks, cp.HERE), 'Changed recovery plan or inputs')
    # Retain the original manifest and source checks, and also commit to the
    # recovery worker, partition and actual corrected Lean proof in every new receipt.
    expanded = dict(hashes)
    for name in (*INPUTS, PLAN):
        p = HANDOFF / name
        expanded[p] = b.digest(p)
    return blocks, hashes, expanded


def restore_counts(stop=len(STOPS)-1):
    need(2 <= stop < len(STOPS), 'Incorrect number of counts checkpoints')
    blocks, original, expanded = read_plan()
    for i in range(stop):
        cp.restore(GROUP, i, blocks, original if i < 2 else expanded, None)
    need(cp.consumed(GROUP, stop) <= cp.LIMITS[GROUP]*10**6, 'Oversized counts branch')


def prepare(index):
    cp.WORK.mkdir(exist_ok=True, parents=True)
    base, _, hashes = b.read_group('base')
    b.restore('base', base, hashes)
    restore_counts(index)
    _, _, roots, _ = b.inventory(GROUP)
    subprocess.run(['lake', 'exe', 'cache', 'get', *roots], check=True)


def corrected_source(module):
    if module != SPECIAL:
        return Path('.')
    source = cp.HERE / 'ci_counts.lean'
    text = source.read_text()
    original = b.source(module).read_text()
    previous = 'open private sum_coordinates from Levine.RankEightFourier'
    current = 'open private sum_coordinates from Levine.CubeFourier'
    need(b.digest(source) == CORRECTED and original.count(previous) == 1 and
         text == original.replace(previous, current),
         'Expected just the corrected private declaration origin')
    root = cp.WORK / 'corrected'
    output = root / b.source(module)
    output.parent.mkdir(exist_ok=True, parents=True)
    with output.open('xb') as out:
        out.write(source.read_bytes())
    need(b.digest(output) == CORRECTED, 'Corrected proof copy changed')
    return root


def audit(text, report):
    cp.old.audit(text, report)
    need(len(re.findall(r"(?m)^'Levine\.RankSeven\.GenuineSpectrum\.", report)) == 3,
         'Expected three axiom reports for the corrected module')
    for line in report.splitlines():
        if line.startswith("'Levine."):
            print('::notice::' + cp.escape(line), flush=True)


def verify(index):
    blocks, _, hashes = read_plan()
    modules = blocks[index]
    progress = monitor.Progress(f'counts checkpoint {index}', len(modules))
    signal.signal(signal.SIGTERM, progress.stop)
    signal.signal(signal.SIGINT, progress.stop)
    log = cp.WORK / 'current.log'
    os.environ['LEAN_PATH'] = str(b.LIB.resolve()) + os.pathsep + os.environ['LEAN_PATH']
    lean = ['lean', '-j1', '-s131072', f'-M{monitor.lean_budget()}']
    try:
        for module in modules:
            progress.active, progress.started = module, time.monotonic()
            root = corrected_source(module)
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
                need(b.digest(source) == CORRECTED, 'Proof changed during compilation')
            progress.done += 1
            progress.last = module
            print(f'[{progress.done}/{len(modules)}] {module} {time.monotonic()-progress.started:.1f}s',
                  flush=True)
        if SPECIAL in modules:
            progress.active, progress.started = 'checking the corrected spectrum axioms', time.monotonic()
            query = cp.WORK / 'CountsAudit.lean'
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
        need(os.environ['PIECE_GROUP'] == GROUP and 2 <= index < len(STOPS)-1 and
             re.fullmatch(r'counts\t[1-9][0-9]*\n', (cp.HERE / 'ci_piece.tsv').read_text()),
             'Wrong counts recovery request')
        if sys.argv[1:] == ['prepare']:
            prepare(index)
        elif sys.argv[1:] == ['verify']:
            verify(index)
        else:
            raise ValueError('Unknown counts action')
    except Exception as exc:
        print('::error::' + cp.escape(f'{type(exc).__name__}: {exc}')[:1800], flush=True)
        raise
