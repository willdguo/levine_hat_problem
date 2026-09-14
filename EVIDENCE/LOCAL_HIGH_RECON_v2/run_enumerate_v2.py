from pathlib import Path
import hashlib
import json
import subprocess
import time

base = Path(__file__).resolve().parent
source = base / 'enumerate_v1.cpp'
plan = base / 'RUN_PLAN_v2.md'
binary = base / 'enumerate_v2.bin'
names = ['enumerate_v2.bin', 'representatives_v2.csv', 'enumeration_summary_v2.txt',
         'compile_v2.stdout.log', 'compile_v2.stderr.log',
         'enumeration_v2.stdout.log', 'enumeration_v2.stderr.log',
         'enumeration_run_v2.json', 'enumeration_run_v2.sha256']
for name in names:
    if (base / name).exists():
        raise SystemExit('Refusing to overwrite immutable artifact: ' + name)
report = {'status': 'candidate', 'started_unix': time.time(), 'stdin': 'DEVNULL',
          'compile_timeout_seconds': 120, 'enumeration_timeout_seconds': 7200}
try:
    with (base/'compile_v2.stdout.log').open('xb') as out, (base/'compile_v2.stderr.log').open('xb') as err:
        compile_run = subprocess.run(['/usr/bin/xcrun', '--sdk', 'macosx', 'clang++', '-O3', '-std=c++17', str(source), '-o', str(binary)],
                                     stdin=subprocess.DEVNULL, stdout=out, stderr=err, timeout=120, check=False)
    report['compile_returncode'] = compile_run.returncode
    if compile_run.returncode:
        raise RuntimeError('Compilation failed')
    with (base/'enumeration_v2.stdout.log').open('xb') as out, (base/'enumeration_v2.stderr.log').open('xb') as err:
        execution = subprocess.run([str(binary), str(base/'representatives_v2.csv'), str(base/'enumeration_summary_v2.txt')],
                                   stdin=subprocess.DEVNULL, stdout=out, stderr=err, timeout=7200, check=False)
    report['enumeration_returncode'] = execution.returncode
    if execution.returncode:
        raise RuntimeError('Enumeration failed')
    report['completed'] = True
except Exception as exc:
    report['completed'] = False
    report['error'] = type(exc).__name__ + ': ' + str(exc)
finally:
    report['finished_unix'] = time.time()
    (base/'enumeration_run_v2.json').write_text(json.dumps(report, indent=2)+'\n')
    paths = [source, Path(__file__).resolve(), plan] + [base/n for n in names if n != 'enumeration_run_v2.sha256']
    with (base/'enumeration_run_v2.sha256').open('x') as ledger:
        for path in paths:
            if path.exists():
                ledger.write(hashlib.sha256(path.read_bytes()).hexdigest()+'  '+path.name+'\n')
print(json.dumps(report, sort_keys=True), flush=True)
if not report.get('completed'):
    raise SystemExit(1)
