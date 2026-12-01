"""Two residual delegated leaves. Known analytic tails plus directly elastic full LPs."""
import fcntl,gzip,json,os,sys
from fractions import Fraction as F
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch
import run as R

HERE=Path(__file__).resolve().parent

def main(work,stage):
    assert __debug__
    for name in ('OMP_NUM_THREADS','HIGHS_THREADS','VECLIB_MAXIMUM_THREADS','OPENBLAS_NUM_THREADS'):os.environ[name]='1'
    ex=R.state.proof.verified_experiments(work);sys.path[:0]=[str(R.WINGS),str(R.FAR),str(ex)];sys.dont_write_bytecode=True
    import model as m
    m.initialize(work)
    import strengthen,high_precision
    strengthen.init()
    import numpy as np
    from scipy.optimize._highspy._core import HighsModelStatus
    from warm_lp import WarmLP
    assert m.T==R.T
    meta=(HERE/'inputs.json').read_bytes();ih=R.state.proof.sha(meta)
    assert json.loads(meta)['delegated']==R.DELEGATE
    original=json.loads((R.WINGS/'delegated-handoff-next.json').read_bytes())
    idxs=original['indices']
    keys={i:m.rect(m.leaves[i]) for i in idxs}
    rd=HERE/'receipts';dest=HERE/'supplement';dest.mkdir(exist_ok=True)
    accepted=[];cards=[]
    for d in (rd,dest):
        for f in d.glob('*.json'):
            z=json.loads(f.read_bytes())
            if not z.get('passed',False):continue
            assert z['inputs']==ih and z['key']==m.leaves[z['index']]['key']
            l,r,p,q=z['box'];i=z['index'];bounds=keys[i];box=(l,r,F(p),F(q))
            assert bounds[0]<=l<r<=bounds[1] and bounds[2]<=box[2]<box[3]<=bounds[3]
            accepted.append(box);cards.append((f,z))
    def absent():return [x for area in R.DOMAINS for x in m.missing(*area,accepted)]
    def build(i,box,kind,mode,width):
        l,r,p,q=box
        if kind in ('oriented','pair','density','extended'):
            return strengthen.make(i,l,r,p,q,mode,width,kind)
        return m.system(i,l,r,p,q,kind,mode,width)
    def save(i,box,method,mode,width,upper,bits=22,dual=None,diag=None):
        enc=R.state.encode_box(box);name=R.state.proof.sha(R.state.proof.jsonbytes([i,enc,method,mode,width]))[:24]
        row=dict(inputs=ih,key=m.leaves[i]['key'],index=i,box=enc,upper=str(upper),bits=bits,kind=method,
                 mode=mode,width=str(width),passed=upper<=R.T,origin='residual-repair',stats=diag or {})
        if dual is not None:
            blob=gzip.compress(R.state.proof.jsonbytes(dual),mtime=0);ds=R.state.proof.sha(blob);path=HERE/'duals'/(ds+'.json.gz')
            if not path.exists():R.state.proof.atomic(path,blob)
            row['dual_sha']=ds
        R.state.proof.atomic(dest/(name+'.json'),R.state.proof.jsonbytes(row))
        if row['passed']:accepted.append(box);cards.append((dest/(name+'.json'),row))
    def certify_price(mat,dual,bits):
        return R.rational_prices.price(m.base,mat,dual,bits)
    if stage=='verify':
        assert not absent(),'Cover not yet complete'
        records=[]
        for f,h in sorted(cards,key=lambda a:(a[1]['box'][:2],a[1]['mode'],a[1]['width'],F(a[1]['box'][2]))):
            l,r,p,q=h['box'];box=(l,r,F(p),F(q));kind=h['kind'];i=h['index']
            if kind in ('paid','thin'):
                value,computed=m.analytic(l,box[2],box[3]);assert kind==computed
            else:
                mat=build(i,box,kind,h['mode'],h['width']);fp=HERE/'duals'/(h['dual_sha']+'.json.gz');data=fp.read_bytes()
                assert R.state.proof.sha(data)==h['dual_sha'];dual=json.loads(gzip.decompress(data))
                value=certify_price(mat,dual,h['bits'])
            assert value==F(h['upper']) and value<=R.T,(i,box,kind,value,h['upper'])
            item=dict(index=i,key=h['key'],l=l,r=r,p=p,q=q,mode=h['mode'],width=h['width'],method=kind,
                      upper=str(value),denominator=2**h['bits'],receipt=str(f.relative_to(HERE)),receipt_sha=R.state.proof.sha(f.read_bytes()))
            if 'dual_sha' in h:item.update(dual_sha=h['dual_sha'],dual='duals/'+h['dual_sha']+'.json.gz')
            records.append(item)
        result=dict(target=str(R.T),domains=[R.state.encode_box(x) for x in R.DOMAINS],inputs=ih,source=R.DELEGATE,
                    complete=True,upper=str(max(F(x['upper']) for x in records)),leaves=records)
        file=HERE/'wings_import.json';R.state.proof.atomic(file,R.state.proof.jsonbytes(result))
        R.state.proof.log('Fresh cover',len(records),result['upper'],R.state.proof.sha(file.read_bytes()));return
    class Timed(WarmLP):
        def solve(self,obj):
            h=self.highs;h.setOptionValue('time_limit',70.);h.setOptionValue('simplex_iteration_limit',80000)
            h.changeColsCost(len(self.k),self.k,np.asarray(obj,dtype=float));h.run()
            status=h.getModelStatus();sol=h.getSolution()
            if status!=HighsModelStatus.kOptimal:R.state.proof.log('Solver status',status,'dual valid',sol.dual_valid)
            if not sol.dual_valid:return SimpleNamespace(success=False,status=3)
            return SimpleNamespace(success=True,status=0,x=np.asarray(sol.col_value),
                                   ineqlin=SimpleNamespace(marginals=np.asarray(sol.row_dual[:self.nineq])))
    def zero(tab):return [[] for _ in range(len(tab[2])+3)]
    cache={}
    def check(i,box,mode,width,method,elastic):
        if not m.missing(*box,accepted):return True
        l,r,p,q=box;analytic,kind=m.analytic(l,p,q)
        if analytic<=R.T:
            save(i,box,kind,mode,width,analytic);R.state.proof.log('Analytic',i,box,analytic);return True
        R.state.proof.log('Testing',i,box,mode,width,method,'elastic',elastic)
        mat=build(i,box,method,mode,width)
        with patch.object(m.base,'discover',zero):
            # high_precision imports the class inside its solve call.
            import warm_lp
            with patch.object(warm_lp,'WarmLP',Timed):
                u,c,den,diag=high_precision.solve(mat,cache,R.T,elastic=elastic)
        bits=den.bit_length()-1;assert den==2**bits and certify_price(mat,c,bits)==u
        save(i,box,method,mode,width,u,bits,c,diag)
        R.state.proof.log('Pass' if u<=R.T else 'Open',i,box,u,diag)
        return u<=R.T
    # Index 494 is a feasible box close to a previously solved sequence.
    # Index 328 has an entire paid-only upper density strip. Remove it
    # before trying to solve a presolve-infeasible large native system.
    for i in (494,328,*idxs):
        parent=keys[i]
        if not m.missing(*parent,accepted):continue
        l,r,p,q=parent;om,ow=m.parameters(m.leaves[i])
        if i==328:
            cut=F(17,4)-F(l,10000)-4*R.T
            if p<cut<q:check(i,(l,r,cut,q),om,ow,'density',False)
        remaining=list(m.missing(*parent,accepted))
        for box in remaining:
            for method,mode,width,elastic in [('density',om,ow,True),('oriented',om,ow,True),('oriented',36,'1/250',False)]:
                if check(i,box,mode,width,method,elastic):break
            else:
                a,b,c,d=box;mid=(c+d)/2
                for side in ((a,b,c,mid),(a,b,mid,d)):
                    check(i,side,om,ow,'oriented',True)
    gaps=absent()
    result=dict(inputs=ih,closed=not gaps,remaining=[R.state.encode_box(x) for x in gaps],leaves=len(cards))
    R.state.proof.atomic(HERE/'completed-supplement.json',R.state.proof.jsonbytes(result))
    R.state.proof.log('Terminal closed cover',not gaps,result['remaining'])


if __name__=='__main__':
    assert sys.argv[1] in ('search','verify')
    with (R.THIRD/'worker.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);main(Path(sys.argv[2]),sys.argv[1])
