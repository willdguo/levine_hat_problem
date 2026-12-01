"""Replay accepted old and upgraded leaves with complete (M,p) coverage checks."""
import argparse,fcntl,gzip,json
from fractions import Fraction as F
from pathlib import Path
import model as m


def verify(work,fresh,precheck=False):
    import dependencies,density_rows,optional_rows
    m.setup(work);old=m.old_receipts();new=m.rich_receipts();chosen=[];holes={}
    verifiers={x.name:m.common.sha(x.read_bytes()) for x in (Path(__file__),Path(dependencies.__file__),Path(density_rows.__file__),Path(optional_rows.__file__))}
    verification_id=m.common.sha(m.common.jsonbytes(verifiers))
    captured=[];original_matrix=m.native.refined.matrix
    def expose_native(*args,**kwargs):
        value=original_matrix(*args,**kwargs);captured[:]=[value];return value
    m.native.refined.matrix=expose_native
    candidates=[(k,*rec) for k in m.bounds for rec in old[k]+new[k]]
    geometry=[rec[1:] for rec in candidates]
    gaps=m.missing(8650,8900,F(1,2),F(1),geometry)
    if gaps:
        m.common.atomic(m.HERE/'holes.json',m.common.jsonbytes([[a,b,str(c),str(d)] for a,b,c,d in gaps]));print('global geometry incomplete',len(gaps),'gap rectangles',flush=True)
        if not precheck:return False
    selected=set();endpoints=sorted({x for k,a,b,*_ in candidates for x in (a,b)}|{8650,8900})
    for left,right in zip(endpoints,endpoints[1:]):
        eligible=[(i,rec) for i,rec in enumerate(candidates) if rec[1]<=left<right<=rec[2]]
        cursor=F(1,2)
        while cursor<1:
            possible=[(i,rec) for i,rec in eligible if rec[3]<=cursor<rec[4]]
            if not possible:
                assert precheck
                cursor=min([rec[3] for _,rec in eligible if rec[3]>cursor]+[F(1)]);continue
            i,rec=max(possible,key=lambda v:(v[1][4],v[1][7]['method'] in ('thin','paid'),v[0] in selected,v[1][5:7]));selected.add(i);cursor=rec[4]
    chosen=[rec for i,rec in enumerate(candidates) if i in selected]
    if not gaps:m.native.cover.check_cover([(a,b,p,q) for k,a,b,p,q,src,fn,h in chosen],m.T,8650,8900,allow_overlaps=True)
    checked=m.HERE/'replayed';checked.mkdir(exist_ok=True);leaves=[]
    for index,(k,l,r,p,q,src,fn,h) in enumerate(sorted(chosen,key=lambda v:(v[1],v[2],m.archive[v[0]][0],v[3]))):
        folder=m.OLD if src=='old' else m.DATA;doc=(folder/fn).read_bytes();hh=m.common.sha(doc)
        path=checked/(hh+'.json');method=h['method'];u=F(h['upper'])
        dep_path=checked/(hh+'.families.json')
        expected=dict(receipt=hh,key=k,l=l,r=r,p=str(p),q=str(q),upper=str(u),target=str(m.T),identity=m.common.sha(m.common.jsonbytes(m.identity)),verifier=verification_id,method=method,dual_sha=h.get('dual_sha'))
        if not path.exists() or not dep_path.exists() or fresh or json.loads(path.read_bytes())!=expected:
            if method in ('thin','paid'):
                ub,which=m.analytic(l,p,q);assert which==method
            elif src=='new':
                mat=m.make(k,l,r,p,q,h['mode'],h['width']);assert method in ('rich','density','extended')
                if method=='extended':
                    assert h['optional_sha']==optional_rows.digest(m)
                    mat=optional_rows.augment(mat,m,l,r,p,q,h['mode'],h['width'])
                if method=='density':
                    assert h['density_sha']==m.common.sha(Path(density_rows.__file__).read_bytes())
                    mat=density_rows.augment(mat,F(l,10000),F(r,10000),p,q,m.lex_rows)
                data=(folder/h['dual']).read_bytes();assert m.common.sha(data)==h['dual_sha'];cert=json.loads(gzip.decompress(data));ub=m.base.certify(mat,cert)
            else:
                mat=m.make(k,l,r,p,q,rich=False)
                if method=='archive':cert=m.archive[k][1][1]
                else:
                    if method=='matched':mat=m.matched_rows.augment_native(mat,m.archive[k][0][0],F(l,10000),F(r,10000),p,q,m.T)
                    else:assert method=='native'
                    data=(folder/h['dual']).read_bytes();assert m.common.sha(data)==h['dual_sha'];cert=json.loads(gzip.decompress(data))
                ub=m.base.certify(mat,cert)
            assert ub==u<=m.T
            if method in ('thin','paid'):dep={'analytic':method}
            else:
                mode,width=(h['mode'],h['width']) if src=='new' else m.archive[k][0]
                dep=dependencies.inspect(k,l,r,p,q,mode,width,mat,cert,hh,method,captured[0])
            m.common.atomic(dep_path,m.common.jsonbytes(dep))
            m.common.atomic(path,m.common.jsonbytes(expected))
        recorded=json.loads(path.read_bytes());assert recorded==expected
        leaves.append(dict(key=k,l=l,r=r,p=str(p),q=str(q),kind=method,source=src,file=fn,sha256=hh,upper=str(u),families=json.loads(dep_path.read_bytes())))
        if (index+1)%30==0:print('Verified',index+1,len(chosen),flush=True)
    record=dict(input=m.identity,verification=verifiers,complete_geometry=not bool(gaps),closed_domain=['173/200','89/100','1/2','1'],originals=590,leaves=leaves,
                max_upper=str(max(F(h['upper']) for h in leaves)),counts=dict(__import__('collections').Counter(h['kind'] for h in leaves)))
    name='precheck.json' if precheck else 'verified.json'
    m.common.atomic(m.HERE/name,m.common.jsonbytes(record));print('Repriced',len(leaves),record['max_upper'],'complete' if not gaps else 'partial',flush=True);return not bool(gaps)

if __name__=='__main__':
    assert __debug__
    ap=argparse.ArgumentParser();ap.add_argument('--work',type=Path,required=True);ap.add_argument('--fresh',action='store_true');ap.add_argument('--precheck',action='store_true');o=ap.parse_args()
    with (m.HERE/'replay.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);verify(o.work,o.fresh,o.precheck)
