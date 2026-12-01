"""The exact t=1571/2500 systems and closed-rectangle geometry."""
import collections
from fractions import Fraction as F
from functools import lru_cache
import gzip, json, os, pickle, sys
from pathlib import Path
HERE=Path(__file__).resolve().parent
V1=HERE.parent
CONT=HERE.parents[2]
MATCHED=CONT/'matched'
OLD=V1/'band-r31_signed_upper_wing-8650-8900'
DATA=HERE/'receipts'
T=F(1571,2500)
sys.dont_write_bytecode=True
sys.path[:0]=[str(MATCHED/'stronger'),str(MATCHED)]
import run_slab as common


def setup(work):
    global np,native,base,matched_rows,count_rows,lex_rows,profiles,archive,bounds,identity
    for var in ('OMP_NUM_THREADS','OPENBLAS_NUM_THREADS','VECLIB_MAXIMUM_THREADS','HIGHS_THREADS'):
        os.environ[var]='1'
    exp=common.verified_experiments(work);sys.path.insert(0,str(exp))
    import numpy as np
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    import matched_rows
    import count_rows
    import lex_rows
    cache=(work/'profiles.pkl').read_bytes();assert common.sha(cache)==common.PROFILES
    profiles=pickle.loads(cache)
    raw=(exp/'r31_signed_upper_wing.json.gz').read_bytes();assert common.sha(raw)==common.ARCHIVES['r31_signed_upper_wing']
    archive=json.loads(gzip.decompress(raw));bounds={k:native.cover.rectangle(k) for k in archive};assert len(bounds)==590
    native.cover.check_cover(bounds.values(),T,8650,8900,allow_overlaps=True)
    identity=dict(pin=common.PIN,target=str(T),profile=common.PROFILES,archive=common.sha(raw),
        matched=common.sha(Path(matched_rows.__file__).read_bytes()),counts=common.sha(Path(count_rows.__file__).read_bytes()),lex=common.sha(Path(lex_rows.__file__).read_bytes()),
        model=common.sha(Path(__file__).read_bytes()),v1=common.sha((OLD/'inputs.json').read_bytes()))
    DATA.mkdir(exist_ok=True)
    meta=HERE/'inputs.json'
    if meta.exists():assert json.loads(meta.read_text())==identity
    else:common.atomic(meta,common.jsonbytes(identity))


@lru_cache(maxsize=3)
def context(l,r,mode,width):
    return native.refined.prepare(*profiles,F(l,10000),F(r,10000),F(width),mode)


def analytic(l,p,q):
    w=F(313,500)+(q-F(1,2))/4;v=F(17,16)-(F(l,10000)+p)/4
    return max(F(5,8),min(w,v)),('thin' if w<=v else 'paid')


def make(key,l,r,p,q,mode=None,width=None,rich=True):
    ol,orr,op,oq=bounds[key];assert ol<=l<r<=orr and op<=p<q<=oq
    om,ow=archive[key][0];mode=om if mode is None else mode;width=ow if width is None else width
    assert mode==om and str(width)==ow or mode==36 and F(width)==F(1,250)
    m,n=F(l,10000),F(r,10000)
    parts=native.refined.rows_at(context(l,r,mode,F(width)),profiles[2],m,n,p,q,T)
    mat=native.refined.matrix(parts,m,n,p,q,T)
    if not rich:return mat
    if mode in (36,40,41): mat=matched_rows.augment_native(mat,mode,m,n,p,q,T)
    else:assert mode==25
    g,b,blocks,*rest=mat
    # S <= 313/500 + (p_actual-1/2)/4, with sum kP_k=4p_actual.
    a=np.zeros((1,g.shape[1]),dtype=np.int64);a[0,20]=base.COEFFICIENT
    for k in range(5):a[0,k]=base.lower_integer(-F(k,16))
    g=np.vstack((g,a));b=np.r_[b,base.upper_integer(F(501,1000))]
    if mode==25:
        # The existing matched builder already charges this when mode!=25.
        new=[]
        for block in blocks:
            z=np.zeros((1,block.shape[1]),dtype=np.int64)
            for k in range(5):
                z[0,k]=base.lower_integer(min(k*x+(4-k)*(1-x)/2-F(5,2) for x in (m,n)))
                z[0,15+k]=-base.COEFFICIENT
            new.append(np.vstack((block,z)))
        blocks=new
    return lex_rows.augment(count_rows.augment_native((g,b,blocks,*rest),p,q,m),m,n,p,q)


def old_receipts():
    out=collections.defaultdict(list)
    for f in OLD.glob('*.json'):
        h=json.loads(f.read_bytes())
        if 'method' not in h or 'key' not in h:continue
        k=h['key'];assert h['inputs']==identity['v1'] and k in bounds and F(h['upper'])<=T
        p,q=F(h['p']),F(h['q']);l,r,lo,hi=bounds[k];assert lo<=p<q<=hi
        if 'dual' in h:assert common.sha((OLD/h['dual']).read_bytes())==h['dual_sha']
        out[k].append((l,r,p,q,'old',f.name,h))
    return out


def rich_receipts():
    out=collections.defaultdict(list)
    for f in DATA.glob('*.json'):
        h=json.loads(f.read_bytes());k=h['key'];l,r,p,q=h['l'],h['r'],F(h['p']),F(h['q']);ol,orr,op,oq=bounds[k]
        assert h['identity']==common.sha(common.jsonbytes(identity)) and F(h['upper'])<=T
        assert ol<=l<r<=orr and op<=p<q<=oq
        if 'dual' in h:assert common.sha((DATA/h['dual']).read_bytes())==h['dual_sha']
        out[k].append((l,r,p,q,'new',f.name,h))
    return out


def missing(l,r,p,q,items):
    endpoints=sorted({l,r}|{x for ll,rr,_,_,*rest in items for x in (ll,rr) if l<x<r});gaps={}
    for ll,rr in zip(endpoints,endpoints[1:]):
        intervals=sorted((max(lo,p),min(hi,q)) for a,b,lo,hi,*_ in items if a<=ll<rr<=b and lo<q and hi>p)
        cursor=p;current=[]
        for lo,hi in intervals:
            if cursor<lo:current.append((cursor,lo))
            cursor=max(cursor,hi)
        if cursor<q:current.append((cursor,q))
        for ab in current:
            if ab not in gaps:gaps[ab]=[]
            if gaps[ab] and gaps[ab][-1][1]==ll:gaps[ab][-1]=(gaps[ab][-1][0],rr)
            else:gaps[ab].append((ll,rr))
    return [(a,b,lo,hi) for (lo,hi),intervals in gaps.items() for a,b in intervals]
