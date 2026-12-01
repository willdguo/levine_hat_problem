"""Relocate the release component and independently tally exact multiplier denominators."""
import argparse
from collections import Counter
from datetime import datetime,timezone
from fractions import Fraction as F
from hashlib import sha256,sha1
import importlib.util
import json
import os
from pathlib import Path
import pickle
import shutil
import subprocess
import sys
import tempfile
from unittest.mock import patch

HERE=Path(__file__).resolve().parent
COMPONENT=HERE.parent/'central_bands'
PIN='51b697fce5d26401c8dc0ab347434a75cc94a484'
SOURCE='research_checkpoints/levine_v2/affine_20261119/sources_by_packet/Levine_affine_upper_bound_v1/experiments'
PROFILES='912d620962ce1577b918e0290ecdd1821c1b7fca708e3f28910c176c2e90d689'
MANIFEST='df0ed9a3e62a3a90420834e24453dcd3ab07a27a98d2d876b9fb8e71700d85a0'

def sha(b):return sha256(b).hexdigest()
def stamp():return datetime.now(timezone.utc).isoformat(timespec='seconds')

def run(work):
    if not __debug__:raise RuntimeError('Assertions are required.')
    for variable in ('OPENBLAS_NUM_THREADS','OMP_NUM_THREADS','VECLIB_MAXIMUM_THREADS','HIGHS_THREADS'):
        os.environ[variable]='1'
    sys.dont_write_bytecode=True
    repo=subprocess.check_output(['git','rev-parse','--show-toplevel'],cwd=HERE,text=True).strip()
    listing=subprocess.check_output(['git','-C',repo,'ls-tree','-r',PIN,'--',SOURCE],text=True)
    ex=(work/'tree'/SOURCE).resolve();paths=set()
    for line in listing.splitlines():
        prefix,name=line.split('\t',1);file=(work/'tree'/name).resolve();data=file.read_bytes()
        assert sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()==prefix.split()[-1],name
        paths.add(file)
    assert paths=={p for p in ex.rglob('*') if p.is_file() and '__pycache__' not in p.parts}
    sys.path.insert(0,str(ex))
    data=(work/'profiles.pkl').read_bytes(); assert sha(data)==PROFILES
    profiles=pickle.loads(data)
    import r26_conditional_verify as base
    assert Path(base.__file__).resolve().parent==ex and base.MULTIPLIER==2**22 and base.COEFFICIENT==2**25
    audited=base.certify
    counts=Counter();maxima={}
    def observe(system,dual):
        den=base.MULTIPLIER
        assert type(den)is int and den in (2**22,2**30)
        result=audited(system,dual)
        assert isinstance(result,F)
        counts[den]+=1
        maxima[den]=max(maxima.get(den,result),result)
        if sum(counts.values())%25==0:print(stamp(),dict(counts),flush=True)
        return result
    start=stamp()
    with tempfile.TemporaryDirectory(prefix='levine-central-201320-') as temp:
        sandbox=Path(temp).resolve();pkg=sandbox/'unpacked'/'central_bands'
        shutil.copytree(COMPONENT,pkg);os.chdir(sandbox)
        data=(pkg/'MANIFEST.json').read_bytes();assert sha(data)==MANIFEST
        manifest=json.loads(data)
        assert {p.relative_to(pkg).as_posix() for p in pkg.rglob('*') if p.is_file()}==set(manifest['files'])|{'MANIFEST.json'}
        for name,digest in manifest['files'].items():assert sha((pkg/name).read_bytes())==digest
        spec=importlib.util.spec_from_file_location('packed_central_bands',pkg/'verify.py')
        module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
        assert module.DIRECTORY==pkg
        print(start,'Full relocated verifier started',flush=True)
        with patch.object(base,'certify',observe):
            result=module.verify(ex,profiles)
        assert base.MULTIPLIER==2**22 and base.certify is audited
    assert counts=={2**22:128,2**30:87},counts
    assert maxima[2**22]==F(88400540873249,140737488355328)
    assert maxima[2**30]==F(22630553739727193,36028797018963968)
    assert max(maxima.values())==F(result['bands']['central']['largest_numeric'])
    assert F(result['target'])==F(201,320) and result['bands']['central']['leaf_count']==602
    out=dict(start_utc=start,end_utc=stamp(),exit_code=0,full_relocated_replay=True,
             source_pin=PIN,checked_native_files=len(paths),profile_sha256=PROFILES,component_manifest_sha=MANIFEST,
             observed_native_calls={str(k):counts[k] for k in sorted(counts)},
             observed_numerical_maxima={str(k):str(maxima[k]) for k in sorted(maxima)},result=result)
    target=HERE/'relocated_receipt.json';pending=target.with_suffix('.partial')
    pending.write_text(json.dumps(out,indent=2,sort_keys=True)+'\n');pending.replace(target)
    print('COMPLETE',json.dumps(out,sort_keys=True),flush=True)

if __name__=='__main__':
    arg=argparse.ArgumentParser();arg.add_argument('--work',type=Path,required=True)
    run(arg.parse_args().work.resolve())
