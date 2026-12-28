"""Link the full census proofs to the predicates used by the archived chart proofs."""
from pathlib import Path
import os
import re
import signal
import sys
import time

import ci_book_join as previous
from ci_foundation import HANDOFF, IMPORTS
from ci_piece import b, monitor, need
import ci_piece as cp

# Retain a single existing definition for each public constant. In particular,
# the normal lookup's private implementation lives with its public interface.
OWNERS = {
    'RankSixMass': ('RankSixMassSelect', 'heavy'),
    'PhysicalPlaneRows': ('PhysicalPlaneNormalType', 'Normal'),
    'PhysicalPlaneArchive': ('PhysicalPlaneArchiveLookup', 'normal2 normal3 normal4 normal5 normal6 normal7 normal'),
    'UpperScreened': ('ScreenedChartsPredicate', 'remaining Required'),
    'RankSevenRowFilters': ('RankSevenRowIndices', 'verified'),
    'RankSevenVerified': ('RankSevenRowIndices', 'rows'),
    'UpperPhysicalCuts': ('PhysicalCutsPredicate', 'seven remaining Required'),
    'UpperIncidenceCensus': ('IncidenceCensusPredicate', 'shortCut weightedStar remaining Required'),
    'RankSevenTetrahedralVerified': ('RankSevenRowIndices', 'tetrahedral rows'),
    'RankSevenPhysicalRows': ('RankSevenRowIndices', 'additional rows'),
    'CertifiedCensusFilters': ('CertifiedCensusPredicate', 'seven beforeIncidence unresolvedSevenCount remaining Required'),
    'UpperMarkedCensus': ('MarkedCensusPredicate', 'choice marked remaining Required'),
}
INPUTS = ('ci_joinfix.py', 'ci_book_join.py', 'ci_piece.py', 'ci_recover.py',
          'ci_parts_book.tsv', 'ci_book.py', 'ci_book_limits.tsv', 'ci_book_windows.py',
          'ci_book_windows.tsv', 'ci_parts_countsfix.tsv', 'ci_parts_sevenfix.tsv',
          'ci_counts.py', 'ci_seven.py', 'ci_counts.lean', 'ci_seven.lean')
PLAN = 'ci_joinfix.tsv'
EDITED = {'Levine.' + name for name in OWNERS}


def revised(module):
    stem = module.removeprefix('Levine.')
    owner, names = OWNERS[stem]
    text = b.source(module).read_text()
    shared = b.source('Levine.' + owner).read_text()
    for name in names.split():
        pattern = re.compile(r'(?m)^(?:private )?(?:def|abbrev) ' + name + r'\b.*\n(?:[ \t]+.*\n)*')
        hits = list(pattern.finditer(text))
        need(len(hits) == 1, f'Expected one {module}.{name}')
        match = hits[0]
        namespace = text[:match.start()].rsplit('\nnamespace ', 1)[-1].splitlines()[0]
        common = [s for s in pattern.finditer(shared)
                  if ('\n' + shared[:s.start()]).rsplit('\nnamespace ', 1)[-1].splitlines()[0] == namespace]
        need(len(common) == 1 and match[0] == common[0][0],
             f'No verbatim declaration for {namespace}.{name} in {owner}')
        prefix = re.sub(r'(?m)^/-- [^\n]* -/\n\Z', '', text[:match.start()])
        text = prefix + text[match.end():].removeprefix('\n')
    return 'import Levine.' + owner + '\n' + text


def downstream(modules, deps):
    affected = set()
    for m in modules:
        if m in EDITED or affected.intersection(deps[m]):
            affected.add(m)
    return [m for m in modules if m in affected]


def manifest(counts, join):
    rows = [f'input\t{f}\t{b.digest(HANDOFF/f)}\n' for f in INPUTS]
    for m in counts + join:
        if m in EDITED:
            f = HANDOFF / ('ci_joinfix_' + m.split('.')[1] + '.lean')
            need(f.read_text() == revised(m), 'Unexpected change to proof ' + m)
            sha = b.digest(f)
        else:
            sha = b.digest(b.source(m))
        kind = 'counts' if m in counts else 'join'
        rows.append(f'{kind}\t{m}\t{sha}\n')
    return ''.join(rows)


def plan():
    join, join_deps, hashes = b.read_group('join')
    counts, deps, _ = b.read_group('counts')
    repeat = downstream(counts, deps)
    need(len(repeat) == 14 and len(join) == 108 and EDITED <= set(repeat + join),
         'Changed proof dependency closure')
    expected = manifest(repeat, join)
    need((HANDOFF/PLAN).read_text() == expected, 'Incorrect join plan')
    sources = {}
    for file in (*INPUTS, PLAN):
        hashes[HANDOFF/file] = b.digest(HANDOFF/file)
    for m in repeat + join:
        if m in EDITED:
            f = HANDOFF / ('ci_joinfix_' + m.split('.')[1] + '.lean')
            hashes[f] = b.digest(f)
            sources[m] = f
        else:
            sources[m] = b.source(m)
    available = {m for m in counts if m not in repeat}
    for m, f in sources.items():
        ds = [d for d in IMPORTS.findall(f.read_text()) if d.startswith('Levine.')]
        raw = deps[m] if m in deps else join_deps[m]
        new = ['Levine.' + OWNERS[m.split('.')[1]][0]] if m in EDITED else []
        need(ds == new + raw and set(ds).intersection(sources) <= available,
             'Unexpected or out-of-order imports for ' + m)
        available.add(m)
    return repeat, sources, hashes


def verify():
    repeat, sources, hashes = plan()
    progress = monitor.Progress('join with shared predicates', len(sources))
    signal.signal(signal.SIGTERM, progress.stop)
    signal.signal(signal.SIGINT, progress.stop)
    os.environ['LEAN_PATH'] = str(b.LIB.resolve()) + os.pathsep + os.environ['LEAN_PATH']
    lean = ['lean', '-j1', '-s131072', f'-M{monitor.lean_budget()}']
    log = cp.WORK / 'join.log'
    root = cp.WORK / 'join-sources'
    try:
        # prepare() already checked all 78 prerequisite archives. Keep the exact
        # originals out of LEAN_PATH before elaborating the reverse closure.
        for m in repeat:
            old = b.obj(m)
            dest = cp.WORK / 'prior' / old.relative_to(b.LIB)
            need(old.is_file() and not old.is_symlink() and not dest.exists(), 'Bad original ' + m)
            dest.parent.mkdir(parents=True, exist_ok=True)
            old.rename(dest)
        for m, f in sources.items():
            progress.active, progress.started = m, time.monotonic()
            src = root / b.source(m)
            src.parent.mkdir(parents=True, exist_ok=True)
            with src.open('xb') as out:
                out.write(f.read_bytes())
            need(b.digest(src) == hashes[f], 'Changed source ' + m)
            dest = b.obj(m)
            need(not dest.exists() and not dest.is_symlink(), 'Existing output ' + m)
            dest.parent.mkdir(parents=True, exist_ok=True)
            for d in IMPORTS.findall(src.read_text()):
                if d.startswith('Levine.'):
                    need(b.obj(d).is_file(), f'Missing import {d} for {m}')
            print('+', m, flush=True)
            monitor.execute(progress, [*lean, '-R', str(root), '-o', str(dest), str(src)], log, 5400)
            need(dest.is_file() and dest.stat().st_size > 0 and b.digest(src) == hashes[f], 'Bad result ' + m)
            progress.done += 1
            progress.last = m
            print(f'[{progress.done}/{len(sources)}] {m} {time.monotonic()-progress.started:.1f}s', flush=True)
        progress.active, progress.started = 'foundational axiom reports', time.monotonic()
        progress.report(True)
        b.audit_join()
        progress.active, progress.started = 'validating sources and compressing', time.monotonic()
        progress.report(True)
        need(plan()[2] == hashes, 'Changed join inputs')
        b.pack('join', list(sources), hashes)
        print('::notice::Verified 14 dependent counts modules and all 108 join modules. SHA256 ' +
              b.digest(Path('.lake/foundation-join.tar.zst')), flush=True)
    except Exception:
        progress.report(True, 'error')
        if log.exists():
            print('::error::Lean output ' + cp.escape(log.read_text(errors='replace')[-1800:]), flush=True)
        raise


if __name__ == '__main__':
    try:
        need(os.environ['PIECE_GROUP'] == 'join' and os.environ['PIECE_INDEX'] == '0' and
             os.environ['SEVEN_FIX'] == os.environ['COUNTS_FIX'] == '1' and
             set(os.environ['SPLIT_GROUPS'].split()) == {'book', 'counts', 'seven'} and
             re.fullmatch(r'join\t[2-9][0-9]*\n', (HANDOFF/'ci_piece.tsv').read_text()), 'Wrong join target')
        if sys.argv[1:] == ['prepare']:
            plan()
            previous.prepare()
        elif sys.argv[1:] == ['verify']:
            verify()
        else:
            raise ValueError('Expected prepare or verify')
    except Exception as exc:
        print('::error::' + cp.escape(f'{type(exc).__name__}: {exc}')[:1800], flush=True)
        raise
