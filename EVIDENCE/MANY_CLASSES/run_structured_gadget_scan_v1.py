"""Receipt-producing runner for the finite gadget family; registration required."""
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import subprocess
import time

base = Path(__file__).resolve().parent
source = base / "structured_gadget_scan_v1.cpp"
kernel = base / "compression_search_v1.cpp"
runner = Path(__file__).resolve()
plan = base / "STRUCTURED_GADGET_PREREG_REQUEST_v1.md"
binary = base / "structured_gadget_scan_v1.bin"
result = base / "structured_gadget_scan_v1.result.json"
log_path = base / "structured_gadget_scan_v1.log"
receipt_path = base / "structured_gadget_scan_v1.receipt.json"


def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def utc_now():
    return datetime.now(timezone.utc).isoformat()


receipt = {
    "schema": "structured-gadget-execution-receipt-v1",
    "inputs": {
        name: {"path": str(path), "sha256": digest(path)}
        for name, path in (("source", source), ("kernel", kernel), ("runner", runner), ("plan", plan))
    },
    "started_utc": utc_now(),
    "limits_seconds": {"compile": 60, "executable": 180, "internal_scan": 120},
    "status": "started",
    "compile": {"exit_code": None, "timed_out": False, "elapsed_seconds": None},
    "executable": {"exit_code": None, "timed_out": False, "elapsed_seconds": None},
    "result": {"path": str(result), "sha256": None},
    "log": {"path": str(log_path), "sha256": None},
}
expected = {
    "source": "73051378b0b675f68a65403e119d51e59b06986b42999f652460f30efcbf5c7d",
    "kernel": "0a122e158bd1fc6b0940b423baaf4ea727d9defd6808f0e0f311c007164ad9ea",
}
failure = None
overall_started = time.monotonic()
with log_path.open("w", encoding="utf-8") as log:
    log.write("Named runner: run_structured_gadget_scan_v1.py\n")
    for name, item in receipt["inputs"].items():
        log.write(f"{name} SHA-256: {item['sha256']}\n")
    log.write("Compile timeout 60 s; executable timeout 180 s; internal scan limit 120 s.\n")
    log.flush()
    try:
        for name, expected_hash in expected.items():
            if receipt["inputs"][name]["sha256"] != expected_hash:
                raise RuntimeError(f"Frozen {name} hash mismatch.")
        compile_started = time.monotonic()
        try:
            compiled = subprocess.run(
                ["/usr/bin/clang++", "-O2", "-std=c++17", str(source), "-o", str(binary)],
                stdout=log, stderr=subprocess.STDOUT, timeout=60, check=False,
            )
            receipt["compile"]["exit_code"] = compiled.returncode
        except subprocess.TimeoutExpired:
            receipt["compile"]["timed_out"] = True
            receipt["status"] = "compile_timeout"
            raise
        finally:
            receipt["compile"]["elapsed_seconds"] = time.monotonic() - compile_started
        if compiled.returncode:
            receipt["status"] = "compile_failed"
            raise RuntimeError(f"Compiler exited with status {compiled.returncode}.")
        execute_started = time.monotonic()
        try:
            executed = subprocess.run(
                [str(binary), str(result)], stdout=log, stderr=subprocess.STDOUT,
                timeout=180, check=False,
            )
            receipt["executable"]["exit_code"] = executed.returncode
        except subprocess.TimeoutExpired:
            receipt["executable"]["timed_out"] = True
            receipt["status"] = "executable_timeout"
            raise
        finally:
            receipt["executable"]["elapsed_seconds"] = time.monotonic() - execute_started
        if executed.returncode:
            receipt["status"] = "executable_failed"
            raise RuntimeError(f"Executable exited with status {executed.returncode}.")
        receipt["result"]["sha256"] = digest(result)
        receipt["status"] = "completed"
        log.write("Runner completed successfully.\n")
    except Exception as exc:
        if receipt["status"] == "started":
            receipt["status"] = "runner_failed"
        failure = exc
        receipt["exception"] = {"type": type(exc).__name__, "message": str(exc)}
        log.write(f"Runner failed: {type(exc).__name__}: {exc}\n")
    finally:
        receipt["elapsed_seconds"] = time.monotonic() - overall_started
        receipt["finished_utc"] = utc_now()
        log.write(f"Final status {receipt['status']}; elapsed {receipt['elapsed_seconds']:.3f} s.\n")

receipt["log"]["sha256"] = digest(log_path)
receipt_path.write_text(json.dumps(receipt, indent=2) + "\n", encoding="utf-8")
if failure is not None:
    raise failure
