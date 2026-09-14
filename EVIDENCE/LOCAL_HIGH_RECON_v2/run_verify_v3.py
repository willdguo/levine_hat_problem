from pathlib import Path
import hashlib
import json
import subprocess
import time

base = Path(__file__).resolve().parent
source = base/'verify_v2.cpp'
plan = base/'VERIFY_PLAN_v3.md'
input_file = base/'representatives_v2.csv'
binary = base/'verify_v3.bin'
names = ['verify_v3.bin', 'orbit_certificate_v3.csv', 'catalogue_v3.csv', 'verification_summary_v3.txt',
         'verify_compile_v3.stdout.log', 'verify_compile_v3.stderr.log',
         'verification_v3.stdout.log', 'verification_v3.stderr.log',
         'verification_run_v3.json', 'verification_run_v3.sha256']
for name in names:
    if (base/name).exists():
        raise SystemExit('Refusing to overwrite immutable artifact: '+name)
if not input_file.is_file():
    raise SystemExit('Missing reconstruction representatives')
report = {'status': 'candidate', 'started_unix': time.time(), 'stdin': 'DEVNULL',
          'compile_timeout_seconds': 120, 'verification_timeout_seconds': 7200}
try:
    with (base/'verify_compile_v3.stdout.log').open('xb') as out, (base/'verify_compile_v3.stderr.log').open('xb') as err:
        compiled = subprocess.run(['/usr/bin/xcrun', '--sdk', 'macosx', 'clang++', '-O3', '-std=c++17', str(source), '-o', str(binary)],
                                  stdin=subprocess.DEVNULL, stdout=out, stderr=err, timeout=120, check=False)
    report['compile_returncode'] = compiled.returncode
    if compiled.returncode:
        raise RuntimeError('Compilation failed')
    with (base/'verification_v3.stdout.log').open('xb') as out, (base/'verification_v3.stderr.log').open('xb') as err:
        result = subprocess.run([str(binary), str(input_file), str(base/'orbit_certificate_v3.csv'),
                                 str(base/'catalogue_v3.csv'), str(base/'verification_summary_v3.txt')],
                                stdin=subprocess.DEVNULL, stdout=out, stderr=err, timeout=7200, check=False)
    report['verification_returncode'] = result.returncode
    if result.returncode:
        raise RuntimeError('Verification failed')
    report['completed'] = True
except Exception as exc:
    report['completed'] = False
    report['error'] = type(exc).__name__+': '+str(exc)
finally:
    report['finished_unix'] = time.time()
    (base/'verification_run_v3.json').write_text(json.dumps(report, indent=2)+'\n')
    paths = [source, Path(__file__).resolve(), plan, input_file] + [base/n for n in names if n != 'verification_run_v3.sha256']
    with (base/'verification_run_v3.sha256').open('x') as ledger:
        for path in paths:
            if path.exists():
                ledger.write(hashlib.sha256(path.read_bytes()).hexdigest()+'  '+path.name+'\n')
print(json.dumps(report, sort_keys=True), flush=True)
if not report.get('completed'):
    raise SystemExit(1)
