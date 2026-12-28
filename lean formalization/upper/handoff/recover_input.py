"""Reassemble the selected rank-four, rank-five or rank-six source after checking every pinned part."""
from hashlib import sha256
from pathlib import Path
import re,sys

def checked_parts(folder,batch,rank,chart):
    if not re.fullmatch('[a-z0-9]+',batch) or not re.fullmatch('[0-9]+',chart):
        raise ValueError('Bad grid input label')
    if not re.fullmatch('[456]',rank):
        raise ValueError('Bad rank')
    base=f'grid/StarBatch{rank}_{chart}.part'
    wanted=[]
    for line in (folder/f'ci_{batch}.sha256').read_text().splitlines():
        m=re.fullmatch(r'([a-f0-9]{64})  handoff/(grid/StarBatch[456]_[0-9]+\.part[0-9]{2})',line)
        if not m:raise ValueError('Unexpected checksum entry')
        if m[2].startswith(base):
            if m[2]!=base+f'{len(wanted):02}':
                raise ValueError('Input fragments are reordered or incomplete')
            wanted.append((folder/m[2],m[1]))
    if not wanted or sorted(folder.glob(base+'*'))!=[p for p,_ in wanted]:
        raise ValueError('Wrong set of chart input files')
    return wanted

def assemble(folder,batch,rank,chart,out):
    for p,expected in checked_parts(folder,batch,rank,chart):
        hashpart=sha256()
        with p.open('rb') as stream:
            while chunk:=stream.read(1<<20):
                out.write(chunk)
                hashpart.update(chunk)
        if hashpart.hexdigest()!=expected:
            raise ValueError('Changed chart input '+str(p))

if __name__=='__main__':
    label,rank,key,output=sys.argv[1:]
    with Path(output).open('xb') as f:
        assemble(Path('handoff'),label,rank,key,f)
