import hashlib,json,subprocess,sys,time
from pathlib import Path
folder=Path(__file__).resolve().parent
source=folder/'counts_v1.py'; plan=folder/'counts_plan_v1.md'
log=folder/'counts_run_v1.log'; output=folder/'counts_v1.json'; cert=folder/'counts_certificate_v1.json'
for p in (log,output,cert):assert not p.exists()
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
r={'source_sha256':digest(source),'plan_sha256':digest(plan),'runner_sha256':digest(Path(__file__)),'timeout_seconds':30,'command':[sys.executable,str(source)]}
start=time.monotonic()
try:
    with log.open('w') as f:subprocess.run(r['command'],timeout=30,check=True,stdout=f,stderr=subprocess.STDOUT)
    r.update(status='complete',output_sha256=digest(output))
except Exception as e:r.update(status='failed',error=repr(e))
r.update(elapsed_seconds=time.monotonic()-start,log_sha256=digest(log))
cert.write_text(json.dumps(r,indent=2)+'\n');print(json.dumps(r))
if r['status']!='complete':raise SystemExit(1)
