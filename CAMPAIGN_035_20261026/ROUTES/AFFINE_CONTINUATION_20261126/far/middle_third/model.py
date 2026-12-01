"""Exact local systems for 201/320 on the middle coefficient band."""
from collections import defaultdict
from fractions import Fraction as F
from functools import lru_cache
import gzip,hashlib,json,os,pickle,sys
from pathlib import Path

HERE=Path(__file__).resolve().parent
CONT=HERE.parents[1]
PREVIOUS=HERE.parent/'middle_stronger'
TARGET=F(201,320)
PIN='51b697fce5d26401c8dc0ab347434a75cc94a484'
ARCHIVE_SHA='d811feb58bf5bf20bb834216ed7beaf1c18ff5fb333830d7d4cda4a2fbb6382d'
PROFILE_SHA='912d620962ce1577b918e0290ecdd1821c1b7fca708e3f28910c176c2e90d689'
OLD_PROOF='b7d583b1691b9d49fe2bde1a75c104b52a0b89d9ac69751dd11c5eb4e896bf5d'
def digest(data):
    return hashlib.sha256(data).hexdigest()
def content(data):
    return (json.dumps(data,sort_keys=True,separators=(',',':'))+'\n').encode()
def put(path,data):
    pending=path.with_name(path.name+'.pending')
    with pending.open('wb') as stream:
        stream.write(data);stream.flush();os.fsync(stream.fileno())
    pending.replace(path)
def setup(work):
    global np,base,native,profiles,original,bounds,old,matched,count_rows,lex_rows,density_rows,identity
    for var in ('OMP_NUM_THREADS','OPENBLAS_NUM_THREADS','VECLIB_MAXIMUM_THREADS','HIGHS_THREADS'):
        os.environ[var]='1'
    sys.dont_write_bytecode=True
    sys.path.insert(0,str(CONT/'wings'))
    import replay_wings as pinned
    root=pinned.checked_sources(work);sys.path.insert(0,str(root))
    import numpy as np
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    sys.path[:0]=[str(CONT/'matched'),str(CONT/'wings'/'stronger'/'rich')]
    import matched_rows as matched
    import count_rows,lex_rows,density_rows
    data=(work/'profiles.pkl').read_bytes();assert digest(data)==PROFILE_SHA
    profiles=pickle.loads(data)
    saved=(root/'r29_signed_middle_wing.json.gz').read_bytes();assert digest(saved)==ARCHIVE_SHA
    original=json.loads(gzip.decompress(saved));assert len(original)==182
    bounds={key:native.cover.rectangle(key) for key in original}
    native.cover.check_cover(bounds.values(),TARGET,8900,9120)
    record=(PREVIOUS/'verified-complete.json').read_bytes();assert digest(record)==OLD_PROOF
    old=json.loads(record)['leaves'];assert len(old)==244
    rects=[(row['l'],row['r'],F(row['p']),F(row['q'])) for row in old]
    native.cover.check_cover(rects,TARGET,8900,9120,allow_overlaps=True)
    identity=dict(target=str(TARGET),archive=ARCHIVE_SHA,profiles=PROFILE_SHA,previous=OLD_PROOF,pin=PIN,
                  additions={mod.__name__:digest(Path(mod.__file__).read_bytes()) for mod in (matched,count_rows,lex_rows,density_rows)})
    meta=HERE/'inputs.json'
    if meta.exists():assert json.loads(meta.read_bytes())==identity
    else:put(meta,content(identity))

@lru_cache(maxsize=4)
def ctx(l,r,mode,width):
    return native.refined.prepare(*profiles,F(l,10000),F(r,10000),width,mode)

def make(key,l,r,p,q,kind,mode=None,width=None,slices=None):
    ll,rr,pp,qq=bounds[key];assert ll<=l<r<=rr and pp<=p<q<=qq
    om,ow=original[key][0];mode=om if mode is None else mode;width=F(ow if width is None else width)
    assert mode==om and width==F(ow) or mode==36 and width==F(1,250)
    m,n=F(l,10000),F(r,10000)
    context=ctx(l,r,mode,width)
    parts=native.refined.rows_at(context,profiles[2],m,n,p,q,TARGET)
    low=high=kernel=None
    if slices is not None:
        assert kind in ('extended','oriented') and set(slices)<=set(('low','high','kernel'))
        U=F(3,2)-m/4-2*TARGET
        assert U>=0
        for label,pair in slices.items():
            a,b=map(F,pair);assert 0<=a<b<=1
            if label=='low':low=(4*U*a,4*U*b)
            if label=='high':high=(4*U*a,4*U*b)
            if label=='kernel':kernel=(U*a,U*b)
    sys0=native.refined.matrix(parts,m,n,p,q,TARGET,low,high)
    if kind=='native':return sys0
    assert kind in ('paid','thin-paid','matched','enhanced','extended','oriented')
    g,b,blocks,*rest=sys0
    paid=[base.lower_integer(min(i*x+(4-i)*(1-x)/2-F(5,2) for x in (m,n))) for i in range(5)]
    news=[]
    for block in blocks:
        row=np.zeros((1,block.shape[1]),dtype=np.int64)
        row[0,:5]=paid;row[0,15:20]=-base.COEFFICIENT
        news.append(np.vstack((block,row)))
    if kind in ('thin-paid','matched','enhanced','extended','oriented'):
        thin=np.zeros((1,g.shape[1]),dtype=np.int64)
        for i in range(5):thin[0,i]=base.lower_integer(-F(i,16))
        thin[0,20]=base.COEFFICIENT
        g=np.vstack((g,thin));b=np.r_[b,base.upper_integer(F(501,1000))]
    sys0=g,b,news,*rest
    if kind=='matched' or (kind in ('enhanced','extended','oriented') and mode==36):
        sys0=matched.augment_native(sys0,mode,m,n,p,q,TARGET)
    if kind in ('enhanced','extended','oriented'):
        sys0=count_rows.augment_native(sys0,p,q,m)
        sys0=lex_rows.augment(sys0,m,n,p,q)
        sys0=density_rows.augment(sys0,m,n,p,q,lex_rows)
    if kind in ('extended','oriented'):
        import tail_rows,raw_rows,budget_rows
        sys.path.insert(0,str(HERE.parent/'third'))
        import kernel_covariance
        helpers={mod.__name__:digest(Path(mod.__file__).read_bytes()) for mod in (tail_rows,raw_rows,budget_rows,kernel_covariance)}
        pins=HERE/'extended-inputs.json'
        if pins.exists():assert json.loads(pins.read_bytes())==helpers
        else:put(pins,content(helpers))
        sys0=tail_rows.augment(sys0,m,n,p,q,lex_rows)
        sys0=raw_rows.augment(sys0,mode,m,n,p,q,lex_rows,density_rows)
        sys0=budget_rows.augment(sys0,context[3],m,n,TARGET)
        sys0=kernel_covariance.augment(sys0,context[3],m,n,p,q,TARGET)
        if kernel is not None:sys0=kernel_covariance.condition(sys0,m,n,p,q,TARGET,*kernel)
        if kind=='oriented':
            import oriented_rows
            assert digest(Path(oriented_rows.__file__).read_bytes())=='b48f4ea8057d3f893fbcdccedfe1c126ba8bb015557d3289d539f7f4f1f5cb57'
            sys0=oriented_rows.augment(sys0,mode,m,n,p,q,count_rows,lex_rows,density_rows,tail_rows)
    return sys0

def previous(row):
    kind=row['kind']
    if kind in ('thin','paid'):return kind,None
    if kind=='native':return 'native',original[row['key']][1][1]
    if kind=='fresh':method='paid'
    else:
        assert kind=='refined';tag=row.get('model','thin-paid')
        method={'thin-paid':'thin-paid','matched-optimized':'matched'}[tag]
    path=PREVIOUS/('fine' if row['fine'] else '')/row['dual']
    bits=path.read_bytes();assert digest(bits)==row['sha256']
    return method,json.loads(gzip.decompress(bits))

def analytic(l,p,q):
    thin=F(313,500)+(q-F(1,2))/4
    paid=F(17,16)-(F(l,10000)+p)/4
    return max(F(5,8),min(thin,paid)),('thin' if thin<=paid else 'paid')

def persist(key,l,r,p,q,method,upper,**extra):
    payload=dict(key=key,l=l,r=r,p=str(p),q=str(q),method=method,upper=str(upper),target=str(TARGET),**extra)
    assert upper<=TARGET
    path=HERE/'receipts'/(digest(content([key,l,r,str(p),str(q)]))[:24]+'.json')
    if path.exists():assert json.loads(path.read_bytes())==payload
    else:put(path,content(payload))
    return path

def gaps():
    items=defaultdict(list)
    for path in (HERE/'receipts').glob('*.json'):
        h=json.loads(path.read_bytes());assert h['target']==str(TARGET) and F(h['upper'])<=TARGET
        items[h['key']].append((h['l'],h['r'],F(h['p']),F(h['q'])))
    pending={}
    for k,(l,r,p,q) in bounds.items():
        ls=items[k];cuts=sorted({l,r}|{x for a,b,pp,qq in ls for x in (a,b)})
        out=defaultdict(list)
        for a,b in zip(cuts,cuts[1:]):
            spans=sorted((c,d) for ll,rr,c,d in ls if ll<=a<b<=rr)
            x=p
            for c,d in spans+[(q,q)]:
                if c>x:
                    sy=(x,c)
                    if out[sy] and out[sy][-1][1]==a:out[sy][-1]=(out[sy][-1][0],b)
                    else:out[sy].append((a,b))
                x=max(x,d)
        if out:pending[k]=[(a,b,c,d) for (c,d),groups in out.items() for a,b in groups]
    return pending

def snapshot():
    holes=gaps()
    out=dict(target=str(TARGET),originals=182,fully_covered=182-len(holes),
             receipts=len(list((HERE/'receipts').glob('*.json'))),
             gaps={k:[[l,r,str(p),str(q)] for l,r,p,q in v] for k,v in holes.items()})
    put(HERE/'progress.json',content(out));return out
