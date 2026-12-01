"""Changed-premise reconstruction for the third eastern milestone."""
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
from zipfile import ZipFile
import gzip,hashlib,importlib.util,json,os,pickle,sys

HERE=Path(__file__).resolve().parent
CONT=HERE.parents[1]
PREVIOUS=CONT/'MILESTONE_02_DRAFT/replay/upper_bands'
T=F(201,320)
OLD=F(1571,2500)
ARCH='65e41ca37aff6b8bb42c07a7f685a7c2f91fd0faad8b0e1cc611c47d62b435a0'
BUNDLE='28322689471b0830ab602cc9b2d1193692e24a95e040605bc88734c267256e60'
SELECT='3e279e39dadea4de5182860a4757873a001834741985f5c4a7028061a1126411'
PROFILE='912d620962ce1577b918e0290ecdd1821c1b7fca708e3f28910c176c2e90d689'
PIN='51b697fce5d26401c8dc0ab347434a75cc94a484'
sys.dont_write_bytecode=True
sys.path.insert(0,str(CONT/'matched/stronger'))
import run_slab as admin


def initialize(work):
    global base,native,np,previous,profiles,archive,leaves,bundle,ident
    for v in ('OMP_NUM_THREADS','OPENBLAS_NUM_THREADS','VECLIB_MAXIMUM_THREADS','HIGHS_THREADS'):os.environ[v]='1'
    exp=admin.verified_experiments(work);sys.path.insert(0,str(exp))
    import numpy as np
    import r26_conditional_verify as base
    import r26_adaptive_dense as native
    source=PREVIOUS/'verify.py';spec=importlib.util.spec_from_file_location('frozen_second_upper',source);previous=importlib.util.module_from_spec(spec);spec.loader.exec_module(previous)
    assert previous.TARGET==OLD and previous.ARCHIVE_SHA256==ARCH and previous.CERTIFICATE_SHA256==BUNDLE and previous.SELECTION_SHA256==SELECT
    raw=(work/'profiles.pkl').read_bytes();assert admin.sha(raw)==PROFILE;profiles=pickle.loads(raw)
    source_bytes=(exp/previous.ARCHIVE_NAME).read_bytes();assert admin.sha(source_bytes)==ARCH;archive=json.loads(gzip.decompress(source_bytes));assert len(archive)==590
    bundle_path=PREVIOUS/'certificates.zip';assert admin.sha(bundle_path.read_bytes())==BUNDLE;bundle=ZipFile(bundle_path)
    meta=json.loads(bundle.read('leaves.json'));assert F(meta['target'])==OLD and meta['selection_sha256']==SELECT
    for name,expected in meta['helpers'].items():assert admin.sha((PREVIOUS/name).read_bytes())==expected
    leaves=meta['leaves'];assert len(leaves)==847
    cover=[]
    for h in leaves:
        l,r,p,q=h['l'],h['r'],F(h['p']),F(h['q']);L,R,P,Q=native.cover.rectangle(h['key']);assert L<=l<r<=R and P<=p<q<=Q
        cover.append((l,r,p,q))
    native.cover.check_cover(cover,T,8650,8900,allow_overlaps=True)
    # Only this imported module instance is varied. The sealed source files are never edited.
    previous.TARGET=T
    ident=dict(pin=PIN,target=str(T),old_target=str(OLD),archive=ARCH,profiles=PROFILE,bundle=BUNDLE,selection=SELECT,old_helper_hashes=meta['helpers'],builder=admin.sha(source.read_bytes()),model=admin.sha(Path(__file__).read_bytes()))
    f=HERE/'inputs.json'
    if f.exists():assert json.loads(f.read_bytes())==ident
    else:admin.atomic(f,admin.jsonbytes(ident))


def parameters(h):
    mode,width=archive[h['key']][0]
    return h.get('mode',mode),str(h.get('width',width))


def rect(h):return h['l'],h['r'],F(h['p']),F(h['q'])


def analytic(l,p,q):return previous._analytic(l,p,q)


@lru_cache(maxsize=4)
def context(l,r,mode,width):
    return native.refined.prepare(*profiles,F(l,10000),F(r,10000),F(width),mode)


def system(index,l,r,p,q,kind,mode=None,width=None):
    h=leaves[index];L,R,P,Q=rect(h);assert L<=l<r<=R and P<=p<q<=Q
    om,ow=parameters(h);mode=om if mode is None else mode;width=ow if width is None else width
    assert (mode,F(width))==(om,F(ow)) or (mode,F(width))==(36,F(1,250))
    m,n=F(l,10000),F(r,10000);ctx=context(l,r,mode,str(width));parts=native.refined.rows_at(ctx,profiles[2],m,n,p,q,T)
    result=native.refined.matrix(parts,m,n,p,q,T)
    if kind=='matched':return previous.matched_rows.augment_native(result,mode,m,n,p,q,T)
    if kind in ('rich','density'):
        result=previous._rich_system(result,mode,m,n,p,q,base,np)
        if kind=='density':result=previous.density_rows.augment(result,m,n,p,q,previous.lex_rows)
    else:assert kind in ('archive','native')
    return result


def prior(index):
    h=leaves[index]
    if 'dual' not in h:return archive[h['key']][1][1]
    name=h['dual'];b=bundle.read('duals/'+name+'.json.gz');assert admin.sha(b)==name
    return json.loads(gzip.decompress(b))


def missing(l,r,p,q,cells):
    xs=sorted({l,r}|{x for a,b,_,_ in cells for x in (a,b) if l<x<r});gaps={}
    for a,b in zip(xs,xs[1:]):
        iv=sorted((max(u,p),min(v,q)) for x,y,u,v in cells if x<=a<b<=y and u<q and v>p);cur=p;gs=[]
        for u,v in iv:
            if cur<u:gs.append((cur,u))
            cur=max(cur,v)
        if cur<q:gs.append((cur,q))
        for pair in gs:
            prev=gaps.setdefault(pair,[])
            if prev and prev[-1][1]==a:prev[-1]=(prev[-1][0],b)
            else:prev.append((a,b))
    return [(x,y,u,v) for (u,v),lst in gaps.items() for x,y in lst]
