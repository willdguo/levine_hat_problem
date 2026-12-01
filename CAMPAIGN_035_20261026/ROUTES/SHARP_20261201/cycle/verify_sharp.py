"""Price the stored integer vectors for the 20 sharp cycle-anchor orbit bounds."""
from hashlib import sha256
from fractions import Fraction as F
from pathlib import Path
import json
from orbit_price import dual
from weighted import PIN
root=Path(__file__).resolve().parent
f=root/'sharp-anchor-prices.json';rows=json.loads(f.read_bytes())
expected=[{1,2,6,7,8,9,10,11,12,14},{2,3,4,5,6,7,8,11,13,15}]
assert len(rows)==20 and all({h['anchor'] for h in rows if h['chart']==j}==a for j,a in enumerate(expected))
for h in rows:assert dual(h['chart'],h['anchor'],F(2,5),h)==h
r=dict(pin=PIN,price_sha256=sha256(f.read_bytes()).hexdigest(),cases=len(rows),maximum=str(max(F(h['max_ray']) for h in rows)),full_catalogue=False)
(root/'verified-sharp-orbits.json').write_text(json.dumps(r,indent=2)+'\n');print(r)
