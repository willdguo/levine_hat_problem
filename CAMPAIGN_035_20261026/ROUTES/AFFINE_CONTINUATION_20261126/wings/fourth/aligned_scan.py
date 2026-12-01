"""Rebuild the frozen previous matrix and test coefficient-aligned interval prices."""
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
from unittest.mock import patch
from zipfile import ZipFile
import argparse,fcntl,gzip,importlib.util,json,pickle,sys,time
import scan as s, row_transfer as transfer

def compute(o):
    book,pricenew=s.setup(o.work);ex=s.prior.admin.verified_experiments(o.work)
    rawprofile=(o.work/'profiles.pkl').read_bytes();assert s.sha(rawprofile)==s.prior.PROFILE
    sp=importlib.util.spec_from_file_location('old_west_alignment_oracle',s.OLD/'western_oracle.py');original=importlib.util.module_from_spec(sp);sp.loader.exec_module(original)
    assert original.T==s.PREM
    profiles=pickle.loads(rawprofile);priceold,_=original.create(ex,profiles,book['rows'])
    import r26_adaptive_dense as native
    source_prepare=native.refined.prepare
    @lru_cache(maxsize=4)
    def common_context(m,n,width,mode):
        return source_prepare(*profiles,m,n,width,mode)
    # Both oracle instances construct their physical context from this exact same
    # source profile and its context is independent of the score premise.
    def prepare(*args):
        assert len(args)==9
        return common_context(*args[-4:])
    native.refined.prepare=prepare
    import r26_conditional_verify as base,high_precision as hp
    sys.path.insert(0,str(s.CONT/'far/middle_stronger'))
    import separable
    ys=importlib.util.spec_from_file_location('western_next_repair',s.HERE/'repair.py');repm=importlib.util.module_from_spec(ys);ys.loader.exec_module(repm);status=repm.status
    rd=s.HERE/'aligned-attempts';rd.mkdir(exist_ok=True);ds=s.HERE/'duals';ds.mkdir(exist_ok=True);rs=s.HERE/'repairs';rs.mkdir(exist_ok=True)
    oldz=ZipFile(s.OLD/'western_certificates.zip')
    physical=[]
    for i,h in enumerate(book['leaves']):
        if h['method'].startswith('analytic'):continue
        seedfile=s.HERE/'receipts'/(s.sha(s.js(h))+'.json')
        if not seedfile.exists():continue
        seed=json.loads(seedfile.read_bytes())
        if seed['passes'] or (rd/(str(i)+'.json')).exists():continue
        physical.append((i,h,seed))
    # Big losses indicate incorrect row-index correspondence after a change of premise.
    physical.sort(key=lambda item:(item[1]['l'],item[1]['r'],item[1].get('mode',0),-float(F(item[2]['upper']))))
    if o.only is not None:physical=[z for z in physical if z[0] in o.only]
    for count,(i,h,seed) in enumerate(physical,1):
        olddual=oldz.read('duals/'+h['dual']+'.json.gz') if h.get('dual') else None
        def capture(fn,doc):
            value={}
            def get(sys,cert):value.update(sys=sys,cert=cert);return F(0)
            with patch.object(base,'certify',get):fn(doc,olddual)
            return value
        a=capture(priceold,h);b=capture(pricenew,h);cert=transfer.map_certificate(a['sys'],b['sys'],a['cert']);den=h['denominator']
        if cert is None:continue
        u=hp.price(b['sys'],cert,den)
        if u>s.T:
            scaled=transfer.map_certificate(a['sys'],b['sys'],a['cert'],scale_rows=True)
            trial=hp.price(b['sys'],scaled,den)
            if trial<u:u,cert=trial,scaled
        old=F(seed['upper'])
        if o.local and u>s.T:
            if old<u:
                cert=s.fit(a['cert'],b['sys']);u=hp.price(b['sys'],cert,den)
            standard=2**22
            localseed=cert if den==standard else [[[j,round(F(w*standard,den))] for j,w in v] for v in cert]
            with patch.object(base,'MULTIPLIER',standard):
                alt,new_cert,_=separable.search(b['sys'],localseed,s.T)
            assert hp.price(b['sys'],new_cert,standard)==alt
            if alt<u:u,cert,den=alt,new_cert,standard
        tag=s.sha(s.js(['aligned',i,seed['from_sha']]))
        raw=gzip.compress(s.js(cert),mtime=0);dig=s.sha(raw)
        if u<old:
            path=ds/(dig+'.json.gz')
            if not path.exists():s.atomic(path,raw)
        rec=dict(from_leaf=i,before=str(old),after=str(u),improved=u<old,passes=u<=s.T)
        if u<old:rec.update(dual_sha=dig,denominator=den)
        s.atomic(rd/(str(i)+'.json'),s.js(rec))
        if u<=s.T:
            candidate={k:v for k,v in h.items() if k not in ('dual','upper')};candidate.update(upper=str(u),dual_sha=dig,dual=dig,denominator=den)
            s.atomic(rs/(tag+'.json'),s.js(dict(target=str(s.T),candidate=candidate,source=rec)))
        if count%10==0 or u<=s.T:print('ALIGNED',count,len(physical),i,float(old),float(u),u<=s.T,flush=True)
    status()
if __name__=='__main__':
 p=argparse.ArgumentParser();p.add_argument('--work',required=True,type=Path);p.add_argument('--only',nargs='+',type=int);p.add_argument('--local',action='store_true');o=p.parse_args()
 with (s.HERE/'worker.lock').open('a') as f:fcntl.flock(f,fcntl.LOCK_EX|fcntl.LOCK_NB);compute(o)
