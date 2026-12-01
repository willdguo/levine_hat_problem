"""Reprice the bridge bottlenecks, preserving the implied local ceiling separately from .628125."""
import argparse,fcntl,gzip,json,os,sys,time
from fractions import Fraction as F
from pathlib import Path
import model as m
import high_precision

B=F(628391,1000000)

def run(work):
    m.initialize(work);native_target=m.T;assert native_target==F(201,320);m.T=B;m.previous.TARGET=B
    import strengthen
    strengthen.init()
    from scipy import optimize
    from functools import partial
    optimize.linprog=partial(optimize.linprog,options={'threads':1})
    import full_basis
    source=m.HERE/'owned-envelope.json';data=json.loads(source.read_bytes());out=m.HERE/'bridge';out.mkdir(exist_ok=True)
    pin=dict(target=str(B),parent_input=m.admin.sha((m.HERE/'inputs.json').read_bytes()),driver=m.admin.sha(Path(__file__).read_bytes()),selection=m.SELECT,model=m.ident['model'],prior_target=str(native_target))
    token=m.admin.sha(m.admin.jsonbytes(pin));conf=out/'inputs.json'
    if conf.exists():assert json.loads(conf.read_bytes())==pin
    else:m.admin.atomic(conf,m.admin.jsonbytes(pin))
    cache={}
    for rank,key in enumerate(data['source_keys_current_envelope']):
        file=m.HERE/key
        if not file.is_file():continue
        prev=json.loads(file.read_bytes());i=prev['index'];idx=f'{i:03d}-{m.admin.sha(key.encode())[:10]}';dest=out/(idx+'.json')
        if dest.exists() and json.loads(dest.read_bytes())['accepted']:continue
        l,r,p,q=prev['l'],prev['r'],F(prev['p']),F(prev['q']);h=m.leaves[i];mode,width=m.parameters(h)
        best=None
        def offer(val,method,cert=None,den=2**22,source=None):
            nonlocal best
            if best is None or val<best[0]:best=(val,method,cert,den,source)
            return val<=B
        val,kind=m.analytic(l,p,q);offer(val,kind)
        if best[0]>B:
            kind=h['method'];kind='archive' if kind in ('paid','thin') else kind
            mat=m.system(i,l,r,p,q,kind,mode,width)
            try:val=high_precision.price(mat,m.prior(i),2**22)
            except (IndexError,AssertionError):val=None
            if val is not None:offer(val,kind,None,2**22,'previous-packet')
        if best[0]>B and 'dual' in prev:
            kind=prev['method'];mode,width=prev['mode'],prev['width'];mat=strengthen.make(i,l,r,p,q,mode,width,kind)
            encoded=(file.parent/prev['dual']).read_bytes();assert m.admin.sha(encoded)==prev['dual_sha'];c=json.loads(gzip.decompress(encoded));den=prev.get('denominator',2**22)
            try:val=high_precision.price(mat,c,den)
            except (IndexError,AssertionError):val=None
            if val is not None: offer(val,kind,c,den,'third-donor')
        if best[0]>B:
            kind='pair';mat=strengthen.make(i,l,r,p,q,mode,width,kind)
            v,c,den,dbg=high_precision.solve(mat,cache,B,elastic=True);offer(v,kind,c,den,'fresh')
        val,kind,c,den,provenance=best;hrec=dict(target=str(B),index=i,key=h['key'],l=l,r=r,p=str(p),q=str(q),mode=mode,width=width,method=kind,denominator=den,upper=str(val),accepted=val<=B,identity=token,source_for_selection=key,origin=provenance)
        if c is not None:
            raw=gzip.compress(m.admin.jsonbytes(c),mtime=0);dd=dest.with_suffix('.dual.json.gz');m.admin.atomic(dd,raw);hrec.update(dual=dd.name,dual_sha=m.admin.sha(raw))
        m.admin.atomic(dest,m.admin.jsonbytes(hrec));print(time.strftime('%H:%M:%S'),rank+1,'/',len(data['source_keys_current_envelope']),i,kind,val,hrec['accepted'],flush=True)
    print('BRIDGE REPLAY COMPLETE',token,flush=True)
if __name__=='__main__':
    assert __debug__;ap=argparse.ArgumentParser();ap.add_argument('--work',required=True,type=Path);o=ap.parse_args()
    with (m.HERE/'worker.lock').open('a') as lock:fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);run(o.work)
