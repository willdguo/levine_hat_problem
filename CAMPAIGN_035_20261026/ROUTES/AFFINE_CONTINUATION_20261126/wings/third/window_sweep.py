"""Apply the independently tested third-stage normalized/window systems to the western band."""
import argparse,fcntl,gzip,importlib.util,json,os,sys,time
from fractions import Fraction as F
from pathlib import Path
import model as m
import fano_geometry

WINGS=m.HERE;CONT=m.CONT;HERE=WINGS/'window';ORIGIN=CONT/'far/third_upper_delegated'

def load(name,path):
    s=importlib.util.spec_from_file_location(name,path);module=importlib.util.module_from_spec(s);s.loader.exec_module(module);return module


def initialize(work):
    global identity,ids,shared,hp,extra,ext_hashes
    HERE.mkdir(exist_ok=True);(HERE/'duals').mkdir(exist_ok=True);(HERE/'receipts').mkdir(exist_ok=True)
    m.initialize(work);identity=m.admin.sha(m.admin.jsonbytes(m.ident))
    import strengthen as shared
    import high_precision as hp
    shared.init();extra=load('western_stronger_rows',ORIGIN/'extra_rows.py')
    ext_hashes={Path(z.__file__).name:m.admin.sha(Path(z.__file__).read_bytes()) for z in (extra,extra.joint,extra.pd,extra.cuts,extra.raw,extra.window,extra.localize)}
    exclude=set(json.loads((WINGS/'delegated-handoff-block.json').read_bytes())['indices']);exclude.add(json.loads((WINGS/'delegated-handoff.json').read_bytes())['index'])
    exclude.update(json.loads((WINGS/'delegated-root.json').read_bytes())['indices'])
    exclude.update(json.loads((WINGS/'delegated-sparse-extension.json').read_bytes())['indices'])
    exclude.update(json.loads((WINGS/'delegated-handoff-next.json').read_bytes())['indices'])
    exclude.update(json.loads((WINGS/'delegated-central-new.json').read_bytes())['indices'])
    exclude.update(json.loads((WINGS/'delegated-cut-range.json').read_bytes())['indices'])
    ids=[i for i,h in enumerate(m.leaves) if h['r']<=8775 and i not in exclude]
    terms=dict(target=str(m.T),source_input=identity,ids=ids,additions=ext_hashes,extra=shared.hashes,orientation=shared.orientation_hashes,pair=shared.pair_hash)
    f=HERE/'input.json'
    if f.exists():
        old=json.loads(f.read_bytes());assert all(old[k]==v for k,v in terms.items() if k!='ids') and set(ids)<=set(old['ids'])
        if old['ids']!=ids:m.admin.atomic(HERE/'active-input.json',m.admin.jsonbytes(terms))
    else:m.admin.atomic(f,m.admin.jsonbytes(terms))


def coordinates(h):return h['l'],h['r'],F(h['p']),F(h['q'])


def matrix(i,l,r,p,q,kind,mode,width,parents=None):
    if kind not in extra.LEVELS:return shared.make(i,l,r,p,q,mode,width,kind)
    mat=shared.make(i,l,r,p,q,mode,width,'oriented');a,b=F(l,10000),F(r,10000)
    if parents is not None:parents['oriented']=mat
    if kind=='oriented':return mat
    mat=extra.joint.augment(mat,mode,a,b,p,q,m.previous.count_rows,m.previous.lex_rows,m.previous.density_rows,shared.tail)
    if parents is not None:parents['joint-oriented']=mat
    if kind=='joint-oriented':return mat
    mat=extra.pd.augment(mat,a,b,p,q,m.previous.count_rows)
    if parents is not None:parents['pd-joint']=mat
    if kind=='pd-joint':return mat
    mat=extra.cuts.augment(mat,mode,a,b,extra.joint)
    if parents is not None:parents['matched-cut']=mat
    if kind=='matched-cut':return mat
    mat=extra.raw.augment(mat,mode,a,b,extra.joint)
    if parents is not None:parents['raw-signed']=mat
    if kind=='raw-signed':return mat
    assert kind=='common-window';mat=extra.window.augment(mat,a,b,m.T,F(1,10**8),extra.localize)
    if parents is not None:parents['common-window']=mat
    return mat


def records():
    rows=[]
    for source in ('scan','accepted','local'):
        p=HERE/'receipts' if source=='local' else WINGS/source
        for f in sorted(p.glob('*.json')):
            h=json.loads(f.read_bytes());
            if h.get('index') not in ids or not h.get('accepted'):continue
            assert h['identity']==identity and F(h['upper'])<=m.T
            if h.get('dual'):
                filepath=HERE/h['dual'] if source=='local' else p/h['dual'];assert m.admin.sha(filepath.read_bytes())==h['dual_sha']
            rows.append((source,h))
    for h in fano_geometry.regions():
        if F(h['score'])<=m.T:rows.append(('fano',{**h,'index':-1,'method':'fano'}))
    rows.append(('fano',dict(l=8659,r=8662,p='33/64',q='133/256',index=-1,method='fano')))
    return rows


def snap(rows):
    rects=[coordinates(h) for _,h in rows]
    open_ids=[i for i in ids if m.missing(*m.rect(m.leaves[i]),rects)]
    holes=m.missing(8650,8775,F(1,2),F(1),rects);area=sum((b-a)*(v-u) for a,b,u,v in holes)/F(125,2)
    result=dict(target=str(m.T),covered=len(ids)-len(open_ids),indices=len(ids),open_ids=open_ids,gaps=[[a,b,str(u),str(v)] for a,b,u,v in holes],uncovered_fraction=str(area));m.admin.atomic(HERE/'geometry.json',m.admin.jsonbytes(result));return result


def publish(rows,i,l,r,p,q,kind,mode,width,u,cert=None,den=2**22):
    assert i in ids and u<=m.T
    rec=dict(index=i,key=m.leaves[i]['key'],l=l,r=r,p=str(p),q=str(q),method=kind,mode=mode,width=str(width),upper=str(u),denominator=den,target=str(m.T),identity=identity,accepted=True)
    if kind in extra.LEVELS:rec['row_sources']=ext_hashes
    if kind=='common-window':rec['score_window']='1/100000000'
    if cert:
        raw=gzip.compress(m.admin.jsonbytes(cert),mtime=0);hs=m.admin.sha(raw);d=HERE/'duals'/(hs+'.json.gz')
        if d.exists():assert m.admin.sha(d.read_bytes())==hs
        else:m.admin.atomic(d,raw)
        rec.update(dual=str(d.relative_to(HERE)),dual_sha=hs)
    path=HERE/'receipts'/(m.admin.sha(m.admin.jsonbytes([i,l,r,str(p),str(q),mode,width,kind]))[:28]+'.json')
    if path.exists():assert json.loads(path.read_bytes())['upper']==str(u)
    else:m.admin.atomic(path,m.admin.jsonbytes(rec))
    rows.append(('local',rec))


def main(o):
    sys.path.insert(0,str(ORIGIN));engine=load('shared_upper_search',ORIGIN/'search.py');engine.s=sys.modules[__name__];engine.m=m
    if o.mode is not None:
        # Read only the previously sealed selection; no mathematical search uses this test.
        from zipfile import ZipFile
        prev=json.loads(ZipFile(m.PREVIOUS/'certificates.zip').read('leaves.json'))['leaves']
        old=json.loads(gzip.decompress(next((o.work/'tree').rglob('r31_signed_upper_wing.json.gz')).read_bytes()))
        chosen=[i for i,h in enumerate(prev) if int(h.get('mode',old[h['key']][0][0]))==o.mode]
        o.indices=','.join(map(str,chosen))
    engine.run(o)
if __name__=='__main__':
    assert __debug__;a=argparse.ArgumentParser();a.add_argument('--work',type=Path,required=True);a.add_argument('--stage',choices=['fixed','full'],default='full');a.add_argument('--kind',choices=['oriented','joint-oriented','pd-joint','matched-cut','raw-signed','common-window'],default='common-window');a.add_argument('--grid',type=int,default=0);a.add_argument('--density',type=int,default=0);a.add_argument('--only',type=int);a.add_argument('--mode',type=int);a.add_argument('--indices');a.add_argument('--box',nargs=4);a.add_argument('--upgrade',action='store_true');a.add_argument('--pad',action='store_true');o=a.parse_args()
    with (WINGS/'worker.lock').open('a') as f:fcntl.flock(f,fcntl.LOCK_EX|fcntl.LOCK_NB);main(o)
