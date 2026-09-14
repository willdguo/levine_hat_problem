from pathlib import Path
import subprocess
import time

base = Path(__file__).resolve().parent
stem = base / 'paired_loss_w4_v1'
paths = {suffix: Path(str(stem) + suffix) for suffix in ('.bin','.compile.log','.run.log','.output.txt')}
for path in paths.values():
    if path.exists():
        raise SystemExit(f'Refusing overwrite: {path}')
with paths['.compile.log'].open('x') as log:
    result = subprocess.run(['c++','-O3','-std=c++17',str(stem)+'.cpp','-o',str(paths['.bin'])], stdout=log, stderr=subprocess.STDOUT, timeout=30)
if result.returncode:
    raise SystemExit(result.returncode)
t0=time.monotonic()
with paths['.run.log'].open('x') as log:
    result=subprocess.run([str(paths['.bin']),str(paths['.output.txt'])],stdout=log,stderr=subprocess.STDOUT,timeout=120)
    log.write(f'elapsed_seconds={time.monotonic()-t0}\nexit_code={result.returncode}\n')
raise SystemExit(result.returncode)
