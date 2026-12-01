"""Build the strictly lower-target portable verifier after freezing its payload."""
from collections import Counter
from fractions import Fraction as F
from pathlib import Path
import gzip
import hashlib
import json
import re

D=Path(__file__).resolve().parent
out=D/'proof_packet_201_320'
payload=(out/'central_201_320.json.gz').read_bytes()
sha=hashlib.sha256(payload).hexdigest()
obj=json.loads(gzip.decompress(payload))
T=F(201,320)
assert F(obj['target'])==F(obj['ceiling'])==T
counts=dict(Counter(v['method'] for v in obj['leaves']))
modes=set(counts);assert modes<=frozenset(('paid','archive','native','matched','kernel','raw-grid','oriented'))
n=len(obj['leaves'])
s=(D/'intermediate_628391/verify.py').read_text()
s=s.replace("LIMIT = F(628391, 1000000)","LIMIT = TARGET")
s=s.replace('f272cbd2821b157bc56439584d966b0bd9a19295fa110d8418826bf3a2a8364e',sha)
s=s.replace('central_628391.json.gz','central_201_320.json.gz').replace('the intermediate central coefficient','the third central coefficient')
s=re.sub(r'^COUNTS = .+$','COUNTS = '+repr(counts),s,flags=re.M)
s=s.replace('len(parts)==22966 and len(duals)==116',f"len(parts)=={len(obj['parts'])} and len(duals)=={len(obj['duals'])}")
s=s.replace('len(work)==620',f'len(work)=={n}').replace('leaf_count=620',f'leaf_count={n}')
s=s.replace("h['bits']==22","h['bits'] in (22,30)")
s=s.replace("if method in ('paid','archive'):\n            assert idx is None and x is not None\n        else:assert type(idx) is int and 0<=idx<len(duals)",
"""if method=='paid':
            assert idx is None and x is not None
        elif idx is None:
            assert method=='archive' and x is not None and h['bits']==22
        else:
            assert type(idx) is int and 0<=idx<len(duals)""")
s=s.replace('upper,idx,detail,width))','upper,idx,detail,width,h[\\x27bits\\x27]))').replace(r"h[\x27bits\x27]","h['bits']")
s=s.replace('box,k,method,saved,idx,detail,width)','box,k,method,saved,idx,detail,width,bits)')
s=s.replace('box,key,method,saved,idx,detail,width)','box,key,method,saved,idx,detail,width,bits)')
s=s.replace("if method in ('matched','raw-grid','oriented'):","if method in ('matched','kernel','raw-grid','oriented'):")
s=s.replace("if method in ('raw-grid','oriented'):\n                mat=supp['kernel_count_rows']","if method in ('kernel','raw-grid','oriented'):\n                mat=supp['kernel_count_rows']")
s=s.replace("                mat=supp['raw_rooted'].augment(mat,detail,m,n,p,q)","            if method in ('raw-grid','oriented'):\n                mat=supp['raw_rooted'].augment(mat,detail,m,n,p,q)")
s=s.replace("cert=archive[key][1][1] if method=='archive' else [parts[j] for j in duals[idx]]\n            actual=base.certify(mat,cert)",
"""cert=archive[key][1][1] if idx is None else [parts[j] for j in duals[idx]]
            # The residual formula is homogeneous in the dual's common
            # denominator. Matrix coefficients stay on the 2**25 grid.
            saved_multiplier=base.MULTIPLIER
            try:
                base.MULTIPLIER=2**bits
                actual=base.certify(mat,cert)
            finally:
                base.MULTIPLIER=saved_multiplier""")
worst=max(F(h['upper']) for h in obj['leaves'])
s=s.replace('worst==F(44219064191695,70368744177664)',f'worst==F({worst.numerator},{worst.denominator})')
compile(s,'verify.py','exec');(out/'verify.py').write_text(s)
print(n,counts,sha,hashlib.sha256(s.encode()).hexdigest(),worst)
