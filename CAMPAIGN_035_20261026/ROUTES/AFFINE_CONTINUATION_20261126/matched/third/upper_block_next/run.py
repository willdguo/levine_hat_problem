"""Serial full-simplex delegated 25-leaf pair of physical upper-wing blocks."""
import argparse,fcntl,gzip,json,os,sys
from fractions import Fraction as F
from pathlib import Path
from functools import lru_cache

HERE=Path(__file__).resolve().parent;THIRD=HERE.parent;ROUTE=THIRD.parents[1]
sys.path[:0]=[str(THIRD),str(THIRD/'upper_leaf_321')]
import check as state
import rational_prices
WINGS=ROUTE/'wings/third'
FAR=state.SIMPLEX
INPUT='b66838490cbce7a615e4cc559799a27c7d971f7477b4b661787701b5208e55d6'
DELEGATE='276daba588da87e838f3e7c05c87cb2a9a8ec676274fd25009defd4756fd7ecb'
UPPER_MODEL='7463cf9df3bc41190f9c514031107fe9c5801b5085b560e2741a8d9c6a5e6e91'
STRENGTH='e8c45868c1196f818af913e37c5fb473445492c6c48b0dcfb98c73b776398c6c'
DOMAINS=((8700,8725,F(49,64),F(7,8)),(8750,8775,F(5,8),F(27,32)));T=state.TARGET


def main(args):
    assert __debug__
    for var in ('OMP_NUM_THREADS','HIGHS_THREADS','VECLIB_MAXIMUM_THREADS','OPENBLAS_NUM_THREADS'):
        os.environ[var]='1'
    assert state.proof.sha((WINGS/'model.py').read_bytes())==UPPER_MODEL
    assert state.proof.sha((WINGS/'strengthen.py').read_bytes())==STRENGTH
    assert state.proof.sha((WINGS/'inputs.json').read_bytes())==INPUT
    delegated=(WINGS/'delegated-handoff-next.json').read_bytes()
    assert state.proof.sha(delegated)==DELEGATE
    assignment=json.loads(delegated)
    assert F(assignment['target'])==T and [state.encode_box(x) for x in DOMAINS]==assignment['domains']
    indices=sorted(assignment['indices']);open_ids=set(assignment['open_at_assignment'])
    assert len(indices)==25 and len(open_ids)==20 and open_ids<=set(indices)
    sys.path[:0]=[str(WINGS),str(FAR)];sys.dont_write_bytecode=True
    import model as m
    m.initialize(args.work)
    import strengthen
    strengthen.init()
    import native_simplex
    from scipy.sparse import csr_matrix,block_diag
    assert state.proof.sha(Path(native_simplex.__file__).read_bytes())==state.SIMPLEX_SHA
    assert state.proof.sha((FAR/'warm_lp.py').read_bytes())==state.WARM_SHA
    native_simplex.block_diag=lambda mats,**kw:block_diag([csr_matrix(x) for x in mats],**kw)
    rects={i:m.rect(m.leaves[i]) for i in indices}
    assert all(not m.missing(*domain,rects.values()) for domain in DOMAINS)
    for box in rects.values():
        l,r,p,q=box;assert any(a<=l<r<=b and u<=p<q<=v for a,b,u,v in DOMAINS)
    ident=dict(delegated=DELEGATE,source=state.proof.PIN,input=INPUT,profiles=state.proof.PROFILES,target=str(T),
               wing_model=UPPER_MODEL,strength=STRENGTH,helpers=strengthen.hashes,orientation=strengthen.orientation_hashes,
               pair=strengthen.pair_hash,solver=state.SIMPLEX_SHA,backend=state.WARM_SHA,
               driver=state.proof.sha(Path(__file__).read_bytes()),precision=state.proof.sha(Path(rational_prices.__file__).read_bytes()))
    meta=state.proof.jsonbytes(ident);ih=state.proof.sha(meta);ip=HERE/'inputs.json'
    if ip.exists():assert ip.read_bytes()==meta
    else:assert args.stage=='search';state.proof.atomic(ip,meta)
    rd=HERE/'receipts';dd=HERE/'duals';rd.mkdir(exist_ok=True);dd.mkdir(exist_ok=True)
    rows=[];certified=[];known={}
    def leafid(i,box):return state.proof.sha(state.proof.jsonbytes([i,state.encode_box(box)]))[:24]
    def certified_bounds():
        return sum(not m.missing(*rects[i],certified) for i in indices)
    def status():
        finished=certified_bounds()
        h=dict(inputs=ih,closed_originals=finished,total_originals=25,remaining=[box for domain in DOMAINS for box in m.missing(*domain,certified)])
        h['remaining']=[state.encode_box(x) for x in h['remaining']]
        state.proof.atomic(HERE/'progress.json',state.proof.jsonbytes(h))
        return h
    for fn in rd.glob('*.json'):
        row=json.loads(fn.read_bytes());i=row['index'];l,r,p,q=row['box'];box=(l,r,F(p),F(q))
        assert i in rects and row['key']==m.leaves[i]['key'] and row['inputs']==ih and fn.stem==leafid(i,box)
        a,b,u,v=rects[i];assert a<=l<r<=b and u<=box[2]<box[3]<=v
        assert row['passed']==(F(row['upper'])<=T)
        known[i,box]=row;rows.append(row)
        if row['passed']:certified.append(box)
    def system(i,box,method,mode,width):
        l,r,p,q=box
        if method in ('density','extended','pair','oriented'):return strengthen.make(i,l,r,p,q,mode,width,method)
        return m.system(i,l,r,p,q,method,mode,width)
    def price(mat,cert,bits):return rational_prices.price(m.base,mat,cert,bits)
    def store(i,box,kind,mode,width,bits,cert,upper,tag,diagnostic=None):
        name=leafid(i,box);f=rd/(name+'.json')
        if f.exists() and F(json.loads(f.read_bytes())['upper'])<=upper:return json.loads(f.read_bytes())
        blob=gzip.compress(state.proof.jsonbytes(cert),mtime=0);sha=state.proof.sha(blob);dst=dd/(sha+'.json.gz')
        if not dst.exists():state.proof.atomic(dst,blob)
        row=dict(index=i,key=m.leaves[i]['key'],box=state.encode_box(box),kind=kind,mode=mode,width=str(width),
                 bits=bits,upper=str(upper),passed=upper<=T,origin=tag,inputs=ih,dual_sha=sha)
        if diagnostic:row['discovery']=diagnostic
        if f.exists():
            hist=HERE/'superseded';hist.mkdir(exist_ok=True)
            old=f.read_bytes();state.proof.atomic(hist/(name+'-'+state.proof.sha(old)[:10]+'.json'),old)
        state.proof.atomic(f,state.proof.jsonbytes(row));known[i,box]=row
        if row['passed']:certified.append(box)
        return row
    def cert_at(record):
        data=(dd/(record['dual_sha']+'.json.gz')).read_bytes();assert state.proof.sha(data)==record['dual_sha']
        return json.loads(gzip.decompress(data))
    if args.stage=='verify':
        verified=[]
        for row in sorted(rows,key=lambda x:(x['box'][:2],x['mode'],x['width'],F(x['box'][2]))):
            if not row['passed']:continue
            i=row['index'];l,r,p,q=row['box'];box=l,r,F(p),F(q);mat=system(i,box,row['kind'],row['mode'],row['width'])
            upper=price(mat,cert_at(row),row['bits'])
            assert upper==F(row['upper']) and upper<=T
            verified.append(box)
        assert all(not m.missing(*domain,verified) for domain in DOMAINS)
        state.proof.atomic(HERE/'verified.json',state.proof.jsonbytes(dict(inputs=ih,count=len(verified),closed=True,
                         cover_sha=state.proof.sha((HERE/'complete.json').read_bytes()))))
        state.proof.log('Fresh upper-wing delegated cover verified',len(verified));return

    seeds={}
    for folder in (WINGS/'accepted',WINGS/'near'):
        for fn in folder.glob('*.json'):
            row=json.loads(fn.read_bytes());i=row.get('index')
            if i in indices and row.get('upper') not in (None,'None') and row.get('dual'):
                raw=(fn.parent/row['dual']).read_bytes()
                assert state.proof.sha(raw)==row['dual_sha']
                box=row['l'],row['r'],F(row['p']),F(row['q'])
                seeds.setdefault(i,[]).append((F(row['upper']),box,row,raw))
    # The five boxes previously closed by the coordinating worker are still
    # re-evaluated here using the exact supplied original or repaired weights.
    for i in indices:
        box=rects[i]
        if i in open_ids or not m.missing(*box,certified):continue
        old=json.loads((WINGS/'scan'/f'{i:03d}.json').read_bytes())
        if old['accepted']:
            mode,width=m.parameters(m.leaves[i])
            candidates=[(old['method'],mode,width,m.prior(i),22,'prior-scan')]
        else:
            candidates=[(row['method'],row['mode'],row['width'],json.loads(gzip.decompress(data)),22,'prior-repair')
                         for u,bx,row,data in seeds.get(i,[]) if bx==box and row.get('accepted')]
        for typ,mode,width,c,bits,label in candidates:
            mat=system(i,box,typ,mode,width);u=price(mat,c,bits)
            if u<=T:
                store(i,box,typ,mode,width,bits,c,u,label);break
    st=status();state.proof.log('Initial verified',st['closed_originals'],'/ 25')
    bases={}
    def try_one(i,box):
        if not m.missing(*box,certified):return True
        if (i,box) in known and not args.retry:return known[i,box]['passed']
        mode,width=m.parameters(m.leaves[i]);typ='oriented';mat=system(i,box,typ,mode,width)
        with rational_prices.denominator(m.base,30):
            high,cert,stats=native_simplex.discover(mat,bases)
            assert m.base.certify(mat,cert)==high
        rounded=[]
        for part in cert:
            vals=[[j,round(F(z,256))] for j,z in part]
            rounded.append([v for v in vals if v[1]])
        low=m.base.certify(mat,rounded)
        if low<=T or low<=high:bits,decision,chosen=22,low,rounded
        else:bits,decision,chosen=30,high,cert
        result=store(i,box,typ,mode,width,bits,chosen,decision,'full-simplex',stats)
        assert price(mat,cert_at(result),result['bits'])==F(result['upper'])
        state.proof.log('Pass' if result['passed'] else 'Open',i,state.encode_box(box),decision,bits,stats)
        status()
        return result['passed']
    order=sorted(indices,key=lambda j:(rects[j][:2],m.parameters(m.leaves[j]),rects[j][2]))
    for i in order:try_one(i,rects[i])
    def subdivide(i,box,depth):
        if not m.missing(*box,certified):return
        if try_one(i,box) or depth>=args.depth:return
        l,r,p,q=box
        if depth%2==0 and r-l>=2:
            mid=(l+r)//2
            subdivide(i,(l,mid,p,q),depth+1);subdivide(i,(mid,r,p,q),depth+1)
        else:
            mid=(p+q)/2
            subdivide(i,(l,r,p,mid),depth+1);subdivide(i,(l,r,mid,q),depth+1)
    if args.depth:
        for i in order:subdivide(i,rects[i],0)
    st=status()
    if not st['remaining']:
        accepted=sorted((f.name,state.proof.sha(f.read_bytes())) for f in rd.glob('*.json') if json.loads(f.read_bytes())['passed'])
        state.proof.atomic(HERE/'complete.json',state.proof.jsonbytes(dict(**st,receipts=accepted)))
    state.proof.log('Terminal',st['closed_originals'],'/25',st['remaining'])


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('stage',choices=('search','verify'));ap.add_argument('--work',required=True,type=Path)
    ap.add_argument('--depth',type=int,default=3);ap.add_argument('--retry',action='store_true')
    args=ap.parse_args()
    with (THIRD/'worker.lock').open('a') as lk:
        fcntl.flock(lk,fcntl.LOCK_EX|fcntl.LOCK_NB);main(args)
