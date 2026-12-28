"""Save or restore disjoint, trusted Lean module checkpoints within one CI run.

These archives preserve the exact paths, manifest and object receipts used
by ci_grid. This helper does not certify a chart. The all/verify commands
are still required to check all receipts and import the final theorem.
"""
from pathlib import Path
from hashlib import sha256
import argparse
import json
import re
import subprocess
import tarfile

from ci_grid import digest, rel, require, split


def inventory(folder):
    manifest=folder/'manifest.json'
    jobs=json.loads(manifest.read_text())['jobs']
    mapping=split(jobs,1)
    return {mod: Path('cache')/mapping[mod]/rel(mod,'.olean') for mod in jobs}


def claim(folder,obj):
    file=folder/obj
    receipt=file.with_suffix('.json')
    require(file.is_file() and receipt.is_file(),f'Missing receipt or object in {obj}')
    data=json.loads(receipt.read_text())
    require(re.fullmatch('[0-9a-f]{64}',data['input']) and data['output']==digest(file),
            f'Object does not match its receipt: {obj}')
    return digest(receipt)


def prior(folder):
    p=folder/'prior.json'
    return json.loads(p.read_text()) if p.is_file() else {}


def restore(folder,archive):
    objects=inventory(folder)
    original=prior(folder)
    received={}
    manifest=folder/'manifest.json'
    allowed={'.lake/grid/manifest.json':Path('manifest.json')}
    for mod,obj in objects.items():
        if mod in original:
            continue
        for location in [obj,obj.with_suffix('.json')]:
            allowed['.lake/grid/'+str(location)]=location
    seen=set()
    with subprocess.Popen(['zstd','-q','-dc',str(archive)],stdout=subprocess.PIPE) as stream:
        try:
            with tarfile.open(fileobj=stream.stdout,mode='r|') as tar:
                for member in tar:
                    require(member.isfile() and member.name in allowed,
                            'Unexpected checkpoint member '+member.name)
                    output=allowed[member.name]
                    require(output not in seen,'Duplicate checkpoint member '+member.name)
                    seen.add(output)
                    file=tar.extractfile(member)
                    if output.name=='manifest.json':
                        require(manifest.read_bytes()==file.read(),'Checkpoint from a different manifest')
                        continue
                    path=folder/output
                    path.parent.mkdir(parents=True,exist_ok=True)
                    with path.open('xb') as dest:
                        while data:=file.read(1<<20):
                            dest.write(data)
            # Consume any padding so zstd closes normally.
            while stream.stdout.read(1<<20):
                pass
        finally:
            stream.stdout.close()
        require(stream.wait()==0,'Incomplete checkpoint stream')
    require(Path('manifest.json') in seen,'Missing manifest')
    for mod,obj in objects.items():
        if obj in seen or obj.with_suffix('.json') in seen:
            received[mod]=claim(folder,obj)
    require(received and 2*len(received)+1==len(seen),'Incomplete checkpoint')
    (folder/'prior.json').write_text(json.dumps({**original,**received},sort_keys=True)+'\n')
    print(f'Restored {len(received)} modules, total {len(original)+len(received)}',flush=True)


def pack(folder,archive,dense=False):
    previous=prior(folder)
    objects=inventory(folder)
    require(set(previous)<=set(objects),'Changed manifest')
    files=[Path('manifest.json')]
    for m,obj in objects.items():
        if m in previous:
            require(claim(folder,obj)==previous[m],'Changed prior receipt '+m)
        elif (folder/obj.with_suffix('.json')).is_file():
            claim(folder,obj)
            files.extend([obj,obj.with_suffix('.json')])
    require(len(files)>1,'No additional closed modules to save')
    compression=['-T1','-15','--long=27'] if dense else ['-T2','-10']
    with subprocess.Popen(['zstd','-q','-f',*compression,'-o',str(archive)],stdin=subprocess.PIPE) as stream:
        try:
            with tarfile.open(fileobj=stream.stdin,mode='w|',format=tarfile.GNU_FORMAT) as tar:
                for f in files:
                    tar.add(folder/f,arcname='.lake/grid/'+str(f),recursive=False)
        finally:
            stream.stdin.close()
        require(stream.wait()==0,'Checkpoint compression failed')
    size=archive.stat().st_size
    print(f'Packed {len(files)//2} new modules in {size} bytes, skipped {len(previous)} prior modules.',flush=True)
    require(size<250000000,'Checkpoint exceeds the 250 MB per-window budget')


def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('mode',choices=['pack','restore'])
    parser.add_argument('--folder',type=Path,default=Path('.lake/grid'))
    parser.add_argument('--archive',type=Path,default=Path('.lake/grid.tar.zst'))
    parser.add_argument('--dense',action='store_true',help='compress a staging window with a larger dictionary')
    args=parser.parse_args()
    if args.mode=='pack':
        pack(args.folder,args.archive,args.dense)
    else:
        restore(args.folder,args.archive)


if __name__=='__main__':
    main()
