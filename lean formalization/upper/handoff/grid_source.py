"""Reassemble the selected rank-six source after checking every pinned part."""
from hashlib import sha256
from pathlib import Path
import re,sys

def checked_parts(folder,batch,chart):
    if not re.fullmatch('[a-z0-9]+',batch) or not re.fullmatch('[0-9]+',chart):
        raise ValueError('Bad grid input label')
    base=f'grid/StarBatch6_{chart}.part'
    wanted=[]
    for line in (folder/f'ci_{batch}.sha256').read_text().splitlines():
        m=re.fullmatch(r'([a-f0-9]{64})  handoff/(grid/StarBatch6_[0-9]+\.part[0-9]{2})',line)
        if not m:raise ValueError('Unexpected checksum entry')
        if m[2].startswith(base):
            if m[2]!=base+f'{len(wanted):02}':
                raise ValueError('Input fragments are reordered or incomplete')
            wanted.append((folder/m[2],m[1]))
    if not wanted or sorted(folder.glob(base+'*'))!=[p for p,_ in wanted]:
        raise ValueError('Wrong set of chart input files')
    return wanted

def assemble(folder,batch,chart,out):
    for p,expected in checked_parts(folder,batch,chart):
        hashpart=sha256()
        with p.open('rb') as stream:
            while chunk:=stream.read(1<<20):
                out.write(chunk)
                hashpart.update(chunk)
        if hashpart.hexdigest()!=expected:
            raise ValueError('Changed chart input '+str(p))

if __name__=='__main__':
    label,key,output=sys.argv[1:]
    with Path(output).open('xb') as f:
        assemble(Path('handoff'),label,key,f)
