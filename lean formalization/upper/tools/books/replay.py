"""Replay the dependency closure of a regular-book certificate with the pinned Lean compiler.

Pass one or more qualified Lean module names and set LEAN to the pinned binary when
it is not on PATH. Tables are checked sequentially by the Lean kernel.
"""
import argparse
from contextlib import contextmanager
import fcntl
from functools import lru_cache
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import time

root = Path(__file__).resolve().parents[2]
output = root / ".lake/build/lib/lean"

def source(module):
    return root / (module.replace(".", "/") + ".lean")

def object_file(module):
    return output / (module.replace(".", "/") + ".olean")

def current(module):
    obj = object_file(module)
    return obj.is_file() and obj.stat().st_mtime_ns >= source(module).stat().st_mtime_ns

def imports(module):
    return re.findall(r"^import (Levine(?:\.\w+)+)\s*$", source(module).read_text(), re.M)

@lru_cache(maxsize=None)
def arithmetic_only(module):
    if any(part in module for part in ("BookPairProgress.Endpoint","BookPairPriceCheckParts.","BookPairPriceChecks.")):
        return False
    if not module.startswith("Levine."):
        return module.split(".")[0] in {"Init","Lean","Std"}
    with source(module).open() as f:
        for line in f:
            if line.startswith("import "):
                if not all(arithmetic_only(x) for x in line.split()[1:]):
                    return False
    return True

@contextmanager
def compiler_slot(module):
    if arithmetic_only(module):
        yield
        return
    guard=output/"Levine/BookPairProgress/.large-import.lock"
    guard.parent.mkdir(parents=True,exist_ok=True)
    with guard.open("a+b") as f:
        fcntl.flock(f,fcntl.LOCK_EX)
        yield

def successors(module, seen, plan):
    if module in seen:
        return
    seen.add(module)
    if current(module):
        return
    for imported in imports(module):
        successors(imported, seen, plan)
    plan.append(module)

def replay(modules, log=True):
    binary = os.environ.get("LEAN") or shutil.which("lean")
    if not binary:
        raise RuntimeError("Set LEAN to the Lean executable pinned by lean-toolchain")
    env = dict(os.environ)
    libs = [output, *sorted((root / ".lake/packages").glob("*/.lake/build/lib/lean"))]
    env["LEAN_PATH"] = os.pathsep.join(map(str,libs))
    plan = []
    seen = set()
    for m in modules:
        successors(m,seen,plan)
    for m in plan:
        if current(m):
            continue
        obj = object_file(m)
        obj.parent.mkdir(exist_ok=True,parents=True)
        with obj.with_suffix(".lock").open("a+b") as lock:
            fcntl.flock(lock, fcntl.LOCK_EX)
            if current(m):
                continue
            with compiler_slot(m):
                if log:
                    print(time.strftime("%H:%M:%S"), "checking", m, flush=True)
                tmp = obj.with_name(obj.stem + f".{os.getpid()}.part.olean")
                subprocess.run([binary,"-j1","-s65536","-o",str(tmp),str(source(m))],
                               cwd=root, env=env, check=True)
                os.replace(tmp,obj)
        if log:
            print(time.strftime("%H:%M:%S"), "verified", m, flush=True)

if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("module",nargs="+")
    replay(parser.parse_args().module)
