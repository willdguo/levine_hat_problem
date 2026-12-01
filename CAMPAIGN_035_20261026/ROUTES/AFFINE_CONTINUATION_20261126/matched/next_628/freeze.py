"""Select, export or exactly replay a closed cover at the strict 157/250 target."""
import argparse
from collections import Counter
from fractions import Fraction as F
import fcntl,gzip,hashlib,json
from pathlib import Path
import model as m
from scan import atomic, DOMAIN
from repair import build,read,source_proof

HERE=m.HERE
PAYLOAD=HERE/'central_157_250.json.gz'

def hbytes(x):return hashlib.sha256(x).hexdigest()
def jbytes(x):return json.dumps(x,separators=(',',':'),sort_keys=True).encode()

def select(records):
    x0,x1,p0,p1=DOMAIN
    grids=({x0,x1},{p0,p1});rects=[]
    for rec in records:
        l,r,p,q=m.decode(rec['box']);l,r=max(x0,l),min(x1,r);p,q=max(p0,p),min(p1,q)
        assert l<r and p<q
        grids[0].update((l,r));grids[1].update((p,q));rects.append((l,r,p,q))
    x,t=map(sorted,grids);ix={z:i for i,z in enumerate(x)};it={z:i for i,z in enumerate(t)}
    nums=len(t)-1
    masks=[]
    for l,r,p,q in rects:
        cell=((1<<(it[q]-it[p]))-1)<<it[p]
        masks.append(sum(cell<<(i*nums) for i in range(ix[l],ix[r])))
    uncovered=(1<<((len(x)-1)*nums))-1;chosen=[]
    while uncovered:
        best=None
        for i,(rec,mask) in enumerate(zip(records,masks)):
            gain=(mask&uncovered).bit_count()
            if not gain:continue
            # Select analytic strips before matrix reconstructions whenever possible.
            order=(rec['method'] in ('paid','thin'),gain,rec['method']=='archive',-i)
            if best is None or order>best[0]:best=order,i
        assert best is not None,'At least one open atomic rectangle'
        i=best[1];chosen.append(i);uncovered&=~masks[i]
    assert not m.missing(DOMAIN,[rects[i] for i in chosen])
    return [records[i] for i in chosen]

def freeze(work):
    identity=m.initialize(work)
    candidates=[]
    for source in ('scan','repairs'):
        for f in sorted((HERE/source).glob('*.json')):
            h=read(f)
            if not h['accepted']:continue
            assert h['source']==identity and F(h['upper'])<=m.TARGET
            candidates.append(h)
    assert candidates
    picked=select(candidates)
    parts=[];lookup={};rows=[]
    for h in picked:
        rec={k:h[k] for k in ('box','method','upper')}
        if h['method'] not in ('paid','thin'):
            rec.update(mode=h['mode'],width=h['width'],bits=h['bits'])
            if 'dual_sha' in h:
                raw=(HERE/'duals'/(h['dual_sha']+'.json.gz')).read_bytes()
                assert hbytes(raw)==h['dual_sha'];cert=json.loads(gzip.decompress(raw))
                rec.update(source_proof(h['method']))
            else:
                orig=m.leaves[h['donor']]
                assert orig['box']==rec['box'] and m.param(orig)[0]==h['mode'] and str(m.param(orig)[1])==str(h['width'])
                cert=m.donor(orig)
            ids=[]
            for part in cert:
                key=tuple(tuple(x) for x in part)
                if key not in lookup:lookup[key]=len(parts);parts.append(part)
                ids.append(lookup[key])
            rec['dual']=ids
        rows.append(rec)
    payload=dict(inputs=identity,target=str(m.TARGET),domain=m.encoded(DOMAIN),leaves=rows,parts=parts)
    raw=gzip.compress(jbytes(payload),mtime=0);PAYLOAD.write_bytes(raw)
    print('Frozen',len(rows),'records',hbytes(raw),flush=True)

def replay(work):
    identity=m.initialize(work)
    raw=PAYLOAD.read_bytes();obj=json.loads(gzip.decompress(raw))
    assert obj['inputs']==identity and F(obj['target'])==m.TARGET
    assert m.decode(obj['domain'])==DOMAIN
    rows=obj['leaves'];parts=obj['parts']
    assert not m.missing(DOMAIN,[m.decode(h['box']) for h in rows])
    order=sorted(rows,key=lambda h:(h['method'] not in ('paid','thin'),h['box'][:2],h.get('mode',0),h.get('width',''),F(h['box'][2])))
    for i,h in enumerate(order):
        box=m.decode(h['box']);method=h['method']
        if method in ('paid','thin'):
            u,kind=m.analytic(box);assert kind==method
        else:
            assert h['bits'] in (22,30,32,40)
            if method not in ('archive','matched','kernel','raw-grid','oriented'):
                assert all(h.get(k)==v for k,v in source_proof(method).items())
            mat=build(box,method,h['mode'],h['width'])
            assert all(type(j) is int and 0<=j<len(parts) for j in h['dual'])
            c=[parts[j] for j in h['dual']]
            assert all(type(k) is int and k>=0 and type(v) is int for part in c for k,v in part)
            u=m.price(mat,c,h['bits'])
        assert u==F(h['upper']) and u<=m.TARGET,(h['box'],method,u)
        if (i+1)%25==0:print(i+1,'/',len(order),flush=True)
    result=dict(inputs=identity,target=str(m.TARGET),probability=str((5+m.TARGET)/16),covered=True,leaves=len(rows),
                upper=str(max(F(h['upper']) for h in rows)),methods=Counter(h['method'] for h in rows),
                payload_sha=hbytes(raw),verifier_sha=m.sha(Path(__file__)),repair_builder_sha=m.sha(HERE/'repair.py'))
    atomic(HERE/'verified.json',result);print(result,flush=True)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('stage',choices=('freeze','replay'));ap.add_argument('--work',type=Path,required=True);opt=ap.parse_args()
    with (HERE/'worker.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        (freeze if opt.stage=='freeze' else replay)(opt.work)
