from pathlib import Path
import subprocess
import time

directory = Path(__file__).resolve().parent
source = directory / 'c5_w3_v1.cpp'
binary = directory / 'c5_w3_v1.bin'
with (directory / 'c5_w3_v1.compile.log').open('w') as log:
    subprocess.run(['c++', '-std=c++17', '-O2', str(source), '-o', str(binary)], stdout=log, stderr=subprocess.STDOUT, timeout=30, check=True)
start = time.monotonic()
with (directory / 'c5_w3_v1.run.log').open('w') as log:
    subprocess.run([str(binary), str(directory / 'c5_w3_v1.certificate.txt'), str(directory / 'c5_w3_v1.orientations.tsv'), str(directory / 'c5_w3_v1.output.txt')], stdout=log, stderr=subprocess.STDOUT, timeout=60, check=True)
    log.write('elapsed_seconds=' + str(time.monotonic()-start) + '\n')
print((directory / 'c5_w3_v1.output.txt').read_text())
