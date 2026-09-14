"""Registered 60-second process runner for the W2 candidate search."""
import subprocess
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent
with (ROOT / 'search_three_cells_v1.log').open('w') as log:
    try:
        result = subprocess.run([sys.executable, str(ROOT / 'search_three_cells_v1.py')],
                                stdout=log, stderr=subprocess.STDOUT, timeout=60)
        log.write(f'\nRUNNER_EXIT_CODE={result.returncode}\n')
    except subprocess.TimeoutExpired:
        log.write('\nRUNNER_TIMEOUT_SECONDS=60\n')
        raise SystemExit(124)
raise SystemExit(result.returncode)
