"""Freshly construct the delegated matrix, validate its 30-bit witness and provide a native 22-bit dual."""
import fcntl
from fractions import Fraction as F
import gzip,json,os,sys
from pathlib import Path
import run as proof


def main(work):
    for var in ('OMP_NUM_THREADS','OPENBLAS_NUM_THREADS','VECLIB_MAXIMUM_THREADS','HIGHS_THREADS'):os.environ[var]='1'
    assert __debug__
    for name,pin in proof.PINNED.items():assert proof.spec.proof.sha((proof.WINGS/name).read_bytes())==pin
    sys.path.insert(0,str(proof.WINGS));sys.dont_write_bytecode=True
    import model as m
    m.initialize(work)
    import strengthen
    strengthen.init()
    inp=json.loads((proof.HERE/'inputs.json').read_bytes())
    assert inp['helpers']==strengthen.hashes and inp['orientation']==strengthen.orientation_hashes and inp['pair']==strengthen.pair_hash
    assert proof.spec.proof.sha((proof.HERE/'run.py').read_bytes())==inp['driver']
    selected=[]
    for f in (proof.HERE/'receipts').glob('*.json'):
        h=json.loads(f.read_bytes())
        if not h['passed']:continue
        l,r,p,q=h['box'];p,q=F(p),F(q);digits=h['bits']
        model=strengthen.make(proof.I,l,r,p,q,h['mode'],h['width'],h['kind'])
        raw=(proof.HERE/'duals'/(h['dual_sha']+'.json.gz')).read_bytes()
        assert proof.spec.proof.sha(raw)==h['dual_sha']
        dual=json.loads(gzip.decompress(raw))
        u=proof.rational_prices.price(m.base,model,dual,digits)
        assert u==F(h['upper']) and u<=m.T
        factor=2**(digits-22);assert digits>=22
        rounded=[]
        for part in dual:
            fixed=[[j,round(F(w,factor))] for j,w in part]
            rounded.append([row for row in fixed if row[1]])
        v=m.base.certify(model,rounded)
        if v>m.T:
            proof.spec.proof.log('Only the finer dual passes',u,v)
            chosen=dual;values=digits,u
        else:
            chosen=rounded;values=22,v
        blob=gzip.compress(proof.spec.proof.jsonbytes(chosen),mtime=0);sha=proof.spec.proof.sha(blob)
        outfile=proof.HERE/'duals'/(sha+'.json.gz')
        if not outfile.exists():proof.spec.proof.atomic(outfile,blob)
        assert proof.rational_prices.price(m.base,model,json.loads(gzip.decompress(outfile.read_bytes())),values[0])==values[1]
        selected.append(dict(index=proof.I,key=proof.KEY,box=h['box'],mode=h['mode'],width=h['width'],
                             kind=h['kind'],denominator_bits=values[0],exact_upper=str(values[1]),dual_sha=sha,
                             original_upper=str(u),original_dual_sha=h['dual_sha']))
    assert not m.missing(*proof.DOMAIN,[(s['box'][0],s['box'][1],F(s['box'][2]),F(s['box'][3])) for s in selected])
    dest=proof.HERE/'standard-verified.json'
    proof.spec.proof.atomic(dest,proof.spec.proof.jsonbytes(dict(target=str(m.T),index=proof.I,key=proof.KEY,
                    inputs_sha=proof.spec.proof.sha((proof.HERE/'inputs.json').read_bytes()),closed=True,selected=selected)))
    proof.spec.proof.log('Fresh delegated proof',selected)


if __name__=='__main__':
    with (proof.THIRD/'worker.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);main(Path(sys.argv[1]))
