"""Exclusive exact repair of eastern archived leaf 321 at signed 201/320."""
import argparse
import fcntl
from fractions import Fraction as F
import gzip,json,os,sys
from pathlib import Path

HERE=Path(__file__).resolve().parent
THIRD=HERE.parent; ROUTE=THIRD.parents[1]
WINGS=ROUTE/'wings/third';FAR=ROUTE/'far/upper_delegated'
sys.path.insert(0,str(THIRD))
import check as spec
import rational_prices
PINNED={
 'delegated-handoff.json':'9628d6403be6e46a018860b1c5cdec48710428fba9dca87062be31643fed2074',
 'inputs.json':'b66838490cbce7a615e4cc559799a27c7d971f7477b4b661787701b5208e55d6',
 'model.py':'7463cf9df3bc41190f9c514031107fe9c5801b5085b560e2741a8d9c6a5e6e91',
 'strengthen.py':'e8c45868c1196f818af913e37c5fb473445492c6c48b0dcfb98c73b776398c6c',
 'oriented_rows.py':'0c7359d9898bba7404798eeabdc8d480e5fdc214b985f55264e3e2b8ef13b437'}
I=321;T=F(201,320);DOMAIN=(8700,8725,F(3,4),F(49,64))
KEY='8700/8725/3/4/49/64'


def main(args):
    assert __debug__
    for n in ('OMP_NUM_THREADS','OPENBLAS_NUM_THREADS','VECLIB_MAXIMUM_THREADS','HIGHS_THREADS'):os.environ[n]='1'
    for name,pin in PINNED.items():assert spec.proof.sha((WINGS/name).read_bytes())==pin
    assert spec.proof.sha((FAR/'native_simplex.py').read_bytes())==spec.SIMPLEX_SHA
    assert spec.proof.sha((FAR/'warm_lp.py').read_bytes())==spec.WARM_SHA
    sys.path[:0]=[str(WINGS),str(FAR)];sys.dont_write_bytecode=True
    import model as m
    m.initialize(args.work)
    import strengthen
    strengthen.init()
    import native_simplex
    from scipy.sparse import block_diag,csr_matrix
    native_simplex.block_diag=lambda entries,**kw:block_diag([csr_matrix(a) for a in entries],**kw)
    h=m.leaves[I];assert h['key']==KEY and m.rect(h)==DOMAIN and m.T==T
    mode,width=m.parameters(h);assert (mode,F(width))==(41,F(1,400))
    meta=dict(exclusive_sha=PINNED['delegated-handoff.json'],initial_sha=PINNED['inputs.json'],
              key=KEY,target=str(T),index=I,mode=mode,width=width,native=spec.proof.PIN,profile=spec.proof.PROFILES,
              sources=PINNED,helpers=strengthen.hashes,orientation=strengthen.orientation_hashes,pair=strengthen.pair_hash,
              solver=spec.SIMPLEX_SHA,backend=spec.WARM_SHA,prior_module=spec.proof.sha((m.PREVIOUS/'verify.py').read_bytes()),
              precision_rule=spec.proof.sha(Path(rational_prices.__file__).read_bytes()),
              driver=spec.proof.sha(Path(__file__).read_bytes()))
    input_bytes=spec.proof.jsonbytes(meta);ih=spec.proof.sha(input_bytes)
    ip=HERE/'inputs.json'
    if ip.exists():assert ip.read_bytes()==input_bytes
    elif args.stage=='search':spec.proof.atomic(ip,input_bytes)
    else:raise ValueError('No inputs')
    rd=HERE/'receipts';dd=HERE/'duals';rd.mkdir(exist_ok=True);dd.mkdir(exist_ok=True)
    accepted=[];allrecords=[]
    def name(box,bits):return spec.proof.sha(spec.proof.jsonbytes([*spec.encode_box(box),bits]))[:24]
    def matrix(box):
        l,r,p,q=box
        return strengthen.make(I,l,r,p,q,mode,width,'oriented')
    def loadcert(row):
        data=(dd/(row['dual_sha']+'.json.gz')).read_bytes()
        assert spec.proof.sha(data)==row['dual_sha']
        return json.loads(gzip.decompress(data))
    for pth in rd.glob('*.json'):
        row=json.loads(pth.read_bytes());l,r,p,q=row['box'];box=(l,r,F(p),F(q))
        assert row['inputs']==ih and row['key']==KEY and pth.stem==name(box,row['bits'])
        assert DOMAIN[0]<=l<r<=DOMAIN[1] and DOMAIN[2]<=F(p)<F(q)<=DOMAIN[3]
        assert row['passed']==(F(row['upper'])<=T)
        if row['passed']:accepted.append(box)
        allrecords.append((box,row))
    if args.stage=='verify':
        for box,row in sorted(allrecords,key=lambda pair:pair[0]):
            if row['passed']:
                tab=matrix(box)
                upper=rational_prices.price(m.base,tab,loadcert(row),row['bits'])
                assert upper==F(row['upper']) and upper<=T
        assert not m.missing(*DOMAIN,accepted)
        check=dict(inputs=ih,proof=spec.proof.sha((HERE/'complete.json').read_bytes()),
                   passed_leaves=len(accepted),target=str(T),result='full exact replay passed')
        spec.proof.atomic(HERE/'verified.json',spec.proof.jsonbytes(check))
        spec.proof.log('Freshly verified leaf 321',len(accepted));return
    cache={}
    def try_box(box):
        if not m.missing(*box,accepted):return True
        bits=args.bits;token=name(box,bits);rf=rd/(token+'.json')
        if rf.exists() and not args.retry:return json.loads(rf.read_bytes())['passed']
        tab=matrix(box)
        with rational_prices.denominator(m.base,bits):
            upper,cert,stats=native_simplex.discover(tab,cache)
            assert m.base.certify(tab,cert)==upper
            blob=gzip.compress(spec.proof.jsonbytes(cert),mtime=0);digest=spec.proof.sha(blob);f=dd/(digest+'.json.gz')
            if not f.exists():spec.proof.atomic(f,blob)
            assert m.base.certify(tab,json.loads(gzip.decompress(f.read_bytes())))==upper
        row=dict(inputs=ih,index=I,key=KEY,box=spec.encode_box(box),bits=bits,upper=str(upper),
                 passed=upper<=T,kind='oriented',mode=mode,width=width,dual_sha=digest,stats=stats)
        spec.proof.atomic(rf,spec.proof.jsonbytes(row))
        if upper<=T:accepted.append(box)
        spec.proof.log('Pass' if upper<=T else 'Open',box,upper,stats);return upper<=T
    def visit(box,depth):
        if try_box(box) or depth==args.depth:return
        l,r,p,q=box
        if (depth%2==0 and r-l>=2):
            mid=(l+r)//2
            visit((l,mid,p,q),depth+1);visit((mid,r,p,q),depth+1)
        else:
            mid=(p+q)/2
            visit((l,r,p,mid),depth+1);visit((l,r,mid,q),depth+1)
    visit(DOMAIN,0)
    missing=m.missing(*DOMAIN,accepted)
    status=dict(inputs=ih,index=I,key=KEY,target=str(T),covered=not missing,accepted_leaves=len(accepted),
                missing=[spec.encode_box(b) for b in missing])
    spec.proof.atomic(HERE/'progress.json',spec.proof.jsonbytes(status))
    if not missing:
        receipts=[(p.name,spec.proof.sha(p.read_bytes())) for p in rd.glob('*.json') if json.loads(p.read_bytes())['passed']]
        spec.proof.atomic(HERE/'complete.json',spec.proof.jsonbytes(dict(**status,receipts=sorted(receipts))))
    spec.proof.log('Remaining',status['missing'])


if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('stage',choices=('search','verify'))
    ap.add_argument('--work',type=Path,required=True);ap.add_argument('--bits',type=int,default=30)
    ap.add_argument('--depth',type=int,default=4);ap.add_argument('--retry',action='store_true')
    args=ap.parse_args()
    with (THIRD/'worker.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);main(args)
