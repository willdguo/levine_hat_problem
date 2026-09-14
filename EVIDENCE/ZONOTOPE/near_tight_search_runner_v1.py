from pathlib import Path
import subprocess
import time

base = Path(__file__).resolve().parent
stem = 'near_tight_search_v1'
start = time.monotonic()
with (base / (stem + '.compile.log')).open('x') as log:
    subprocess.run(['c++', '-O3', '-std=c++17', str(base / (stem + '.cpp')), '-o', str(base / (stem + '.bin'))], stdout=log, stderr=subprocess.STDOUT, check=True, timeout=30)
with (base / (stem + '.run.log')).open('x') as log:
    subprocess.run([str(base / (stem + '.bin')), str(base / (stem + '.output.txt'))], stdout=log, stderr=subprocess.STDOUT, check=True, timeout=60)
    log.write('Total runner elapsed seconds: ' + str(time.monotonic() - start) + '\n')
