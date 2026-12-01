"""Fixed two-rectangle delegation and identical third-wing matrix layers."""
from fractions import Fraction as F
from pathlib import Path
import gzip,hashlib,json,sys,importlib.util
sys.dont_write_bytecode=True
HERE=Path(__file__).resolve().parent
CONT=HERE.parent
WINGS=CONT/'wings/third'
SRC=CONT/'far/third_upper_delegated'
WEST=CONT/'far/third_upper_west'
sys.path.insert(0,str(WINGS))
import model as m

DELEGATION='a5b0a1a4e2a60cbe4a4f7fe457856ce8605c34eadd6992f7d610f99220fc00c6'
DOMAINS=((8725,8775,F(9,16),F(5,8)),(8725,8775,F(27,32),F(7,8)))
EXTRA_CORE='aaf09156c6573c818889a106d30e95079cd64281e58db9988095b89b4332d5fb'

def initialize(work):
    global ids,identity,baseline,shared,hp,extra,joint
    raw=(HERE/'ASSIGNMENT.json').read_bytes();assert m.admin.sha(raw)==DELEGATION
    assert raw==(WINGS/'delegated-cut-range.json').read_bytes()
    d=json.loads(raw);m.initialize(work);identity=m.admin.sha(m.admin.jsonbytes(m.ident))
    assert identity==d['source_inputs'] and d['bundle']==m.BUNDLE and F(d['target'])==m.T
    ids=d['indices'];assert len(set(ids))==len(ids)==18
    assert tuple((l,r,F(p),F(q)) for l,r,p,q in d['domains'])==DOMAINS
    for i in ids:
        l,r,p,q=m.rect(m.leaves[i])
        assert any(a<=l<r<=b and c<=p<q<=e for a,b,c,e in DOMAINS)
    for box in DOMAINS:assert not m.missing(*box,[m.rect(m.leaves[i]) for i in ids])
    import strengthen as shared
    import high_precision as hp
    shared.init()
    f=SRC/'extra_rows.py';assert m.admin.sha(f.read_bytes())==EXTRA_CORE
    spec=importlib.util.spec_from_file_location('cut_range_extra_rows',f)
    extra=importlib.util.module_from_spec(spec);spec.loader.exec_module(extra)
    joint=extra.joint
    modules=(shared,hp,extra,extra.joint,extra.pd,extra.cuts,extra.raw,extra.window,extra.localize,shared.unsigned,shared.oriented,shared.tail,shared.raw,shared.budget,shared.pair)
    manifest=dict(assignment=DELEGATION,target=str(m.T),identity=identity,source=m.ident,
        modules={str(Path(h.__file__).relative_to(CONT)):m.admin.sha(Path(h.__file__).read_bytes()) for h in modules})
    dest=HERE/'inputs.json'
    if dest.exists():assert json.loads(dest.read_bytes())==manifest
    else:m.admin.atomic(dest,m.admin.jsonbytes(manifest))
    out=HERE/'inherited.json'
    if not out.exists():
        rows=[]
        for kind in ('scan','accepted'):
            for f in sorted((WINGS/kind).glob('*.json')):
                h=json.loads(f.read_bytes())
                if h.get('index') not in ids or not h.get('accepted'):continue
                assert h['identity']==identity and F(h['upper'])<=m.T
                z=dict(source=kind,file=f.name,sha=m.admin.sha(f.read_bytes()),row=h)
                if h.get('dual'):
                    data=(f.parent/h['dual']).read_bytes()
                    assert m.admin.sha(data)==h['dual_sha']
                    copied=HERE/'inherited_duals'/(h['dual_sha']+'.json.gz')
                    m.admin.atomic(copied,data)
                    z['frozen_dual']=copied.relative_to(HERE).as_posix()
                rows.append(z)
        m.admin.atomic(out,m.admin.jsonbytes(rows))
    baseline=json.loads(out.read_bytes())
    for h in baseline:
        assert m.admin.sha(m.admin.jsonbytes(h['row']))==h['sha']
        if 'frozen_dual' in h:assert m.admin.sha((HERE/h['frozen_dual']).read_bytes())==h['row']['dual_sha']


def matrix(i,l,r,p,q,kind,mode,width,parents=None):
    assert i in ids
    if kind not in extra.LEVELS:return shared.make(i,l,r,p,q,mode,width,kind) if kind in ('extended','pair') else m.system(i,l,r,p,q,kind,mode,width)
    a,b=F(l,10000),F(r,10000)
    mat=shared.make(i,l,r,p,q,mode,width,'oriented')
    if parents is None:
        return extra.augment(mat,kind,mode,a,b,p,q,m.T,m.previous.count_rows,m.previous.lex_rows,m.previous.density_rows,shared.tail)
    parents['oriented']=mat
    if kind=='oriented':return mat
    mat=joint.augment(mat,mode,a,b,p,q,m.previous.count_rows,m.previous.lex_rows,m.previous.density_rows,shared.tail);parents['joint-oriented']=mat
    if kind=='joint-oriented':return mat
    mat=extra.pd.augment(mat,a,b,p,q,m.previous.count_rows);parents['pd-joint']=mat
    if kind=='pd-joint':return mat
    mat=extra.cuts.augment(mat,mode,a,b,joint);parents['matched-cut']=mat
    if kind=='matched-cut':return mat
    mat=extra.raw.augment(mat,mode,a,b,joint);parents['raw-signed']=mat
    if kind=='raw-signed':return mat
    return extra.window.augment(mat,a,b,m.T,F(1,10**8),extra.localize)


def coordinates(h):return h['l'],h['r'],F(h['p']),F(h['q'])

def records():
    a=[(h['source'],h['row']) for h in baseline]
    for f in sorted((HERE/'receipts').glob('*.json')):
        row=json.loads(f.read_bytes());assert row['identity']==identity and row['index'] in ids
        a.append(('local',row))
    return a

def missing(rows):
    rects=[coordinates(x) for _,x in rows]
    return [g for dom in DOMAINS for g in m.missing(*dom,rects)]

def snap(rows):
    boxes=[coordinates(h) for _,h in rows];holes=missing(rows)
    op=[i for i in ids if m.missing(*m.rect(m.leaves[i]),boxes)]
    ratio=sum(F(r-l,10000)*(q-p) for l,r,p,q in holes)/sum(F(r-l,10000)*(q-p) for l,r,p,q in DOMAINS)
    state=dict(target=str(m.T),indices=len(ids),covered=len(ids)-len(op),local_count=sum(k=='local' for k,_ in rows),open_indices=op,
        gaps=[[l,r,str(p),str(q)] for l,r,p,q in holes],uncovered_fraction=str(ratio))
    m.admin.atomic(HERE/'progress.json',m.admin.jsonbytes(state));return state

def publish(rows,i,l,r,p,q,kind,mode,width,ub,cert=None,den=2**22):
    assert i in ids and ub<=m.T
    h=dict(index=i,key=m.leaves[i]['key'],l=l,r=r,p=str(p),q=str(q),method=kind,mode=mode,width=width,
           upper=str(ub),denominator=den,target=str(m.T),identity=identity,accepted=True,assignment=DELEGATION,
           construction=m.admin.sha((HERE/'inputs.json').read_bytes()))
    if cert is not None:
        data=gzip.compress(m.admin.jsonbytes(cert),mtime=0);digest=m.admin.sha(data);dst=HERE/'duals'/(digest+'.json.gz')
        m.admin.atomic(dst,data);h.update(dual=str(dst.relative_to(HERE)),dual_sha=digest)
    sig=m.admin.sha(m.admin.jsonbytes([i,l,r,str(p),str(q),kind,mode,str(width)]))[:26]
    m.admin.atomic(HERE/'receipts'/(sig+'.json'),m.admin.jsonbytes(h));rows.append(('local',h))
