"""Reload a newly extracted Git checkpoint and invoke the relocated release component."""
from datetime import datetime,timezone
import fcntl
from hashlib import sha256
import importlib.util
import json
import os
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile
import time

HERE=Path(__file__).resolve().parent
PIN="51b697fce5d26401c8dc0ab347434a75cc94a484"
CHECKPOINT="research_checkpoints/levine_v2/affine_20261119"
CHECKPOINT_SHA="109e299149be35d64968617a02e2919507fc5816ee4d4ceb9f8685d8574754d0"
COMPONENT_SHA="318e316e5faadd41d39ab97b4fdb30eaca09b0398fee5ac8131751edc6c9bd73"


def digest(b):return sha256(b).hexdigest()


def log(msg):
    stamp=datetime.now(timezone.utc).isoformat(timespec="seconds")
    with (HERE/"central-clean.log").open("a") as f:
        print(stamp,msg,file=f,flush=True)
    print(stamp,msg,flush=True)


def main():
    assert __debug__
    for name in ("OPENBLAS_NUM_THREADS","OMP_NUM_THREADS","HIGHS_THREADS","VECLIB_MAXIMUM_THREADS"):
        os.environ[name]="1"
    sys.dont_write_bytecode=True
    start=time.monotonic()
    repo=subprocess.check_output(["git","rev-parse","--show-toplevel"],cwd=HERE,text=True).strip()
    with tempfile.TemporaryDirectory(prefix="levine-628391-portable-") as tmp:
        root=Path(tmp).resolve()
        work=root/"source";work.mkdir()
        with tempfile.TemporaryFile() as tar:
            subprocess.run(["git","archive",PIN+":"+CHECKPOINT],cwd=repo,stdout=tar,check=True)
            tar.seek(0);subprocess.run(["tar","-xf","-","-C",str(work)],stdin=tar,check=True)
        pm=(work/"SHA256SUMS.json").read_bytes();assert digest(pm)==CHECKPOINT_SHA
        checks=json.loads(pm);assert len(checks)==357
        for f,h in checks.items():assert digest((work/f).read_bytes())==h,f
        portable=root/"extracted"/"central_bands";shutil.copytree(HERE/"central_bands",portable)
        cm=(portable/"MANIFEST.json").read_bytes();assert digest(cm)==COMPONENT_SHA
        meta=json.loads(cm)
        for f,h in meta["files"].items():assert digest((portable/f).read_bytes())==h
        os.chdir(root)
        ex=work/"sources_by_packet/Levine_affine_upper_bound_v1/experiments"
        sys.path.insert(0,str(ex))
        import r26_conditional_verify as base
        import r26_dense_asymmetric as asymmetric
        log("Verified 357 source hashes and relocated component. Regenerating native profiles.")
        raw,marks=base.global_lp.setup()
        profiles=(raw,marks,base.outer.profiles(),base.conditional.profiles(extended=True),asymmetric.profiles())
        log("Five native profiles regenerated from the fresh archive. Starting complete public-API replay.")
        spec=importlib.util.spec_from_file_location("packed_central_bands",portable/"verify.py")
        m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
        assert m.DIRECTORY==portable
        result=m.verify(ex,profiles,progress=lambda i,n:log(f"Exact leaf {i}/{n}."))
        assert result["target"]=="628391/1000000" and result["pricing_premise"]=="201/320"
        assert result["bands"]["central"]["leaf_count"]==620
        record=dict(pin=PIN,checkpoint_manifest=CHECKPOINT_SHA,component_manifest=COMPONENT_SHA,
                    clean_runner=digest(Path(__file__).read_bytes()),fresh_profiles=True,relocated_component=True,
                    elapsed_seconds=round(time.monotonic()-start,3),completed=datetime.now(timezone.utc).isoformat(timespec="seconds"),result=result)
        dst=HERE/"central-clean-replay.json"
        with tempfile.NamedTemporaryFile(dir=HERE,delete=False) as stream:
            stream.write((json.dumps(record,sort_keys=True,indent=2)+"\n").encode());stream.flush();os.fsync(stream.fileno())
            name=stream.name
        os.replace(name,dst)
        log("All 620 leaves passed. Largest exact signed upper "+result["bands"]["central"]["largest_local"])


if __name__=="__main__":
    with (HERE/"central-clean.lock").open("a") as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        main()
