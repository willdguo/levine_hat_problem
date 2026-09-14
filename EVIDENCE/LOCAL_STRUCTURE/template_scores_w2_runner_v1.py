"""Registered mathematical run wrapper: enforces timeout and captures log."""
import subprocess
import sys
from pathlib import Path

base = Path(__file__).resolve().parent
command = [sys.executable, str(base/'template_scores_w2_v1.py'),
           '--output',str(base/'template_scores_w2_certificate_v1.json'),
           '--summary',str(base/'template_scores_w2_summary_v1.json')]
with (base/'template_scores_w2_run_v1.log').open('w') as log:
    log.write('Exact template enumeration; timeout=30 seconds.\n')
    log.flush()
    try:
        result = subprocess.run(command,stdout=log,stderr=subprocess.STDOUT,
                                timeout=30,check=False)
        log.write(f'\nExit code: {result.returncode}\n')
    except subprocess.TimeoutExpired:
        log.write('\nTIMEOUT after 30 seconds.\n')
        raise SystemExit(124)
raise SystemExit(result.returncode)
