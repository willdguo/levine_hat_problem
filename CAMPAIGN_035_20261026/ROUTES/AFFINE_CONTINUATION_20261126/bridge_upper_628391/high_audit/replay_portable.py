"""Run the portable component in an otherwise empty directory in a fresh process."""
import argparse
from datetime import datetime,timezone
from fractions import Fraction as F
from hashlib import sha256
import importlib.util
import json
import os
from pathlib import Path
import pickle
import shutil
import subprocess
import sys
import tempfile

HERE=Path(__file__).resolve().parent
PKG=HERE.parent/'high_bands'
PIN='51b697fce5d26401c8dc0ab347434a75cc94a484'
REL='research_checkpoints/levine_v2/affine_20261119/sources_by_packet/Levine_affine_upper_bound_v1/experiments'
PROFILE='912d620962ce1577b918e0290ecdd1821c1b7fca708e3f28910c176c2e90d689'
MANIFEST='78f30c489fb02e2cae43a95374479228afa032d94ed76bd364bf9c1da5d17420'
def sha(b):return sha256(b).hexdigest()

def run(work):
    if not __debug__:raise RuntimeError('Use assertions')
    for name in ('OMP_NUM_THREADS','OPENBLAS_NUM_THREADS','VECLIB_MAXIMUM_THREADS','HIGHS_THREADS'):os.environ[name]='1'
    sys.dont_write_bytecode=True
    repo=subprocess.check_output(['git','rev-parse','--show-toplevel'],cwd=HERE,text=True).strip()
    entries=subprocess.check_output(['git','-C',repo,'ls-tree','-r',PIN,'--',REL],text=True)
    ex=(work/'tree'/REL).resolve();files=set()
    import hashlib
    for line in entries.splitlines():
        prefix,rel=line.split('\t',1);p=work/'tree'/rel;data=p.read_bytes()
        assert hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest()==prefix.split()[-1]
        files.add(p.resolve())
    assert files=={p for p in ex.rglob('*') if p.is_file() and '__pycache__' not in p.parts}
    sys.path.insert(0,str(ex));b=(work/'profiles.pkl').read_bytes();assert sha(b)==PROFILE;profiles=pickle.loads(b)
    with tempfile.TemporaryDirectory(prefix='levine-portable-high-independent-') as tmp:
        isolated=Path(tmp).resolve();pkg=isolated/'unpacked'/'high_bands'
        shutil.copytree(PKG,pkg);os.chdir(isolated)
        manifest=(pkg/'MANIFEST.json').read_bytes();assert sha(manifest)==MANIFEST
        records=json.loads(manifest)['files']
        for name,h in records.items():assert sha((pkg/name).read_bytes())==h
        assert {p.relative_to(pkg).as_posix() for p in pkg.rglob('*') if p.is_file()}=={'MANIFEST.json',*records}
        spec=importlib.util.spec_from_file_location('packed_high_bands',pkg/'verify.py')
        module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module)
        assert module.DIRECTORY==pkg and callable(module.verify)
        start=datetime.now(timezone.utc).isoformat(timespec='seconds')
        print(start,'Starting moved-copy proof-only verification',flush=True)
        out=module.verify(ex,profiles)
        assert out['leaf_count']==331 and F(out['max_upper'])==F(44219039481705,70368744177664)
        assert F(out['target'])==F(628391,1000000) and F(out['pricing_premise'])==F(201,320)
        result=dict(start=start,end=datetime.now(timezone.utc).isoformat(timespec='seconds'),package_sha256=MANIFEST,
                    profile_sha256=PROFILE,native_git=PIN,verified_source_blobs=len(files),moved_copy=True,discovery=False,
                    output=out)
        dest=HERE/'portable_verified.json';temp=dest.with_suffix('.new')
        temp.write_text(json.dumps(result,sort_keys=True,indent=2)+'\n');temp.replace(dest)
        print('Moved proof passed',out,flush=True)

if __name__=='__main__':
    parser=argparse.ArgumentParser();parser.add_argument('--work',type=Path,required=True)
    run(parser.parse_args().work.resolve())
