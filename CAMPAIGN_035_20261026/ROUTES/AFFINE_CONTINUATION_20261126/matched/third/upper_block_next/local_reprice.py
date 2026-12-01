"""Re-price the actual density/Fano-independent near on the final delegated leaf."""
import argparse,fcntl,gzip,json,os,sys
from fractions import Fraction as F
from pathlib import Path
from functools import partial
import run as R

HERE=Path(__file__).resolve().parent;I=328;T=R.T
TOOL=R.ROUTE/'far/middle_stronger'
MASTER='36408931727fd921ed49e175d69a557b731f7920c600ce2637a701af8fc59ba2'
SEP='e07c76c77ffa4580bc49d9cb46419149b3472d5558ba5816b27bc042a442663c'


def main(a):
    for k in ('OMP_NUM_THREADS','VECLIB_MAXIMUM_THREADS','OPENBLAS_NUM_THREADS','HIGHS_THREADS'):os.environ[k]='1'
    ex=R.state.proof.verified_experiments(a.work);sys.path[:0]=[str(R.WINGS),str(TOOL),str(R.FAR),str(ex)]
    import numpy as np, scipy.optimize
    import model as m,strengthen,separable,master_prices
    m.initialize(a.work);strengthen.init()
    assert R.state.proof.sha(Path(separable.__file__).read_bytes())==SEP and R.state.proof.sha(Path(master_prices.__file__).read_bytes())==MASTER
    separable.linprog=partial(scipy.optimize.linprog,options={'threads':1})
    ih=R.state.proof.sha((HERE/'inputs.json').read_bytes());D=HERE/'supplement';D.mkdir(exist_ok=True)
    accepted=[];saved=[]
    for folder in (HERE/'receipts',D):
        for path in folder.glob('*.json'):
            row=json.loads(path.read_bytes())
            if row.get('index')!=I or row.get('inputs')!=ih:continue
            l,r,p,q=row['box'];box=l,r,F(p),F(q)
            if row.get('passed'):accepted.append(box)
            if 'dual_sha' in row:
                saved.append((box,row,HERE/'duals'/(row['dual_sha']+'.json.gz')))
    parent=m.rect(m.leaves[I]);mode,width=m.parameters(m.leaves[I])
    for folder in (R.WINGS/'accepted',R.WINGS/'near'):
        for f in folder.glob('*.json'):
            z=json.loads(f.read_bytes())
            if z.get('index')!=I or not z.get('dual'):continue
            l,r,p,q=z['l'],z['r'],F(z['p']),F(z['q'])
            saved.append(((l,r,p,q),dict(bits=int(z.get('denominator',2**22)).bit_length()-1,dual_sha=z['dual_sha']),folder/z['dual']))
    def fit(c,mat):
        def retain(row,n):return [[j,w] for j,w in row if j<n]
        groups=c[2:-1]
        return [retain(c[0],len(mat[0])),retain(c[1],mat[0].shape[1]-1),
                *[retain(groups[i*len(groups)//len(mat[2])],len(v)) for i,v in enumerate(mat[2])],
                retain(c[-1],len(mat[4][1]))]
    def test(box,depth):
        if not m.missing(*box,accepted):return
        l,r,p,q=box
        z,kind=m.analytic(l,p,q)
        if z<=T:
            tag=R.state.proof.sha(R.state.proof.jsonbytes([I,R.state.encode_box(box),'analytic']))[:24]
            R.state.proof.atomic(D/(tag+'.json'),R.state.proof.jsonbytes(dict(inputs=ih,index=I,key=m.leaves[I]['key'],
                box=R.state.encode_box(box),kind=kind,mode=mode,width=width,bits=22,upper=str(z),passed=True,origin='local-analytic')))
            accepted.append(box);return
        mat=strengthen.make(I,l,r,p,q,mode,width,'oriented')
        donor=[m.prior(I)]
        def distance(rec):
            a,b,x,y=rec[0];return abs(a-l)+abs(b-r)+1000*float(abs((x+y)-(p+q)))
        for _,rec,path in sorted(saved,key=distance)[:8]:
            b=path.read_bytes();assert R.state.proof.sha(b)==rec['dual_sha']
            raw=json.loads(gzip.decompress(b));bits=rec['bits']
            if bits!=22:raw=[[[j,round(F(w*2**22,2**bits))] for j,w in part] for part in raw]
            donor.append(raw)
        pool=sorted(((m.base.certify(mat,c),c) for c in (fit(x,mat) for x in donor)),key=lambda x:x[0])
        val,cert=pool[0];log=[['seed',str(val)]]
        for _,s in pool[:4]:
            if val<=T:break
            candidate=separable.search(mat,s,T);u,c=candidate[:2]
            assert m.base.certify(mat,c)==u
            if u<val:val,cert=u,c
        log.append(['local',str(val)])
        if val>T:
            candidate=master_prices.search(mat,cert,T,rounds=a.rounds,radius=0.00075,options={'threads':1})
            if candidate and candidate[0]<val:
                val,cert=candidate[:2];assert m.base.certify(mat,cert)==val
            log.append(['master',str(val)])
        attr=[I,R.state.encode_box(box),'local-prices']
        tag=R.state.proof.sha(R.state.proof.jsonbytes(attr))[:24]
        b=gzip.compress(R.state.proof.jsonbytes(cert),mtime=0);sha=R.state.proof.sha(b)
        dst=HERE/'duals'/(sha+'.json.gz')
        if not dst.exists():R.state.proof.atomic(dst,b)
        assert m.base.certify(mat,json.loads(gzip.decompress(dst.read_bytes())))==val
        row=dict(inputs=ih,index=I,key=m.leaves[I]['key'],box=R.state.encode_box(box),kind='oriented',
                 mode=mode,width=width,bits=22,upper=str(val),passed=val<=T,origin='localized-prices',dual_sha=sha,history=log)
        R.state.proof.atomic(D/(tag+'.json'),R.state.proof.jsonbytes(row))
        R.state.proof.log('Pass' if val<=T else 'Open','local',box,val,log)
        if val<=T:accepted.append(box);return
        if depth>=a.depth:return
        if depth%2==0:
            mid=(p+q)/2;test((l,r,p,mid),depth+1);test((l,r,mid,q),depth+1)
        else:
            mid=(l+r)//2
            if mid>l:test((l,mid,p,q),depth+1);test((mid,r,p,q),depth+1)
    for box in m.missing(*parent,accepted):test(box,0)
    R.state.proof.log('Leaf 328 gaps',m.missing(*parent,accepted))


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--work',type=Path,required=True);ap.add_argument('--rounds',type=int,default=8);ap.add_argument('--depth',type=int,default=2)
    a=ap.parse_args()
    with (R.THIRD/'worker.lock').open('a') as lk:
        fcntl.flock(lk,fcntl.LOCK_EX|fcntl.LOCK_NB);main(a)
