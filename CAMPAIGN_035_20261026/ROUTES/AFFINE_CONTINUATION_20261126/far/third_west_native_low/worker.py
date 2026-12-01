"""Exclusive native-only reconstruction of the three Fano-covered low gaps."""
import argparse
from collections import Counter
from fractions import Fraction as F
import gzip,hashlib,importlib.util,json,os,sys,time
from pathlib import Path
sys.dont_write_bytecode=True
HERE=Path(__file__).resolve().parent
CONT=HERE.parents[1]
WINGS=CONT/'wings'/'third'
sys.path.insert(0,str(WINGS))
import model as m
DELEG='03e76daeeaa037f4e3e63acc5423a18946ae659fa0b2a1325adadb8b972a36cf'
def run(o):
    assert __debug__
    contract=(HERE/'ASSIGNMENT.json').read_bytes()
    assert m.admin.sha(contract)==DELEG and contract==(WINGS/'delegated-sparse-native-low.json').read_bytes()
    spec=json.loads(contract);assert spec['domain']==[8650,8675,'1017/2000','17/32'] and spec['target']==str(m.T)
    boxes=[(l,r,F(a),F(b)) for l,r,a,b in spec['open_native_gaps']]
    assert len(boxes)==3
    m.initialize(o.work)
    assert spec['model_identity']==m.admin.sha(m.admin.jsonbytes(m.ident))
    from scipy.optimize._highspy._core import _Highs,HighsBasis,HighsBasisStatus
    _Highs.resetGlobalScheduler(True)
    from scipy import optimize
    original=optimize.linprog
    def one(*a,**kw):
        opts=dict(kw.pop('options',{}) or {});opts['threads']=1
        return original(*a,options=opts,**kw)
    optimize.linprog=one
    import strengthen as st,high_precision as hp
    st.init()
    exfile=CONT/'far/third_upper_delegated/extra_rows.py'
    loader=importlib.util.spec_from_file_location('native_lowwindow',exfile)
    ex=importlib.util.module_from_spec(loader);loader.loader.exec_module(ex)
    anchors=dict(delegation=DELEG,model=m.ident,additions=st.hashes,pair=st.pair_hash,orientation=st.orientation_hashes,
                 extensions={mod.__name__:m.admin.sha(Path(mod.__file__).read_bytes()) for mod in (ex,ex.joint,ex.pd,ex.cuts,ex.raw,ex.window,ex.localize)})
    idh=m.admin.sha(m.admin.jsonbytes(anchors))
    if (HERE/'inputs.json').exists():assert json.loads((HERE/'inputs.json').read_bytes())==anchors
    else:m.admin.atomic(HERE/'inputs.json',m.admin.jsonbytes(anchors))
    def matrix(l,r,p,q,mode,width):
        assert any(L<=l<r<=R and lo<=p<q<=hi for L,R,lo,hi in boxes)
        assert 8650<=l<r<=8675 and F(1017,2000)<=p<q<=F(17,32)
        assert mode in (25,36,40);assert F(width)>0 and (10000*F(width)).denominator==1
        a,b=F(l,10000),F(r,10000)
        ctx=m.context(l,r,mode,F(width))
        parts=m.native.refined.rows_at(ctx,m.profiles[2],a,b,p,q,m.T)
        mat=m.native.refined.matrix(parts,a,b,p,q,m.T)
        h=m.previous
        mat=h._rich_system(mat,mode,a,b,p,q,m.base,m.np)
        mat=h.density_rows.augment(mat,a,b,p,q,h.lex_rows)
        mat=st.tail.augment(mat,a,b,p,q,h.lex_rows)
        mat=st.raw.augment(mat,mode,a,b,p,q,h.lex_rows,h.density_rows)
        mat=st.budget.augment(mat,ctx[3],a,b,m.T)
        mat=st.pair.augment(mat,mode,a,b,p,q)
        mat=st.unsigned.augment(mat,mode,a,b,p,q,m.T)
        mat=st.oriented.augment(mat,mode,a,b,p,q,h.count_rows,h.lex_rows,h.density_rows)
        return ex.augment(mat,'common-window',mode,a,b,p,q,m.T,h.count_rows,h.lex_rows,h.density_rows,st.tail)
    def records():
        return [json.loads(f.read_bytes()) for f in sorted((HERE/'receipts').glob('*.json'))]
    def holes():
        rr=[(s['l'],s['r'],F(s['p']),F(s['q'])) for s in records()]
        return [z for box in boxes for z in m.missing(*box,rr)]
    if o.action=='verify':
        assert not holes()
        rr=records()
        for u in rr:
            assert u['identity']==idh and F(u['upper'])<=m.T
            mat=matrix(u['l'],u['r'],F(u['p']),F(u['q']),u['mode'],u['width'])
            bits=(HERE/u['dual']).read_bytes();assert m.admin.sha(bits)==u['dual_sha']
            assert hp.price(mat,json.loads(gzip.decompress(bits)),u['denominator'])==F(u['upper'])
        out=dict(target=str(m.T),identity=idh,assignment=DELEG,domain=spec['domain'],covered_gaps=spec['open_native_gaps'],complete=True,
                 max_upper=str(max(F(v['upper']) for v in rr)),leaves=rr,verifier=m.admin.sha(Path(__file__).read_bytes()))
        m.admin.atomic(HERE/'complete.json',m.admin.jsonbytes(out));print('VERIFIED',len(boxes),len(rr),out['max_upper']);return
    sys.path.insert(0,str(CONT/'matched/stronger'));import pruned_discovery
    cache={};trace=HERE/'attempts.jsonl';previous=set()
    if trace.exists():
        for line in trace.read_bytes().splitlines():
            v=json.loads(line)
            if F(v['upper'])>m.T:previous.add(tuple(v['signature']))
    def attempt(l,r,p,q,level):
        sig=(l,r,str(p),str(q),o.mode,str(o.width))
        if sig not in previous:
            mat=matrix(l,r,p,q,o.mode,o.width)
            reduced,ids,stats=pruned_discovery.prune(mat,propagate=True,dominance=True)
            print('Full',time.strftime('%H:%M:%S'),sig,stats['input'],stats['retained'],flush=True)
            val,cert,den,diag=hp.solve(reduced,cache,m.T,elastic=False)
            cert=pruned_discovery.lift(cert,ids);assert hp.price(mat,cert,den)==val
            bits=gzip.compress(m.admin.jsonbytes(cert),mtime=0);digest=m.admin.sha(bits)
            if val<=m.T:
                dp=HERE/'duals'/(digest+'.json.gz');m.admin.atomic(dp,bits)
                record=dict(l=l,r=r,p=str(p),q=str(q),mode=o.mode,width=str(o.width),upper=str(val),denominator=den,dual=str(dp.relative_to(HERE)),dual_sha=digest,identity=idh,method='common-window',target=str(m.T))
                path=HERE/'receipts'/(m.admin.sha(m.admin.jsonbytes(sig))[:24]+'.json');m.admin.atomic(path,m.admin.jsonbytes(record))
            with trace.open('ab') as fp:fp.write(m.admin.jsonbytes(dict(signature=sig,upper=str(val),denominator=den,diag=diag)));fp.flush();os.fsync(fp.fileno())
            print('PASS' if val<=m.T else 'OPEN',time.strftime('%H:%M:%S'),sig,val,flush=True)
            if val<=m.T:return True
            previous.add(sig)
        if level==0:return False
        if r-l>=4:c=(l+r)//2;a=attempt(l,c,p,q,level-1);b=attempt(c,r,p,q,level-1)
        else:c=(p+q)/2;a=attempt(l,r,p,c,level-1);b=attempt(l,r,c,q,level-1)
        return a and b
    for l,r,p,q in holes():attempt(l,r,p,q,o.depth)
    uncovered=holes();m.admin.atomic(HERE/'progress.json',m.admin.jsonbytes(dict(target=str(m.T),gaps=[[l,r,str(p),str(q)] for l,r,p,q in uncovered],accepted=len(records()))))
    print('remaining',len(uncovered),flush=True)
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('action',choices=['solve','verify']);ap.add_argument('--work',type=Path,required=True)
    ap.add_argument('--mode',type=int,default=36);ap.add_argument('--width',type=F,default=F(1,250));ap.add_argument('--depth',type=int,default=0)
    run(ap.parse_args())
