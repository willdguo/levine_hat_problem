"""Run one independent rank-five chart from the recovery inventory."""
import json
import os
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
TOOLS = HERE / 'r5retry'
SERIES = os.environ['CASE_SERIES']
if SERIES not in ('rest', 'fixed', 'five'):
    raise ValueError('Unknown rank-five retry series')
MANIFEST = HERE / ('ci_retry.json' if SERIES == 'five' else f'ci_retry_{SERIES}.json')
sys.path.insert(0, str(TOOLS))
import ci_single_five as ordinary
from cache_identity import identifier


def main():
    if len(sys.argv) != 2 or sys.argv[1] not in (
            'prepare', 'dependencies', 'common', 'verify', 'join', 'quota', 'cache'):
        raise ValueError('Expected one rank-five workflow action')
    if Path(ordinary.split.__file__).resolve() != TOOLS / 'rank5_parallel.py':
        raise ValueError('The selected rank-five generator was not loaded')
    mode = sys.argv[1]
    key = int(os.environ['CASE_KEY'])
    groups = json.loads(MANIFEST.read_text())
    if not groups or not all(len(group) == 1 for group in groups):
        raise ValueError('Expected one record per retry job')
    os.environ['CASE_SHARDS'] = str(len(groups))
    position = [g[0]['key'] for g in groups].index(key)
    record, = ordinary.load_manifest(MANIFEST, position)
    if record['family'] != SERIES:
        raise ValueError('Selected case from the wrong family')
    identity = identifier(record, TOOLS, HERE.parent / 'Levine', HERE / 'page_guide.py')
    if record['cache'] != identity:
        raise ValueError('Source, generator or helper changed since the inventory was made')
    if mode == 'cache':
        print(identity)
        return
    if mode == 'quota':
        amount = record['budget']
        if not 0 < amount <= 60_000_000:
            raise ValueError('Invalid archive size cap')
        print(amount)
        return
    family = record['family']
    if family not in ('five', 'fixed', 'rest'):
        raise ValueError('Unknown rank-five input family')
    inputs = (TOOLS if key == 62 else HERE) / ('ci_' + family)
    sys.argv = [sys.argv[0], mode, '--manifest', str(MANIFEST), '--shard', str(position),
                '--inputs', str(inputs), '--workers', '1']
    if 'fixed' in record:
        import ci_fixed
        ci_fixed.main()
    else:
        if mode == 'verify':
            sys.argv += ['--position', '0']
        ordinary.main()


if __name__ == '__main__':
    try:
        main()
    except Exception as exc:
        detail = ' '.join(str(exc).split())[:950].replace('%', '%25')
        print(f'::error::{type(exc).__name__} {detail}', flush=True)
        raise
