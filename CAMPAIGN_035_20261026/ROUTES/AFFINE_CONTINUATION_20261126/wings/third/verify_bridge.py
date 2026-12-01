"""Freshly reconstruct exact numerical leaves and the closed western bridge union."""
import argparse,fcntl,gzip,json,sys
from fractions import Fraction as F
from pathlib import Path
import model as m,bridge_cover as geo,high_precision


def verify(work,precheck=False):
    m.initialize(work)
    import strengthen
    strengthen.init()
    _,chosen,gaps,_=geo.geometry()
    if gaps and not precheck:raise AssertionError(('incomplete bridge cover',gaps))
    if not gaps:m.native.cover.check_cover([z[:4] for z in chosen],geo.B,8650,8775,allow_overlaps=True)
    checked=m.HERE/'bridge'/'replayed';checked.mkdir(exist_ok=True)
    proof_duals=m.HERE/'bridge'/'proof-duals';proof_duals.mkdir(exist_ok=True)
    version=m.admin.sha(m.admin.jsonbytes({Path(mod.__file__).name:m.admin.sha(Path(mod.__file__).read_bytes()) for mod in (m,geo,high_precision,strengthen)}|{'verify_bridge.py':m.admin.sha(Path(__file__).read_bytes())}))
    out=[]
    for j,(l,r,p,q,eff,i,source,h) in enumerate(sorted(chosen,key=lambda x:(x[0],x[1],x[7].get('mode',0),x[2],x[6]))):
        assert 8650<=l<r<=8775 and F(1,2)<=p<q<=1 and eff<=geo.B
        if source.startswith('analytic-'):
            z=(F(313,500)+(q-F(1,2))/4 if source=='analytic-thinning' else max(F(5,8),F(17,16)-(F(l,10000)+p)/4));assert z<=geo.B
            out.append(dict(l=l,r=r,p=str(p),q=str(q),method=source,upper=str(z)));continue
        folder=(m.HERE/source).parent;raw=(m.HERE/source).read_bytes();hh=m.admin.sha(raw);assert json.loads(raw)==h
        prev=m.leaves[i];assert h['key']==prev['key']
        premise=geo.B if source.startswith('bridge/') else geo.T3
        m.T=premise;m.previous.TARGET=premise
        active=geo.B>=premise and F(h['upper'])<=geo.B;assert active
        kind=h['method'];mode,width=m.parameters(prev);mode=h.get('mode',mode);width=h.get('width',width);den=h.get('denominator',2**22)
        fact=dict(index=i,key=h['key'],l=l,r=r,p=str(p),q=str(q),mode=mode,width=width,method=kind,upper=h['upper'],premise=str(premise),receipt=source,sha256=hh,denominator=den,verifier=version)
        if h.get('dual'):
            packed=(folder/h['dual']).read_bytes();assert m.admin.sha(packed)==h['dual_sha'];fact.update(dual=str((folder/h['dual']).relative_to(m.HERE)),dual_sha=h['dual_sha'])
        if h.get('source_dual'):assert h['source_dual']==prev['dual'];fact['old_dual']=h['source_dual']
        cache=checked/(hh+'.json')
        record=None
        if cache.exists():
            old=json.loads(cache.read_bytes())
            if all(old.get(k)==v for k,v in fact.items()):record=old
        if record is None:
            if kind in ('thin','paid'):
                z,method=m.analytic(l,p,q);assert method==kind
            else:
                if kind in ('pair','oriented','extended'):
                    if 'extra_shas' in h:assert h['extra_shas']==strengthen.hashes
                    if 'pair_sha' in h:assert h['pair_sha']==strengthen.pair_hash
                    if 'orientation_shas' in h:assert h['orientation_shas']==strengthen.orientation_hashes
                    matrix=strengthen.make(i,l,r,p,q,mode,width,kind)
                else:matrix=m.system(i,l,r,p,q,kind,mode,width)
                cert=json.loads(gzip.decompress(packed)) if h.get('dual') else m.prior(i)
                z=high_precision.price(matrix,cert,den)
            assert z==F(h['upper'])<=geo.B,(source,z,h['upper'])
            record=dict(fact,portable_method=kind,portable_upper=str(z))
            if kind not in ('thin','paid'):
                if kind in ('extended','pair','oriented'):
                    for simpler in ('native','rich','density'):
                        simplified=m.system(i,l,r,p,q,simpler,mode,width)
                        trimmed=[[[j,x] for j,x in cert[0] if j<len(simplified[0])],[[j,x] for j,x in cert[1] if j<simplified[0].shape[1]-1]]
                        trimmed.extend([[[j,x] for j,x in part if j<len(block)] for part,block in zip(cert[2:-1],simplified[2])]);trimmed.append([[j,x] for j,x in cert[-1] if j<len(simplified[4][1])])
                        simplified_upper=high_precision.price(simplified,trimmed,den)
                        if simplified_upper<=geo.B:
                            cert=trimmed;record.update(portable_method=simpler,portable_upper=str(simplified_upper));break
                packed=gzip.compress(m.admin.jsonbytes(cert),mtime=0);digest=m.admin.sha(packed);pf=proof_duals/(digest+'.json.gz')
                if pf.exists():assert m.admin.sha(pf.read_bytes())==digest
                else:m.admin.atomic(pf,packed)
                record['portable_dual']=digest
            m.admin.atomic(cache,m.admin.jsonbytes(record))
        out.append(record)
        if (j+1)%25==0:print('Exact bridge',j+1,len(chosen),flush=True)
    summary=dict(complete=not gaps,target=str(geo.B),closed_coefficient=['173/200','351/400'],closed_density=['1/2','1'],identity=m.ident,verifier=version,leaves=out)
    m.admin.atomic(m.HERE/'bridge'/('precheck.json' if precheck else 'verified.json'),m.admin.jsonbytes(summary));print('BRIDGE CHECKED',len(out),'complete',not gaps,flush=True)
if __name__=='__main__':
    assert __debug__;a=argparse.ArgumentParser();a.add_argument('--work',type=Path,required=True);a.add_argument('--precheck',action='store_true');o=a.parse_args()
    with (m.HERE/'bridge'/'verify.lock').open('a') as lock:fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);verify(o.work,o.precheck)
