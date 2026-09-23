from pathlib import Path
import subprocess,sys
p=Path(__file__).resolve().parent
r=subprocess.run([sys.executable,str(p/'tail_probe_v1.py')],stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True,timeout=30)
(p/'tail_probe_output_v1.json').write_text(r.stdout)
(p/'tail_probe_log_v1.txt').write_text('returncode='+str(r.returncode)+'\n'+r.stderr)
raise SystemExit(r.returncode)
