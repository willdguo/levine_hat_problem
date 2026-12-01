"""Reconstruct sparse support profiles from the pinned Git tree and replay a closed cover."""
import argparse
from hashlib import sha256
import json
import os
from pathlib import Path
import subprocess
import sys
import tarfile
import tempfile

PIN='51b697fce5d26401c8dc0ab347434a75cc94a484'
CHECKPOINT='research_checkpoints/levine_v2/affine_20261119'
MANIFEST='109e299149be35d64968617a02e2919507fc5816ee4d4ceb9f8685d8574754d0'
HERE=Path(__file__).resolve().parent


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('certificate',type=Path)
    ap.add_argument('--repo',type=Path,default=Path.cwd())
    args=ap.parse_args()
    if not __debug__:
        raise RuntimeError('Assertions must be enabled.')
    record=json.loads(args.certificate.read_bytes())
    assert record['source']==PIN and record['target']=='5/8' and record['stats']['open']==0
    with tempfile.TemporaryDirectory(prefix='levine-sparse625-') as tmp:
        with tempfile.TemporaryFile() as buffer:
            subprocess.run(['git','-C',str(args.repo),'archive',PIN,CHECKPOINT],stdout=buffer,check=True)
            buffer.seek(0)
            with tarfile.open(fileobj=buffer) as tar:
                tar.extractall(tmp,filter='data')
        root=Path(tmp)/CHECKPOINT
        manifest=(root/'SHA256SUMS.json').read_bytes()
        assert sha256(manifest).hexdigest()==MANIFEST
        for name,digest in json.loads(manifest).items():
            assert sha256((root/name).read_bytes()).hexdigest()==digest
        experiments=root/'sources_by_packet/Levine_affine_upper_bound_v1/experiments'
        command=[sys.executable,'-B',str(HERE/'compare.py'),str(experiments),str(args.certificate),
                 '--slab',*map(str,record['slab'])]
        if record.get('rooted'):command.append('--rooted')
        if record.get('affine_cost'):command.append('--affine-cost')
        if record.get('narrow'):command.append('--narrow')
        output=subprocess.check_output(command,text=True)
        print(output,flush=True)
    receipt=dict(source=PIN,target='5/8',slab=record['slab'],manifest=MANIFEST,
                 certificate_sha256=sha256(args.certificate.read_bytes()).hexdigest(),
                 source_files=len(json.loads(manifest)),replay_output=output.strip(),
                 drivers={name:sha256((HERE/name).read_bytes()).hexdigest()
                          for name in ('replay_pin.py','compare.py','rooted.py')})
    args.certificate.with_suffix('.verified.json').write_text(json.dumps(receipt,indent=2)+'\n')


if __name__=='__main__':
    main()
