from pathlib import Path
import subprocess
import sys

base = Path(__file__).resolve().parent
try:
    with (base / 'attainment_search_v1.compile.log').open('w') as log:
        p = subprocess.run(['c++', '-std=c++17', '-O3', str(base / 'attainment_search_v1.cpp'), '-o', str(base / 'attainment_search_v1.bin')], stdout=log, stderr=subprocess.STDOUT, timeout=30)
    if p.returncode:
        sys.exit(p.returncode)
    with (base / 'attainment_search_v1.run.log').open('w') as log:
        p = subprocess.run([str(base / 'attainment_search_v1.bin'), str(base / 'attainment_search_v1.output.txt')], stdout=log, stderr=subprocess.STDOUT, timeout=60)
    print('return_code=' + str(p.returncode))
    if not p.returncode:
        print((base / 'attainment_search_v1.output.txt').read_text())
    sys.exit(p.returncode)
except subprocess.TimeoutExpired as exc:
    print('TIMEOUT: ' + str(exc), file=sys.stderr)
    sys.exit(124)
