from hashlib import sha256
from pathlib import Path
from zipfile import ZipFile,ZipInfo,ZIP_DEFLATED
import json,sys
here=Path(__file__).resolve().parent;work=Path(sys.argv[1]).resolve()
r=json.loads((work/'result.json').read_bytes())
assert r['cutoff']=='4921/1524' and r['surviving_physical_orientations']==0
objects={'verify.py':(here/'verify.py').read_bytes(),'high.tex':(here/'high.tex').read_bytes(),'result.json':(work/'result.json').read_bytes()}
for name,digest in r['hashes'].items():
    data=(work/name).read_bytes();assert sha256(data).hexdigest()==digest;objects[name]=data
with ZipFile(here/'high-census.zip','w',ZIP_DEFLATED) as out:
    for n,b in sorted(objects.items()):
        z=ZipInfo(n,date_time=(2026,12,1,0,0,0));z.compress_type=ZIP_DEFLATED;out.writestr(z,b)
with ZipFile(here/'high-census.zip') as test:
    assert test.testzip() is None and {n:test.read(n) for n in test.namelist()}==objects
(here/'verified.json').write_bytes(objects['result.json'])
print('archive',sha256((here/'high-census.zip').read_bytes()).hexdigest(),'receipt',sha256(objects['result.json']).hexdigest())
