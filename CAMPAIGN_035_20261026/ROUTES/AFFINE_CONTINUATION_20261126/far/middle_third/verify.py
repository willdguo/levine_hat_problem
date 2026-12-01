"""Fresh rational verification of the full 201/320 middle-wing claim."""
import argparse
from collections import Counter,defaultdict
from fractions import Fraction as F
import gzip,json,sys
from pathlib import Path

sys.dont_write_bytecode=True
import model as m


def verify(work):
    assert __debug__
    m.setup(work)
    grouped=defaultdict(list)
    for filename in (m.HERE/'receipts').glob('*.json'):
        h=json.loads(filename.read_bytes())
        assert h['target']==str(m.TARGET) and F(h['upper'])<=m.TARGET
        l,r,p,q=h['l'],h['r'],F(h['p']),F(h['q'])
        k=h['key'];ol,orr,op,oq=m.bounds[k]
        assert ol<=l<r<=orr and op<=p<q<=oq
        grouped[k].append((l,r,p,q,h,filename))
    chosen={}
    for key,(ll,rr,p0,q0) in m.bounds.items():
        cells=grouped[key]
        cuts=sorted({ll,rr}|{x for l,r,p,q,h,f in cells for x in (l,r)})
        for l,r in zip(cuts,cuts[1:]):
            active=[x for x in cells if x[0]<=l<r<=x[1]]
            cursor=p0
            while cursor<q0:
                valid=[x for x in active if x[2]<=cursor<x[3]]
                assert valid,(key,l,r,cursor)
                leaf=max(valid,key=lambda x:(x[3],x[4]['method'] in ('thin','paid'),x[5].name))
                chosen[leaf[5].name]=leaf;cursor=leaf[3]
    cells=sorted(chosen.values(),key=lambda x:(x[0],x[1],m.original[x[4]['key']][0],x[2],x[3]))
    m.native.cover.check_cover([row[:4] for row in cells],m.TARGET,8900,9120,allow_overlaps=True)
    selected=[]
    for i,(l,r,p,q,h,path) in enumerate(cells):
        key,method=h['key'],h['method']
        if method=='previous':
            source=m.old[h['source_index']]
            assert (source['key'],source['l'],source['r'],F(source['p']),F(source['q']))==(key,l,r,p,q)
            kind,cert=m.previous(source)
            if cert is None:
                ub,name=m.analytic(l,p,q);assert name==h['previous_kind']
            else:
                assert kind==h['previous_kind']
                ub=m.base.certify(m.make(key,l,r,p,q,kind),cert)
        elif method in ('thin','paid'):
            ub,name=m.analytic(l,p,q);assert name==method
        else:
            assert method=='custom'
            data=(m.HERE/'duals'/h['dual']).read_bytes()
            assert m.digest(data)==h['dual_sha256']
            sys0=m.make(key,l,r,p,q,h['model'],h['mode'],h['width'])
            ub=m.base.certify(sys0,json.loads(gzip.decompress(data)))
        assert ub==F(h['upper'])<=m.TARGET,(h,ub)
        selected.append(dict(h,receipt=path.name,receipt_sha256=m.digest(path.read_bytes())))
        if (i+1)%35==0:
            print('Verified',i+1,len(cells),flush=True)
    result=dict(identity=m.identity,complete=True,domain=['89/100','114/125','1/2','1'],
                originals=len(m.original),previous_leaves=len(m.old),leaves=selected,
                counts=dict(Counter(h['method'] for h in selected)),
                max_upper=str(max(F(h['upper']) for h in selected)),
                model_sha256=m.digest(Path(m.__file__).read_bytes()),
                verifier_sha256=m.digest(Path(__file__).read_bytes()))
    m.put(m.HERE/'verified.json',m.content(result))
    print('VERIFIED',len(m.original),len(cells),result['counts'],result['max_upper'],flush=True)
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--work',required=True,type=Path)
    verify(ap.parse_args().work)
