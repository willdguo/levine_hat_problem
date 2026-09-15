"""Exclusive output runner with a real external timeout and closed stdin."""
from pathlib import Path
import datetime
import hashlib
import subprocess
import sys
import time

BASE=Path(__file__).resolve().parent
SOURCE=BASE/'check_certificates_v1.py'
PLAN=BASE/'PLAN_check_certificates_v1.md'
OUTPUT=BASE/'check_certificates_v1.output.log'
LOG=BASE/'check_certificates_v1.run.log'

def digest(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def main():
    if OUTPUT.exists() or LOG.exists():
        raise SystemExit('Exclusive output path already exists')
    with LOG.open('x') as log:
        def emit(s):
            print(s,file=log,flush=True)
        emit('BEGIN '+datetime.datetime.now(datetime.timezone.utc).isoformat())
        for p in (SOURCE,Path(__file__).resolve(),PLAN):
            emit('PACKET '+digest(p)+' '+str(p))
        emit('COMMAND '+repr([sys.executable,str(SOURCE)]))
        emit('STDIN DEVNULL TIMEOUT_SECONDS 10')
        started=time.monotonic()
        with OUTPUT.open('x') as out:
            try:
                result=subprocess.run([sys.executable,str(SOURCE)],stdin=subprocess.DEVNULL,stdout=out,stderr=subprocess.STDOUT,timeout=10,check=False)
                code=result.returncode
            except subprocess.TimeoutExpired:
                emit('TIMEOUT_KILLED_AND_WAITED')
                code=124
        emit('EXIT '+str(code))
        emit('ELAPSED_SECONDS '+str(time.monotonic()-started))
        emit('OUTPUT '+digest(OUTPUT)+' '+str(OUTPUT))
        emit('END '+datetime.datetime.now(datetime.timezone.utc).isoformat())
        return code

if __name__=='__main__':
    sys.exit(main())
