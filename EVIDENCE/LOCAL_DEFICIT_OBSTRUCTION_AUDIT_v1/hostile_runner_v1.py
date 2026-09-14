#!/usr/bin/env python3
"""Named bounded runner for the preregistered hostile finite check."""
from datetime import datetime, timezone
from hashlib import sha256
from pathlib import Path
import json
import subprocess
import sys
import time

HERE = Path(__file__).resolve().parent
SOURCE = HERE / "hostile_exact_v1.py"
LOG = HERE / "hostile_run_v1.log"
RECORD = HERE / "hostile_execution_v1.json"
TIMEOUT = 60
started = time.monotonic()
record = {"source": str(SOURCE), "source_sha256": sha256(SOURCE.read_bytes()).hexdigest(),
          "runner_sha256": sha256(Path(__file__).read_bytes()).hexdigest(),
          "started_utc": datetime.now(timezone.utc).isoformat(),
          "command": [sys.executable, str(SOURCE)], "timeout_seconds": TIMEOUT,
          "log": str(LOG)}
with LOG.open("w") as log:
    log.write(json.dumps(record, indent=2) + "\n")
    log.flush()
    try:
        completed = subprocess.run(record["command"], cwd=HERE.parents[1],
                                   stdout=log, stderr=subprocess.STDOUT, timeout=TIMEOUT)
        record["return_code"] = completed.returncode
        record["timed_out"] = False
    except subprocess.TimeoutExpired:
        record["return_code"] = None
        record["timed_out"] = True
record["elapsed_seconds"] = time.monotonic() - started
record["ended_utc"] = datetime.now(timezone.utc).isoformat()
record["log_sha256"] = sha256(LOG.read_bytes()).hexdigest()
RECORD.write_text(json.dumps(record, indent=2) + "\n")
print(json.dumps(record, indent=2))
sys.exit(record["return_code"] if record["return_code"] is not None else 124)
