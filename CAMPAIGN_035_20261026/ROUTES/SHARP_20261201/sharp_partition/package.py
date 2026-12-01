"""Freeze proof-only roster, point prices and the cross-family pair index."""
from pathlib import Path
import json,gzip,hashlib
here=Path(__file__).resolve().parent
root=here.parent
out=root/'RELEASE_SHARP_BUILD/contributions/root/partition'
p=json.loads((here/'partition.json').read_bytes())
rows=[[k,z['raw'],z['row']] for k,z in sorted(p['classes'].items())]
prices=[]
for path in (root/'low_anchor/certificates.json',root/'rank6_anchor/certificates.json'):
    prices+=json.loads(path.read_bytes())['rows']
compat=json.loads((root/'extra7/compatibility.json').read_bytes());key='3-48-776-6613-12296-19584-26214-273'
comp=[[z['base'],z['other'],z['normal'],z['all'],z['remaining']] for z in compat if z['other']!=key]
assert len(comp)==131 and all(z[-1]==0 for z in comp)
book=dict(pin=p['pin'],records=rows,point_prices=prices,other_pair_index=comp)
bits=gzip.compress((json.dumps(book,separators=(',',':'),sort_keys=True)+'\n').encode(),mtime=0)
(out/'classes.json.gz').write_bytes(bits)
print('packet',hashlib.sha256(bits).hexdigest(),'roster',hashlib.sha256((json.dumps(rows,separators=(',',':'))+'\n').encode()).hexdigest())
