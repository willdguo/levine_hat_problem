import hashlib
import json
import pathlib
import subprocess
import time

BASE = pathlib.Path(__file__).resolve().parent
SOURCE = BASE / 'local_spectrum_v1.cpp'
BINARY = BASE / 'local_spectrum_v1.bin'
RECORD = BASE / 'local_spectrum_v1_run.json'
record = {'source': str(SOURCE), 'source_sha256': hashlib.sha256(SOURCE.read_bytes()).hexdigest(), 'steps': []}

def step(name, argv, limit):
    out = BASE / (name + '.stdout')
    err = BASE / (name + '.stderr')
    started = time.time()
    rc = None
    timed_out = False
    with out.open('xb') as stdout, err.open('xb') as stderr:
        try:
            proc = subprocess.run(argv, stdin=subprocess.DEVNULL, stdout=stdout, stderr=stderr, timeout=limit, check=False)
            rc = proc.returncode
        except subprocess.TimeoutExpired:
            timed_out = True
    item = {'argv': argv, 'timeout_seconds': limit, 'elapsed_seconds': time.time()-started, 'returncode': rc, 'timed_out': timed_out, 'stdout': str(out), 'stderr': str(err), 'stdout_sha256': hashlib.sha256(out.read_bytes()).hexdigest(), 'stderr_sha256': hashlib.sha256(err.read_bytes()).hexdigest()}
    record['steps'].append(item)
    RECORD.write_text(json.dumps(record, indent=2) + '\n')
    if timed_out or rc != 0:
        raise SystemExit('Stopped: ' + name + ' did not complete successfully')

if RECORD.exists() or BINARY.exists():
    raise SystemExit('Immutable run outputs already exist; use a fresh version')
step('local_spectrum_v1_compile', ['/usr/bin/clang++', '-std=c++17', '-O3', str(SOURCE), '-o', str(BINARY)], 60)
record['binary_sha256'] = hashlib.sha256(BINARY.read_bytes()).hexdigest()
step('local_spectrum_v1_execute', [str(BINARY)], 3600)
print(json.dumps(record, indent=2))
