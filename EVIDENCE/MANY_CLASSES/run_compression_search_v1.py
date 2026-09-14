"""Registered runner only; do not execute before root preregistration."""
from pathlib import Path
import subprocess
import time

base = Path(__file__).resolve().parent
source = base / "compression_search_v1.cpp"
binary = base / "compression_search_v1.bin"
result = base / "compression_search_v1.result.json"
log_path = base / "compression_search_v1.log"

with log_path.open("w", encoding="utf-8") as log:
    log.write("Named runner: run_compression_search_v1.py\n")
    log.write("Compile timeout: 60 s; executable timeout: 180 s; internal discovery limit: 120 s.\n")
    log.flush()
    started = time.monotonic()
    try:
        subprocess.run(
            ["/usr/bin/clang++", "-O2", "-std=c++17", str(source), "-o", str(binary)],
            stdout=log, stderr=subprocess.STDOUT, timeout=60, check=True,
        )
        subprocess.run(
            [str(binary), str(result)], stdout=log, stderr=subprocess.STDOUT,
            timeout=180, check=True,
        )
        log.write(f"Runner completed successfully in {time.monotonic()-started:.3f} s.\n")
    except Exception as exc:
        log.write(f"Runner failed: {type(exc).__name__}: {exc}\n")
        raise
