#!/usr/bin/env python3
"""One bounded invocation of the new independent coverage checker."""
from pathlib import Path
import datetime
import hashlib
import subprocess
import sys

ROOT = Path('/Users/williamguo/Documents/codex/Levine Hat Problem')
BASE = ROOT / 'EVIDENCE/NINE_SEED_RECON_v1'
SOURCE = BASE / 'coverage_check_v1.py'
PLAN = BASE / 'PLAN_coverage_check_v1.md'
OUTPUT = BASE / 'coverage_check_v1.output.log'
RUN_LOG = BASE / 'coverage_check_v1.run.log'
SOURCE_HASH = '7d4d5a44925cb84ce4ff1c9a593714241f5a0e48ead6684d46184f861ef82cf8'

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def main():
    for path in (OUTPUT, RUN_LOG):
        if path.exists():
            raise SystemExit('Refusing to overwrite ' + str(path))
    with RUN_LOG.open('x') as log:
        def record(message):
            print(message, file=log, flush=True)
        record('BEGIN ' + datetime.datetime.now(datetime.timezone.utc).isoformat())
        for path in (SOURCE, Path(__file__), PLAN):
            record('PACKET ' + digest(path) + ' ' + str(path))
        if digest(SOURCE) != SOURCE_HASH:
            record('SOURCE_HASH_MISMATCH')
            return 91
        with OUTPUT.open('x') as output:
            record('CHILD_TIMEOUT_SECONDS 30')
            try:
                result = subprocess.run([sys.executable, str(SOURCE)], cwd=ROOT,
                    stdin=subprocess.DEVNULL, stdout=output, stderr=subprocess.STDOUT,
                    timeout=30.0, check=False)
                code = result.returncode
            except subprocess.TimeoutExpired:
                record('CHILD_KILLED_AND_WAITED_AFTER_TIMEOUT')
                code = 124
        record('CHECK_EXIT ' + str(code))
        record('OUTPUT ' + digest(OUTPUT) + ' ' + str(OUTPUT))
        record('END ' + datetime.datetime.now(datetime.timezone.utc).isoformat())
        return code

if __name__ == '__main__':
    sys.exit(main())
