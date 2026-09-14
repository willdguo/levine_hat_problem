#!/usr/bin/env python3
import hashlib
import json
from pathlib import Path
import subprocess
import sys
import time

folder = Path(__file__).resolve().parent
source = folder / "W4_high_cycle_orbits_v1.py"
log_path = folder / "W4_high_cycle_orbits_run_v1.log"
certificate = folder / "W4_high_cycle_orbits_certificate_v1.json"
summary = folder / "W4_high_cycle_orbit_summary_v1.json"
members = folder / "W4_high_cycle_orbit_members_v1.jsonl"
for path in (log_path,certificate,summary,members):
    assert not path.exists(), f"Refusing overwrite: {path}"
def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()
start = time.monotonic()
record = {"source_sha256":digest(source),"runner_sha256":digest(Path(__file__)),"timeout_seconds":120,"command":[sys.executable,str(source)]}
try:
    with log_path.open("w") as log:
        subprocess.run(record["command"],check=True,timeout=120,stdout=log,stderr=subprocess.STDOUT)
    result = json.loads(summary.read_text())
    assert result["status"] == "complete"
    record.update(status="complete",summary_sha256=digest(summary),members_sha256=digest(members),orbit_count=result["orbit_count"])
except Exception as error:
    record.update(status="failed",error=repr(error))
record.update(elapsed_seconds=time.monotonic()-start,log_sha256=digest(log_path))
certificate.write_text(json.dumps(record,indent=2,sort_keys=True)+"\n")
print(json.dumps(record,sort_keys=True))
if record["status"] != "complete":
    raise SystemExit(1)
