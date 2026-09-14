from pathlib import Path
import subprocess
import sys

base = Path(__file__).resolve().parent
source = base / 'singletons_w2_v1.cpp'
binary = base / 'singletons_w2_v1.bin'
output = base / 'singletons_w2_v1.output.txt'
try:
    with (base / 'singletons_w2_v1.compile.log').open('w') as log:
        result = subprocess.run(['c++', '-std=c++17', '-O3', str(source), '-o', str(binary)],
                                stdout=log, stderr=subprocess.STDOUT, timeout=30)
    if result.returncode:
        sys.exit(result.returncode)
    with (base / 'singletons_w2_v1.run.log').open('w') as log:
        result = subprocess.run([str(binary), str(output)],
                                stdout=log, stderr=subprocess.STDOUT, timeout=120)
    print('return_code=' + str(result.returncode))
    if result.returncode == 0:
        print(output.read_text())
    sys.exit(result.returncode)
except subprocess.TimeoutExpired as exc:
    print('TIMEOUT: ' + str(exc), file=sys.stderr)
    sys.exit(124)
