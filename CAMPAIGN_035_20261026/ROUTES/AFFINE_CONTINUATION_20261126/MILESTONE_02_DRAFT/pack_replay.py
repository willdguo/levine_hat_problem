"""Produce a deterministic distribution including proof inputs, not discovery."""
from pathlib import Path
from io import BytesIO
from zipfile import ZipFile, ZipInfo, ZIP_DEFLATED
from hashlib import sha256
import json, sys
here=Path(__file__).resolve().parent
root=here/'replay'
items={}
def add(name, data):
    assert name not in items and not name.startswith('/') and '..' not in Path(name).parts
    items[name]=data
def disk(name): add(name,(root/name).read_bytes())
disk('verify_bound.py')
m=json.loads((root/'central_bands/MANIFEST.json').read_text())
for name,digest in m['files'].items():
    key='central_bands/'+name
    data=(root/key).read_bytes()
    assert sha256(data).hexdigest()==digest,(name,digest)
    add(key,data)
disk('central_bands/MANIFEST.json')
for fn in ['verify.py','__init__.py','certificates.zip','count_rows.py',
           'density_rows.py','lex_rows.py','matched_rows.py']:
    disk('upper_bands/'+fn)
assert sha256(items['upper_bands/certificates.zip']).hexdigest()=='28322689471b0830ab602cc9b2d1193692e24a95e040605bc88734c267256e60'
far=(root/'far_bands.zip').read_bytes()
assert sha256(far).hexdigest()=='e116e8ca4c7de2031180d465a181890df648e1416f722d6572d6e4eebfcc47c3'
with ZipFile(BytesIO(far)) as z:
    for key in z.namelist():
        data=z.read(key);assert (root/key).read_bytes()==data;add(key,data)
for fn in ['middle_cf.py','large_stoploss.py','marked_middle.py','sharp_marked_large.py']:
    add('scalar/'+fn,(here.parent/'orientation/scalar'/fn).read_bytes())
manifest={k:sha256(data).hexdigest() for k,data in sorted(items.items())}
add('SHA256SUMS.json',(json.dumps(manifest,indent=2)+'\n').encode())
out=Path(sys.argv[1]);out.parent.mkdir(parents=True,exist_ok=True)
with ZipFile(out,'w',compression=ZIP_DEFLATED,compresslevel=9) as z:
    for k,data in sorted(items.items()):
        header=ZipInfo(k,(2026,11,26,0,0,0))
        header.create_system=3
        header.external_attr=0o100644<<16
        z.writestr(header,data,compress_type=ZIP_DEFLATED,compresslevel=9)
print(len(items),'files;',out.stat().st_size,'bytes;',sha256(out.read_bytes()).hexdigest())
