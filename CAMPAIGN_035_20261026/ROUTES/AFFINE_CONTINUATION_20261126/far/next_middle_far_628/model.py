"""Signed .628 matrices. Old proofs provide candidate vectors only."""
from fractions import Fraction as F
from functools import lru_cache
from hashlib import sha256
import gzip,importlib.util,json,os,sys
from pathlib import Path
HERE=Path(__file__).resolve().parent
ROUTE=HERE.parents[1]
T=TARGET=F(157,250)
OLD=F(201,320)
SEED=ROUTE/'MILESTONE_05_BUILD/far_bands'
sys.path.insert(0,str(ROUTE/'far/stronger'))
import far_model as physical
def digest(data):return sha256(data).hexdigest()
def content(obj):return (json.dumps(obj,sort_keys=True,separators=(',',':'))+'\n').encode()
atomic=physical.write_json

def setup(temp,cache):
    global geometry,priced,base,archive,packed,mods,profiles,build,context,archive_names
    assert __debug__ and digest(Path(physical.__file__).read_bytes())=='353aaafce2c07786331989e5d43db3d9f024f39d99e567e94ab506672269a97b'
    physical.get_inputs(temp,cache)
    import numpy as np
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    geometry=physical.geometry;profiles=physical.profile
    sp=importlib.util.spec_from_file_location('pinned_prior_far',SEED/'verify.py')
    src=importlib.util.module_from_spec(sp);sp.loader.exec_module(src)
    assert src.TARGET==OLD and src.PIN==physical.PIN
    raw=src.pinned(SEED/'certificates.json.gz',src.CERTIFICATE_SHA256)
    assert src.CERTIFICATE_SHA256=='4a3ddd766b35607994fc4ecf8e677b2ee46e27bd8192a14d7f5ae3b9d44766ad'
    packed=json.loads(gzip.decompress(raw));assert F(packed['target'])==OLD
    mods=src.helpers(packed['rows'])
    archive={};archive_names={}
    ex=Path(base.__file__).resolve().parent
    for band,(name,h,count) in src.ARCHIVES.items():
        archive[band]=json.loads(gzip.decompress(src.pinned(ex/(name+'.json.gz'),h)))
        archive_names[band]=name;assert len(archive[band])==count
    @lru_cache(maxsize=3)
    def cached(l,r,mode,width):
        return native.refined.prepare(*profiles,F(l,10000),F(r,10000),F(width),mode)
    def materialize(band,h,box,mode,width):
        l,r,p,q=box;m,n=F(l,10000),F(r,10000)
        ctx=cached(l,r,mode,width)
        sel=native.refined.rows_at(ctx,profiles[2],m,n,p,q,TARGET)
        mat=native.refined.matrix(sel,m,n,p,q,TARGET)
        kind=h["method"]
        def add(family,aug,*args):
            nonlocal mat
            mat=aug(mat,*args)
        def paid_row(sys):
            glob,rhs,blocks,*rest=sys
            load=[(k,min(k*x+(4-k)*(1-x)/2-F(5,2) for x in (m,n))) for k in range(5)]
            load.extend((15+k,F(-1)) for k in range(5))
            line=base.local_row(load)
            return glob,rhs,[np.vstack((b,np.pad(line,(0,b.shape[1]-len(line))))) for b in blocks],*rest
        def thin_row(sys):
            g,b,*rest=sys
            row=np.zeros(g.shape[1],dtype=g.dtype)
            row[20]=base.COEFFICIENT
            for k in range(5):row[k]=base.lower_integer(-F(k,16))
            return np.vstack((g,row)),np.r_[b,base.upper_integer(F(501,1000))],*rest
        if kind not in ("archive","native"):
            if band=="far":
                assert kind=="far-lex"
                if mode==25:add("conditional_paid",paid_row)
                else:add("matched",mods["matched_rows"].augment_native,mode,m,n,p,q,TARGET)
                add("lex",mods["lex_rows"].augment,m,n,p,q)
            else:
                assert kind in ("paid-dual","thin-paid","matched","enhanced","extended","oriented")
                add("conditional_paid",paid_row)
                if kind!="paid-dual":add("linear_thinning",thin_row)
                if kind=="matched" or kind in ("enhanced","extended","oriented") and mode==36:
                    add("matched",mods["matched_rows"].augment_native,mode,m,n,p,q,TARGET)
                if kind in ("enhanced","extended","oriented"):
                    add("kernel_count",mods["count_rows"].augment_native,p,q,m)
                    add("lex",mods["lex_rows"].augment,m,n,p,q)
                    add("density_moments",mods["density_rows"].augment,m,n,p,q,mods["lex_rows"])
                if kind in ("extended","oriented"):
                    add("marked_tail",mods["tail_rows"].augment,m,n,p,q,mods["lex_rows"])
                    add("raw_marks",mods["raw_rows"].augment,mode,m,n,p,q,mods["lex_rows"],mods["density_rows"])
                    add("common_budget",mods["budget_rows"].augment,ctx[3],m,n,TARGET)
                    add("kernel_covariance",mods["kernel_covariance"].augment,ctx[3],m,n,p,q,TARGET)
                if kind=="oriented":
                    add("oriented_joint",mods["oriented_rows"].augment,mode,m,n,p,q,mods["count_rows"],
                        mods["lex_rows"],mods["density_rows"],mods["tail_rows"])
        return mat

    build=materialize;context=cached


def params(band,h):
    mode,width=archive[band][h['key']][0]
    mode=h.get('mode',mode);width=F(h.get('width',width))
    assert mode in (25,36)
    return mode,width

def candidate(band,h):
    if 'dual' not in h:return archive[band][h['key']][1][1]
    return [packed['parts'][i] for i in packed['duals'][h['dual']]]

def analytic(l,r,p,q):
    m,n=F(l,10000),F(r,10000)
    choices=[(F(313,500)+(q-F(1,2))/4,'thin'),(F(17,16)-(m+p)/4,'paid')]
    if (F(114,125)<=m<=n<=F(139,150)) or F(118,125)<=m<=n:
        choices.append((F(27,32)-(m+p)/8,'refund'))
    u,k=min(choices);return max(F(5,8),u),k

def cuts(l,r,p,q):
    m,n=F(l,10000),F(r,10000)
    lo=F(1,2)+4*(T-F(313,500));hi=F(17,4)-m-4*T
    if F(114,125)<=m<=n<=F(139,150) or F(118,125)<=m<=n:hi=min(hi,F(27,4)-m-8*T)
    return max(p,lo),min(q,hi)

def box(h):return h['box'][0],h['box'][1],F(h['box'][2]),F(h['box'][3])

def program(band,h,p,q,override=None,l=None,r=None):
    if l is None:l=h['box'][0]
    if r is None:r=h['box'][1]
    source=h if override is None else dict(h,method=override)
    if source['method'] in ('thin','paid','refund'):source=dict(source,method='archive')
    mode,width=params(band,h)
    return build(band,source,(l,r,p,q),mode,width)

def prices(l,r):
    m,n=F(l,10000),F(r,10000)
    out=[]
    if F(114,125)<=m<=n<=F(139,150) or F(118,125)<=m<=n:
        out.append('quarter')
    if F(139,150)<=m<=n<=F(187,200):out.append('sixth')
    if F(187,200)<=m<=n<=F(19,20):out.append('eighth')
    return out

def clipped(system,l,r):
    import numpy as np
    m,n=F(l,10000),F(r,10000);kinds=prices(l,r)
    if not kinds:return system
    g,b,blocks,*rest=system;out=[]
    for block in blocks:
        adds=[]
        for kind in kinds:
            row=np.zeros(block.shape[1],dtype=block.dtype)
            for k in range(5):
                if kind=='quarter':
                    cost=min(8*(1-x/2)-5+k*(3*x/2-1) for x in (m,n))
                    chargeR,chargeL=F(8,3),F(2)
                else:
                    cap,lam=(F(2261,3600),F(1,6)) if kind=='sixth' else (F(10067,16000),F(1,8))
                    cost=min(8*(1-x/2)-8*cap+k*(3*x/2-1) for x in (m,n))
                    chargeR,chargeL=F(4,3),1+4*lam
                row[k]=base.lower_integer(cost);row[k+5]=base.lower_integer(-chargeR)
                row[k+10]=base.lower_integer(-chargeL);row[k+15]=-base.COEFFICIENT
            adds.append(row)
        out.append(np.vstack((block,adds)))
    return g,b,out,*rest
