"""Proof-only subcover replay. This process performs no numerical discovery."""
import argparse
from collections import Counter, defaultdict
from fractions import Fraction as F
import gzip, json, sys
from pathlib import Path

sys.dont_write_bytecode = True
HERE = Path(__file__).resolve().parent
RICH = HERE.parents[1]/'wings'/'stronger'/'rich'
sys.path.insert(0,str(RICH))
import model as M

DELEGATE='52fe0c8cd8670ddc2cf8fd6536abe9fd72b22a4966e2ecad099c8f1d5ecda984'

def audit(work):
    assert __debug__
    contracted=(HERE/'ASSIGNMENT.json').read_bytes()
    assert M.common.sha(contracted)==DELEGATE
    assert (RICH/'sparse-delegated.json').read_bytes()==contracted
    scope=json.loads(contracted)
    assert M.common.sha((RICH/'model.py').read_bytes())==scope['model_sha256']
    M.setup(work)
    identity=M.common.sha(M.common.jsonbytes(M.identity))
    keys=scope['keys']
    assert len(keys)==len(set(keys))==38
    local=defaultdict(list);ext=defaultdict(list)
    for path in (HERE/'receipts').glob('*.json'):
        h=json.loads(path.read_bytes());k=h['key']
        assert h['identity']==identity and k in keys
        l,r,p,q=h['l'],h['r'],F(h['p']),F(h['q'])
        ol,orr,op,oq=M.bounds[k]
        assert ol<=l<r<=orr and op<=p<q<=oq and F(h['upper'])<=M.T
        local[k].append((l,r,p,q,(path,h)))
    existing_analytic=[]
    old=M.old_receipts();new=M.rich_receipts()
    for k in keys:
        for l,r,p,q in scope['uncovered_at_delegation'][k]:
            assert not M.missing(l,r,F(p),F(q),local[k]),('missing delegated box',k)
        # The only pre-existing parts in the 38 assigned originals are two
        # analytic thinner rectangles. Check the scalar theorem independently.
        for l,r,p,q,kind,name,h in old[k]+new[k]:
            eg=M.common.sha((M.OLD/name if kind=='old' else M.DATA/name).read_bytes())
            if h.get('method') in ('thin','paid'):
                upper,method=M.analytic(l,p,q);assert method==h['method'] and upper==F(h['upper'])<=M.T
                ext[k].append((l,r,p,q));existing_analytic.append(dict(key=k,l=l,r=r,p=str(p),q=str(q),method=method,upper=str(upper),source=kind,file=name,sha256=eg))
        assert not M.missing(*M.bounds[k],local[k]+ext[k]),('missing original box',k)
    ordered=sorted((entry for k in keys for entry in local[k]),key=lambda z:(z[0],z[1],z[4][1]['mode'],z[4][1]['width'],z[2],z[3]))
    manifests=[]
    for i,(l,r,p,q,(path,row)) in enumerate(ordered):
        if row['method']=='rich':
            mat=M.make(row['key'],l,r,p,q,row['mode'],row['width'])
            data=(path.parent/row['dual']).read_bytes()
            assert M.common.sha(data)==row['dual_sha']
            bound=M.base.certify(mat,json.loads(gzip.decompress(data)))
        else:
            bound,method=M.analytic(l,p,q);assert method==row['method']
        assert bound==F(row['upper'])<=M.T
        h=dict(row,source_receipt=str(path.relative_to(HERE)),receipt_sha256=M.common.sha(path.read_bytes()))
        if row.get('dual'):h['dual_relative']='receipts/'+row['dual']
        manifests.append(h)
        if i%25==0:print('Verified',i+1,'of',len(ordered),'local leaves',flush=True)
    result=dict(pin=M.common.PIN,target=str(M.T),model_identity=identity,model=M.identity,
                delegation=DELEGATE,keys=keys,originals={k:[l,r,str(p),str(q)] for k,(l,r,p,q) in M.bounds.items() if k in keys},
                local_count=len(manifests),local_methods=dict(Counter(h['method'] for h in manifests)),
                leaves=manifests,existing_analytic=existing_analytic,geometry=True,fresh_replay=True,
                highest=str(max(F(h['upper']) for h in manifests+existing_analytic)),
                verifier_sha256=M.common.sha(Path(__file__).read_bytes()))
    M.common.atomic(HERE/'complete.json',M.common.jsonbytes(result))
    print('VERIFIED',len(keys),len(manifests),len(existing_analytic),result['highest'],flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--work',required=True,type=Path);audit(ap.parse_args().work)
