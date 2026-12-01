"""Collect separately frozen Fano subcovers; source replay is tracked explicitly."""
from fractions import Fraction as F
from pathlib import Path
import hashlib,json
HERE=Path(__file__).resolve().parent;T=F(201,320)
def sha(x):return hashlib.sha256(x).hexdigest()

def regions():
    out=[]
    for root in (HERE/'fano',HERE/'fano-tiles'):
        if not root.exists():continue
        for tile in sorted(root.iterdir()):
            fp=tile/'inputs.json'
            if not fp.is_file():continue
            ident=json.loads(fp.read_bytes());ih=sha(fp.read_bytes());assert F(ident['target'])==T
            best=None
            if root.name=='fano':
                evidence=[(tile/'result.json',False),(tile/'verified.json',True)]
            else:
                evidence=[(tile/'result.json',False),(tile/'verified.json',True)]+[(x,x.name.startswith('verify-')) for x in (tile/'refinements').glob('*-depth*.json')]
            for rec,verified in evidence:
                if not rec.is_file():continue
                v=json.loads(rec.read_bytes());assert v['inputs']==ih
                if root.name=='fano':
                    bound=F(v['signed_upper']);items=v['branches']
                    for label,ub,h in items:
                        src=tile/(label+'.json');assert sha(src.read_bytes())==h
                        item=json.loads(src.read_bytes());assert item['id']==ih if 'id' in item else item['identity']==ih
                        assert sha((tile/item['dual']).read_bytes())==item['dual_sha'];assert F(item['upper'])==F(ub)
                else:
                    bound=F(v['upper']);items=v['actual_branches']
                    for a,b,u,w,ub,f,h in items:
                        src=tile/f;assert sha(src.read_bytes())==h
                        item=json.loads(src.read_bytes());assert item['id']==ih
                        assert sha((src.parent/item['dual']).read_bytes())==item['dual_sha'];assert F(item['upper'])==F(ub)
                score=max(T,bound);entry=(score,not verified,str(rec.relative_to(HERE)),sha(rec.read_bytes()))
                if best is None or entry<best:best=entry
            if best:
                score,notverified,path,digest=best
                out.append(dict(l=ident['l'],r=ident['r'],p=ident['p'],q=ident['q'],score=str(score),source=path,evidence_sha256=digest,replayed=not notverified))
    return out
if __name__=='__main__':
    records=regions();f=HERE/'fano-geometry.json';f.write_text(json.dumps(records,indent=2)+'\n');print('Fano spatial packets',len(records),'passed',sum(F(h['score'])<=T for h in records))
