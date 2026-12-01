"""Try verified neighboring prices before a new full solve. Mathematics unchanged."""
import argparse,gzip,json,os,runpy,sys,time
from fractions import Fraction as F
from functools import partial
from pathlib import Path
from unittest.mock import patch
from contextlib import ExitStack
import run as R

HERE=Path(__file__).resolve().parent
SEP='e07c76c77ffa4580bc49d9cb46419149b3472d5558ba5816b27bc042a442663c'

def main():
    parser=argparse.ArgumentParser(add_help=False);parser.add_argument('--work',type=Path,required=True)
    opt,_=parser.parse_known_args()
    for var in ('OMP_NUM_THREADS','OPENBLAS_NUM_THREADS','VECLIB_MAXIMUM_THREADS','HIGHS_THREADS'):os.environ[var]='1'
    assert __debug__ and sys.argv[1]=='search'
    ex=R.state.proof.verified_experiments(opt.work);sepdir=R.ROUTE/'far/middle_stronger'
    assert R.state.proof.sha((sepdir/'separable.py').read_bytes())==SEP
    sys.path[:0]=[str(R.WINGS),str(R.FAR),str(ex),str(sepdir)];sys.dont_write_bytecode=True
    import model as m,strengthen,native_simplex,separable,scipy.optimize
    import r26_conditional_verify as base
    separable.linprog=partial(scipy.optimize.linprog,options={'threads':1})
    initial=native_simplex.discover;build=strengthen.make
    helper_hash=R.state.proof.sha(Path(__file__).read_bytes())
    now={}
    def observe(i,l,r,p,q,mode,width,kind):
        now['state']=i,l,r,p,q,mode,str(width),kind
        return build(i,l,r,p,q,mode,width,kind)
    def fit(seed,sys0):
        g,b,blocks,tags,cross,aux=sys0
        def restrict(vals,n):return [[j,w] for j,w in vals if 0<=j<n]
        old=seed[2:-1];regions=len(blocks)
        return [restrict(seed[0],len(g)),restrict(seed[1],g.shape[1]-1),
                *[restrict(old[min(len(old)-1,z*len(old)//regions)],len(block)) for z,block in enumerate(blocks)],
                restrict(seed[-1],len(cross[1]))]
    def discover(sys0,caches):
        i,l,r,p,q,mode,width,kind=now['state']
        assert base.MULTIPLIER==2**30
        same=m.prior(i)
        seeds=[(fit(R.rational_prices.fractionally_rescale(same,22,30),sys0),'same-archive')]
        records=[]
        for f in (HERE/'receipts').glob('*.json'):
            h=json.loads(f.read_bytes())
            if h['kind']=='oriented' and h['mode']==mode:
                a,b,u,v=h['box']
                records.append((abs(a-l)+abs(b-r),abs(F(u)+F(v)-p-q),h['dual_sha'],h))
        # Proofs in the completed adjacent block provide independent
        # linking-price seeds without granting coverage outside that block.
        for src in (HERE.parent/'upper_block_8725_8750'/'receipts').glob('*.json'):
            old=json.loads(src.read_bytes())
            if old['kind']!='oriented' or old['mode']!=mode:continue
            a,b,u,v=old['box'];old['_previous']=True
            records.append((abs(a-l)+abs(b-r),abs(F(u)+F(v)-p-q),old['dual_sha'],old))
        for _,_,sha,h in sorted(records,key=lambda x:x[:3])[:5]:
            folder=(HERE.parent/'upper_block_8725_8750') if h.get('_previous') else HERE
            raw=(folder/'duals'/(sha+'.json.gz')).read_bytes();assert R.state.proof.sha(raw)==sha
            c=json.loads(gzip.decompress(raw));c=R.rational_prices.fractionally_rescale(c,h['bits'],30)
            seeds.append((fit(c,sys0),sha))
        tested=[]
        for c,label in seeds:
            u=base.certify(sys0,c);tested.append((u,c,label))
            if u<=R.T:return u,c,dict(transfer=label,wrapper=helper_hash)
        tested.sort(key=lambda x:x[0])
        # Try the strongest current full residual and a recent neighboring
        # linking vector, even where its original local row numbering changed.
        trials=[tested[0]]
        if len(seeds)>=2 and seeds[1][1]!=tested[0][2]:trials.append((0,*seeds[1]))
        for _,c,label in trials:
            u,price,groups=separable.search(sys0,c,R.T)
            if u<=R.T:return u,price,dict(fixed_prices=label,groups=groups,wrapper=helper_hash,separable=SEP)
        u,c,info=initial(sys0,caches);info['wrapper']=helper_hash
        return u,c,info
    with patch.object(strengthen,'make',observe),patch.object(native_simplex,'discover',discover):
        runpy.run_path(str(HERE/'run.py'),run_name='__main__')

if __name__=='__main__':main()
