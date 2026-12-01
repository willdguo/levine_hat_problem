"""Integer reprice for the seven-hat normal-specific exclusions, with no optimizer."""
from fractions import Fraction as F
from itertools import product
from hashlib import sha256
from pathlib import Path
import json,sys
sys.dont_write_bytecode=True
D=Path(__file__).resolve().parent
record='0 400 64 26214 22713 8385 266 20 5376 2560'
target=F(16,5)
def parity(i,j):return (i&j).bit_count()%2
def verify(z):
    assert z['record']==record
    stars=list(map(int,record.split()[3:]));n=7;assert len(stars)==n
    edges=[tuple(i for i,k in enumerate(stars) if k>>j&1) for j in range(15)]
    a=z['normal'];q=z['normal_weights'];assert a in range(1,16) and len(q)==15 and all(type(k) is int and (k>=0 or j+1==a) for j,k in enumerate(q))
    price=z['anchors'];den=sum(q)+sum(h['weight'] for h in price);assert den>0
    tab=[[0]*16 for _ in range(n)]
    def add(i,j,m,v):
        assert i in range(7) and j in range(7) and 0<=m<65536 and type(v) is int
        for k in range(16):
            b=(1-2*(m>>k&1))*v;tab[i][k]+=b;tab[j][k]-=b
    def mask(i):return sum(parity(i,r)<<r for r in range(16))
    gain=sum(h['weight'] for h in price);credit=F(0)
    for j,(u,v) in enumerate(edges,1):add(u,v,mask(j),gain+sum(x*parity(i,j) for i,x in enumerate(q,1)))
    for h in price:
        m=[0];w=h['weight'];assert w>=0 and 0<=h.get('free',0)<=3 and len(h['basis'])==3-h.get('free',0)
        for k in h['basis']:
            assert type(k) is int and k in range(65536);m.extend([v^k for v in m])
        credit+=w*(8-len(m))*F(2,5)
        for m1,(i,j) in zip(m[1:],h['pairs'],strict=True):add(i,j,m1,-w)
    for j,i,k,w in z['extremizers']:
        assert 0<=j<15 and w>=0 and (edges[j][0]==i or edges[j][1]==k)
        add(i,k,mask(j+1),2*w)
    avg=sum(max(sum(v*row[r] for v,row in zip(sign,tab)) for r in range(16)) for sign in product((-1,1),repeat=7))
    result=F(avg,256*den)-credit/den
    assert result==F(z['upper'])<=target
    return result
def main():
    paths=sorted(D.glob('excluded-*.json'));out={}
    for f in paths:
        h=json.loads(f.read_bytes());assert f.name==f"excluded-{h['normal']}.json"
        out[h['normal']]=[str(verify(h)),sha256(f.read_bytes()).hexdigest()]
    assert set(out)=={2,3,4,10,11,13,15}
    data=(json.dumps(out,sort_keys=True,indent=2)+'\n').encode()
    (D/'verified.json').write_bytes(data);print(sha256(data).hexdigest(),out.keys())
if __name__=='__main__':main()
