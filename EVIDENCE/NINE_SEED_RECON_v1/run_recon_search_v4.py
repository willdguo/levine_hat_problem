#!/usr/bin/env python3
"""Administrative bounded runner, system compiler and fresh output paths."""
from pathlib import Path
import datetime
import hashlib
import subprocess
import sys
import time

ROOT = Path('/Users/williamguo/Documents/codex/Levine Hat Problem')
BASE = ROOT / 'EVIDENCE/NINE_SEED_RECON_v1'
SOURCE = BASE / 'recon_search_v4.cpp'
BINARY = BASE / 'recon_search_v4'
COMPILE_LOG = BASE / 'recon_search_v4.compile.log'
SEED_NAMES = ('M2', 'M3', 'M4', 'M5', 'M6', 'N3', 'N7', 'U')
SEARCH_LOGS = tuple(BASE / ('recon_search_v4.' + name + '.log') for name in SEED_NAMES)
RUN_LOG = BASE / 'recon_search_v4.run.log'
EXPECTED = {
    ROOT / 'STATEMENT.md': 'e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020',
    ROOT / 'CANDIDATES/NINE_SEED_EXTENSION_v1/CLAIM_CONTRACT_v1.md': 'e9f999fca7449aacb816b2e50bab31769cdb69bec8df3eb631764075c3b9554c',
    ROOT / 'CANDIDATES/NINE_SEED_EXTENSION_v1/PREAUDIT_BRIEF_v1.md': 'afa691ba7aff41fc85abf81b4957f2966762e3f6b398939dade27edb300f0792',
    SOURCE: '3cf4110520c7f4ffac0fa17f1f2a1297a2c2d6fe872290c566f2add35381e78a',
}

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def main():
    for path in (BINARY, COMPILE_LOG, RUN_LOG) + SEARCH_LOGS:
        if path.exists():
            raise SystemExit('Refusing to overwrite ' + str(path))
    deadline = time.monotonic() + 1200.0
    with RUN_LOG.open('x') as log:
        def record(message):
            print(message, file=log, flush=True)
        def execute(argv, output, cap):
            remaining = min(cap, deadline-time.monotonic())
            if remaining <= 0:
                record('GLOBAL_DEADLINE_EXHAUSTED')
                return 124
            record('CHILD_TIMEOUT_SECONDS ' + str(remaining))
            with output.open('x') as out:
                try:
                    result = subprocess.run(argv, cwd=ROOT, stdin=subprocess.DEVNULL,
                        stdout=out, stderr=subprocess.STDOUT, timeout=remaining, check=False)
                    return result.returncode
                except subprocess.TimeoutExpired:
                    record('CHILD_KILLED_AND_WAITED_AFTER_TIMEOUT ' + str(output))
                    return 124
        record('BEGIN ' + datetime.datetime.now(datetime.timezone.utc).isoformat())
        for path, expected in EXPECTED.items():
            actual = digest(path)
            record('INPUT ' + actual + ' ' + str(path))
            if actual != expected:
                record('INPUT_HASH_MISMATCH')
                return 91
        for path in (Path(__file__), BASE / 'PLAN_recon_search_v4.md'):
            record('PACKET ' + digest(path) + ' ' + str(path))
        compiled = execute(['/usr/bin/clang++', '-std=c++17', '-O3', '-Wall', '-Wextra', '-Wpedantic',
            str(SOURCE), '-o', str(BINARY)], COMPILE_LOG, 30.0)
        record('COMPILE_EXIT ' + str(compiled))
        record('OUTPUT ' + digest(COMPILE_LOG) + ' ' + str(COMPILE_LOG))
        if compiled:
            record('END ' + datetime.datetime.now(datetime.timezone.utc).isoformat())
            return compiled
        record('OUTPUT ' + digest(BINARY) + ' ' + str(BINARY))
        outcome = 0
        for name, search_log in zip(SEED_NAMES, SEARCH_LOGS):
            record('SEARCH_BEGIN ' + name + ' ' + datetime.datetime.now(datetime.timezone.utc).isoformat())
            searched = execute([str(BINARY), name, '120'], search_log, 140.0)
            record('SEARCH_EXIT ' + name + ' ' + str(searched))
            if search_log.exists():
                record('OUTPUT ' + digest(search_log) + ' ' + str(search_log))
            if searched and outcome == 0:
                outcome = searched
        record('END ' + datetime.datetime.now(datetime.timezone.utc).isoformat())
        return outcome

if __name__ == '__main__':
    sys.exit(main())
