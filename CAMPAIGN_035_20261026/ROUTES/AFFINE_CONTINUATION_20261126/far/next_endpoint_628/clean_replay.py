"""Extract the released mode-19 proof and regenerate all native profiles."""
from datetime import datetime,timezone
from fractions import Fraction as F
from hashlib import sha256
import json
from pathlib import Path
import subprocess,sys,tempfile,time
from zipfile import ZipFile

H=Path(__file__).resolve().parent
m=json.loads((H/'manifest.json').read_bytes());z=H/'endpoint_bands.zip'
assert sha256(z.read_bytes()).hexdigest()==m['archive_sha']
repo=Path(sys.argv[1] if len(sys.argv)>1 else '.').resolve()
start=time.monotonic();began=datetime.now(timezone.utc).isoformat(timespec='seconds')
with tempfile.TemporaryDirectory(prefix='levine-628-endpoint-release-') as temp,ZipFile(z) as archive:
    d=Path(temp);names={'endpoint_bands/'+f for f in m['files']};assert set(archive.namelist())==names and len(archive.namelist())==len(names)
    archive.extractall(d)
    for f,info in m['files'].items():assert sha256((d/'endpoint_bands'/f).read_bytes()).hexdigest()==info['sha256']
    run=subprocess.run([sys.executable,'-B',str(d/'endpoint_bands/verify.py'),'--repo',str(repo)],cwd=d,
                       stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
    (H/'fresh.log').write_text(run.stdout);print(run.stdout,end='',flush=True);run.check_returncode()
    res=json.loads(run.stdout.splitlines()[-1]);assert res['target']==m['target'] and res['domain']==m['domain']
    assert res['cells']==m['numeric_leaves'] and res['largest_numeric']==m['max_numeric'] and F(res['largest_numeric'])<F(m['target'])
    receipt=dict(utc=datetime.now(timezone.utc).isoformat(timespec='seconds'),began_utc=began,
                 seconds=round(time.monotonic()-start,3),exit_code=run.returncode,
                 source_files_verified=357,archive_sha=m['archive_sha'],manifest_sha=sha256((H/'manifest.json').read_bytes()).hexdigest(),
                 clean_driver_sha=sha256(Path(__file__).read_bytes()).hexdigest(),result=res)
    (H/'fresh.json').write_text(json.dumps(receipt,indent=2,sort_keys=True)+'\n')
