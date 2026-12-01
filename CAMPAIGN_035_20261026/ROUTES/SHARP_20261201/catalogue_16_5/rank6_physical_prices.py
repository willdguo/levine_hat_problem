"""Exact direct exterior weights on all recovered positive physical graphs."""
from fractions import Fraction as F
from pathlib import Path
from hashlib import sha256
import argparse,gzip,json
import numpy as np
import classify
v=classify.verify_boundary
CH=np.array(v.CHARS,dtype=np.int16);EXT=(CH[1:]<0).astype(np.int16)

def table(row):
    edges,n=v.physical(row);x=np.arange(1<<(n-1))[:,None];e=np.array(edges,dtype=int)
    z=(((x>>e[:,0])&1)-((x>>e[:,1])&1)).astype(np.int16)
    return (z[:,None,:]*CH[None,:,:])@EXT.T

def search(row,old=None):
    t=table(row);size=t.shape[0]
    def test(weights):
        w=np.asarray(weights,dtype=np.int32)
        assert w.shape==(15,) and np.all(w>=0) and 0<w.sum()<=70000
        vals=t@w;total=int(np.ptp(vals,axis=1).sum());bound=F(total,2*size*int(w.sum()))
        return bound
    if old is not None:return test(old['weights'])
    best=None
    single=np.ptp(t,axis=1).sum(axis=0)
    def answer(w):
        u=test(w);return dict(weights=list(map(int,w)),bound=str(u))
    j=int(np.argmin(single))
    if 5*single[j]<=32*size:
        w=np.zeros(15,dtype=int);w[j]=1;return answer(w)
    w=np.ones(15)/15;ids=np.arange(size)
    for k in range(50):
        norms=np.rint(w*4096).astype(np.int32);vals=t@norms
        gap=int(np.ptp(vals,axis=1).sum());u=F(gap,2*size*int(norms.sum()))
        if best is None or u<best[0]:best=(u,norms.copy())
        if u<=F(16,5):return answer(norms)
        g=(t[ids,np.argmax(vals,axis=1)]-t[ids,np.argmin(vals,axis=1)]).mean(axis=0)/2
        w*=np.exp(-4.*g/np.sqrt(1+k/3));w/=w.sum()
    return answer(best[1])
def run(d,partial=False):
    f=d/('recovered.partial' if partial else 'recovered.data');raw=f.read_bytes()
    if not raw.endswith(b'\n'):raw=raw[:raw.rfind(b'\n')+1]
    if not partial:assert sha256(raw).hexdigest()==json.loads((d/'recovery.json').read_bytes())['sha256']
    rows=raw.decode().splitlines();out=d.parent.parent/'rank6-physical-prices';out.mkdir(exist_ok=True)
    data=[]
    for r in rows:
        key=sha256(r.encode()).hexdigest();file=out/(key+'.json')
        if file.exists():
            h=json.loads(file.read_bytes());assert h['record']==r
        else:
            result=search(r);h=dict(record=r,**result);classify.put(file,(json.dumps(h,separators=(',',':'))+'\n').encode())
        data.append(h)
    pending=[h for h in data if F(h['bound'])>F(16,5)]
    if not partial:
        for h in data:assert search(h['record'],h)==F(h['bound'])
        j=dict(pin=classify.native.PIN,source_sha=sha256(raw).hexdigest(),count=len(rows),pending=pending,unique=len(set(rows)))
        classify.put(d/'physical-price-index.json',(json.dumps(j,indent=2)+'\n').encode())
    print('direct',len(rows),'pending',len(pending),flush=True)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('shard',type=Path);p.add_argument('--partial',action='store_true');a=p.parse_args();run(a.shard,a.partial)
