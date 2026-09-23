from pathlib import Path
import subprocess
import sys
import time

base=Path(__file__).resolve().parent
start=time.monotonic()
try:
    proc=subprocess.run([sys.executable,str(base/'compatible_nine_v1.py')],capture_output=True,text=True,timeout=60)
    (base/'compatible_nine_stdout_v1.json').write_text(proc.stdout)
    (base/'compatible_nine_stderr_v1.txt').write_text(proc.stderr)
    (base/'compatible_nine_run_v1.txt').write_text(f'exit_code={proc.returncode}\nelapsed_seconds={time.monotonic()-start:.6f}\ntimeout_seconds=60\n')
except subprocess.TimeoutExpired as exc:
    (base/'compatible_nine_run_v1.txt').write_text(f'timeout=True\nelapsed_seconds={time.monotonic()-start:.6f}\ntimeout_seconds=60\n')
    raise
