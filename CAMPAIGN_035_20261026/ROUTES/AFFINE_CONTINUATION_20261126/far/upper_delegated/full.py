"""Full native rich LP with reusable HiGHS simplex bases. Every result is exact-priced."""
import argparse
from fractions import Fraction as F
import gzip
import json
from pathlib import Path
import sys
import time

sys.dont_write_bytecode=True
from solve import setup,HERE,M,DELEGATE

def linear_system(system):
    import numpy as np
    from scipy.sparse import block_diag, csr_matrix, hstack, vstack
    g,rhs,blocks,tags=system[:4]
    cross=system[4] if len(system)>4 else None
    aux=system[5] if len(system)>5 else 0
    A=block_diag([g,*blocks],format='csr')/M.base.COEFFICIENT
    b=np.r_[rhs/M.base.COEFFICIENT,np.zeros(A.shape[0]-len(rhs))]
    if cross:
        weights,limits=cross
        add=hstack((csr_matrix((len(limits),g.shape[1])),*(csr_matrix(z) for z in weights)),format='csr')/M.base.COEFFICIENT
        A=vstack((A,add),format='csr');b=np.r_[b,limits/M.base.COEFFICIENT]
    eq=g.shape[1]-1;w=blocks[0].shape[1]
    head=np.eye(eq,g.shape[1]);head[20:,20:]=np.eye(eq-20,g.shape[1]-20,k=1)
    links=[csr_matrix(head)]
    for tag in tags:
        tx,tt=tag if isinstance(tag,tuple) else (tag,None)
        v=np.zeros((eq,w));v[:20,:20]=-np.eye(20)
        v[20,:5]=-int(tx)
        if w-aux>20:v[21,20]=-1
        if tt is not None:v[-1,:5]=-int(tt)
        links.append(csr_matrix(v))
    links=hstack(links,format='csr')
    return A,b,links


def main(args):
    st=setup(args.work)
    import numpy as np
    from scipy.sparse import hstack,csr_matrix
    from scipy.optimize._highspy._core import HighsBasis,HighsBasisStatus,HighsStatus
    from warm_lp import WarmLP
    T=M.T
    allowed=set(st['keys']);ident=M.common.sha(M.common.jsonbytes(M.identity))
    dest=HERE/'receipts';diagnostics=HERE/'full-diagnostics';diagnostics.mkdir(exist_ok=True)
    basis_dir=args.work/'upper-delegated-bases';basis_dir.mkdir(exist_ok=True)
    def pack(vec,pos):
        scaled=np.rint(-np.array(vec)*M.base.MULTIPLIER).astype(np.int64)
        if pos:scaled=np.maximum(0,scaled)
        return [[int(i),int(scaled[i])] for i in np.flatnonzero(scaled)]
    def attempt(key,l,r,p,q,mode,width):
        sig=M.common.sha(M.common.jsonbytes([key,l,r,str(p),str(q),mode,width]))[:24]
        if (diagnostics/(sig+'.json')).exists():return False
        sys0=M.make(key,l,r,p,q,mode,width)
        A,b,links=linear_system(sys0);ncols=A.shape[1]
        oracle=WarmLP(A,b,[(0,None)]*ncols,links,np.zeros(links.shape[0]))
        h=oracle.highs
        bp=basis_dir/f'{mode}-{A.shape[0]}-{ncols}-{links.shape[0]}.npz'
        warm=False
        if bp.exists():
            oo=np.load(bp)
            hb=HighsBasis();hb.row_status=[HighsBasisStatus(int(i)) for i in oo['row']];hb.col_status=[HighsBasisStatus(int(i)) for i in oo['col']]
            hb.valid=True;warm=h.setBasis(hb)==HighsStatus.kOk
        obj=np.zeros(ncols);obj[20]=-1
        print('full',time.strftime('%H:%M:%S'),key,l,r,p,q,'warm',warm,ncols,A.shape[0],flush=True)
        res=oracle.solve(obj)
        if not res.success:
            print('elastic fallback',res.status,flush=True)
            C=M.base.discover(sys0);val=M.base.certify(sys0,C)
        else:
            H=h.getBasis()
            if H.valid:
                np.savez_compressed(bp,row=np.array([int(i) for i in H.row_status],dtype='int8'),col=np.array([int(i) for i in H.col_status],dtype='int8'))
            y=np.asarray(h.getSolution().row_dual);g=sys0[0];blocks=sys0[2]
            C=[pack(y[:len(g)],True),pack(y[A.shape[0]:],False)]
            offset=len(g)
            for block in blocks:
                C.append(pack(y[offset:offset+len(block)],True));offset+=len(block)
            if len(sys0)>4:C.append(pack(y[offset:A.shape[0]],True))
            val=M.base.certify(sys0,C)
            print('iterations',h.getInfo().simplex_iteration_count,'objective',repr(float(res.x[20])),flush=True)
        data=gzip.compress(M.common.jsonbytes(C),mtime=0)
        h0=dict(key=key,l=l,r=r,p=str(p),q=str(q),mode=mode,width=width,upper=str(val),identity=ident)
        directory=dest if val<=T else diagnostics
        dp=directory/(sig+'.dual.json.gz');M.common.atomic(dp,data)
        h0.update(method='rich',dual=dp.name,dual_sha=M.common.sha(data),sha256=M.common.sha(data))
        M.common.atomic(directory/(sig+'.json'),M.common.jsonbytes(h0))
        print('PASS' if val<=T else 'GAP',time.strftime('%H:%M:%S'),key,l,r,p,q,val,flush=True)
        return val<=T
    def missing():
        available={k:[] for k in allowed}
        for path in dest.glob('*.json'):
            row=json.loads(path.read_bytes())
            assert row['identity']==ident
            available[row['key']].append((row['l'],row['r'],F(row['p']),F(row['q'])))
        z={}
        for k in st['keys']:
            rows=[]
            for l,r,p,q in st['uncovered_at_delegation'][k]:rows+=M.missing(l,r,F(p),F(q),available[k])
            if rows:z[k]=rows
        return z
    # First try one enclosing parallelogram per remaining original rectangle,
    # then individual uncovered pieces, subdividing if the native LP needs it.
    def recur(k,l,r,p,q,depth):
        if not M.missing(l,r,p,q,[(u['l'],u['r'],F(u['p']),F(u['q'])) for u in (json.loads(x.read_bytes()) for x in dest.glob('*.json')) if u['key']==k]):return True
        if attempt(k,l,r,p,q,*M.archive[k][0]):return True
        if not depth:return False
        if r-l>2:
            m=(l+r)//2
            a=recur(k,l,m,p,q,depth-1);b=recur(k,m,r,p,q,depth-1)
        else:
            m=(p+q)/2;a=recur(k,l,r,p,m,depth-1);b=recur(k,l,r,m,q,depth-1)
        return a and b
    for k,h in missing().items():
        ll=min(v[0] for v in h);rr=max(v[1] for v in h);pp=min(v[2] for v in h);qq=max(v[3] for v in h)
        if not recur(k,ll,rr,pp,qq,0):
            for l,r,p,q in h:recur(k,l,r,p,q,args.depth)
        left=missing();M.common.atomic(HERE/'full-progress.json',M.common.jsonbytes(dict(covered=38-len(left),gaps={k:[[a,b,str(c),str(d)] for a,b,c,d in z] for k,z in left.items()})))
    print('FULL DONE',len(missing()),flush=True)
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--work',type=Path,required=True);ap.add_argument('--depth',type=int,default=1);main(ap.parse_args())
