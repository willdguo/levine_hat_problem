"""Export a direct index of the verified delegated rectangle and every integer dual."""
from fractions import Fraction as F
from pathlib import Path
import gzip,json
import run as pro

HERE=Path(__file__).resolve().parent
f=HERE/'verified.json';check=json.loads(f.read_bytes());assert check['closed']
assert check['cover_sha']==pro.state.proof.sha((HERE/'complete.json').read_bytes())
completion=json.loads((HERE/'complete.json').read_bytes())
selected=[]
for name,sha in completion['receipts']:
    path=HERE/'receipts'/name;data=path.read_bytes();assert pro.state.proof.sha(data)==sha
    row=json.loads(data);assert row['inputs']==check['inputs'] and row['passed'] and F(row['upper'])<=pro.T
    dual=HERE/'duals'/(row['dual_sha']+'.json.gz');assert pro.state.proof.sha(dual.read_bytes())==row['dual_sha']
    alternate=HERE/'standard-alternatives'/(row['dual_sha']+'.json')
    if alternate.exists():
        alt=json.loads(alternate.read_bytes());assert alt['old']==row['dual_sha'] and F(alt['upper'])<=pro.T
        row=dict(row,upper=alt['upper'],bits=alt['bits'],dual_sha=alt['dual_sha'])
        dual=HERE/'duals'/(row['dual_sha']+'.json.gz')
        assert pro.state.proof.sha(dual.read_bytes())==row['dual_sha']
    l,r,p,q=row['box']
    selected.append(dict(index=row['index'],key=row['key'],l=l,r=r,p=p,q=q,mode=row['mode'],width=row['width'],
                         method=row['kind'],upper=row['upper'],denominator=2**row['bits'],
                         dual_sha=row['dual_sha'],dual=str(dual.relative_to(HERE)),receipt=str(path.relative_to(HERE)),
                         receipt_sha=sha))
assert len(selected)==check['count']
out=dict(target=str(pro.T),domains=[pro.state.encode_box(x) for x in pro.DOMAINS],source=pro.DELEGATE,inputs=check['inputs'],
         verified_sha=pro.state.proof.sha(f.read_bytes()),upper=str(max(F(x['upper']) for x in selected)),leaves=selected)
dest=HERE/'wings_import.json';pro.state.proof.atomic(dest,pro.state.proof.jsonbytes(out))
print('Export',len(selected),out['upper'],pro.state.proof.sha(dest.read_bytes()))
