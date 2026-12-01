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
COMPONENT_SHA="648fcfd21967bcbb4a04142aef5c823e32a9623483ecd91fe86872a7285e5e80"


def digest(b):return sha256(b).hexdigest()


def log(msg):
    stamp=datetime.now(timezone.utc).isoformat(timespec="seconds")
    with (HERE/"far-clean.log").open("a") as f:
        print(stamp,msg,file=f,flush=True)
    print(stamp,msg,flush=True)


def main():
    assert __debug__
    for name in ("OPENBLAS_NUM_THREADS","OMP_NUM_THREADS","HIGHS_THREADS","VECLIB_MAXIMUM_THREADS"):
        os.environ[name]="1"
    sys.dont_write_bytecode=True
    start=time.monotonic()
    repo=subprocess.check_output(["git","rev-parse","--show-toplevel"],cwd=HERE,text=True).strip()
    with tempfile.TemporaryDirectory(prefix="levine-fifth-far-portable-") as tmp:
        root=Path(tmp).resolve()
        work=root/"source";work.mkdir()
        with tempfile.TemporaryFile() as tar:
            subprocess.run(["git","archive",PIN+":"+CHECKPOINT],cwd=repo,stdout=tar,check=True)
            tar.seek(0);subprocess.run(["tar","-xf","-","-C",str(work)],stdin=tar,check=True)
        pm=(work/"SHA256SUMS.json").read_bytes();assert digest(pm)==CHECKPOINT_SHA
        checks=json.loads(pm);assert len(checks)==357
        for f,h in checks.items():assert digest((work/f).read_bytes())==h,f
        portable=root/"extracted"/"far_bands";shutil.copytree(HERE/"far_bands",portable)
        cm=(portable/"MANIFEST.json").read_bytes();assert digest(cm)==COMPONENT_SHA
        meta=json.loads(cm)
        for f,h in meta["files"].items():assert digest((portable/f).read_bytes())==h["sha256"]
        os.chdir(root)
        ex=work/"sources_by_packet/Levine_affine_upper_bound_v1/experiments"
        sys.path.insert(0,str(ex))
        import r26_conditional_verify as base
        import r26_dense_asymmetric as asymmetric
        log("Verified 357 source hashes and relocated component. Regenerating native profiles.")
        raw,marks=base.global_lp.setup()
        profiles=(raw,marks,base.outer.profiles(),base.conditional.profiles(extended=True),asymmetric.profiles())
        log("Five native profiles regenerated from the fresh archive. Starting complete public-API replay.")
        spec=importlib.util.spec_from_file_location("packed_far_bands",portable/"verify.py")
        m=importlib.util.module_from_spec(spec);spec.loader.exec_module(m)
        assert m.DIRECTORY==portable
        result=m.verify(ex,profiles,progress=lambda band,i,n:log(f"{band}: exact leaf {i}/{n}."))
        assert result["target"]=="201/320" and result["analytic_tail"]=="19/20"
        assert result["bands"]["middle"]["rows"]==396 and result["bands"]["far"]["rows"]==370
        record=dict(pin=PIN,checkpoint_manifest=CHECKPOINT_SHA,component_manifest=COMPONENT_SHA,
                    clean_runner=digest(Path(__file__).read_bytes()),fresh_profiles=True,relocated_component=True,
                    elapsed_seconds=round(time.monotonic()-start,3),completed=datetime.now(timezone.utc).isoformat(timespec="seconds"),result=result)
        dst=HERE/"far-clean-replay.json"
        with tempfile.NamedTemporaryFile(dir=HERE,delete=False) as stream:
            stream.write((json.dumps(record,sort_keys=True,indent=2)+"\n").encode());stream.flush();os.fsync(stream.fileno())
            name=stream.name
        os.replace(name,dst)
        log("All 766 leaves passed. Both coefficient bands and the analytic 19/20 tail verified.")


if __name__=="__main__":
    with (HERE/"far-clean.lock").open("a") as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        main()
