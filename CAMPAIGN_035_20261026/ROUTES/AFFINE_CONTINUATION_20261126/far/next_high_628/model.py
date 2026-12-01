"""Rebuild the M05 physical comparisons at the new score premise."""
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
from unittest.mock import patch
import gzip,hashlib,importlib.util,json,pickle,sys
sys.dont_write_bytecode=True
HERE=Path(__file__).resolve().parent
ROUTE=HERE.parents[1]
HT=ROUTE/'MILESTONE_05_BUILD/high_bands'
T=F(157,250)
OLD_SHA='d0fca2b9f709e28f23b038c0bca631fb2310b3089056283fad6cdf35519f6f8c'
MOD_SHA='bd64e0811b76d283a678b79d1b78b540a91f2b6cdc7c1422703e1d7a1112a448'
sys.path.insert(0,str(ROUTE/'matched/stronger'))
import run_slab as admin

def load(path,name):
    s=importlib.util.spec_from_file_location(name,path)
    obj=importlib.util.module_from_spec(s);s.loader.exec_module(obj)
    return obj

def initialize(work):
    global prev,book,rows,native,base,np,profiles,arch,identity
    assert __debug__ and admin.sha((HT/'verify.py').read_bytes())==MOD_SHA
    prev=load(HT/'verify.py','previous_eastern_high')
    assert prev.PACKET==OLD_SHA and prev.TARGET==F(201,320) and prev.PIN==admin.PIN
    old=prev.pinned(HT/'certificates.json.gz',OLD_SHA)
    book=json.loads(gzip.decompress(old));assert len(book['leaves'])==752
    rows=prev.helpers(book['helpers']);exp=admin.verified_experiments(work);sys.path.insert(0,str(exp))
    import numpy as np
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    for module in (base,native,native.cover,native.refined):assert Path(module.__file__).resolve().parent==exp.resolve()
    pdata=prev.pinned(work/'profiles.pkl','912d620962ce1577b918e0290ecdd1821c1b7fca708e3f28910c176c2e90d689')
    profiles=pickle.loads(pdata)
    arch=json.loads(gzip.decompress(prev.pinned(exp/'r31_signed_upper_wing.json.gz',prev.ARCHIVE)))
    boxes=[coordinates(h) for h in book['leaves']]
    native.cover.check_cover(boxes,T,8775,8900,allow_overlaps=True)
    ids=dict(target=str(T),previous_target=str(prev.TARGET),prior=OLD_SHA,prior_builder=MOD_SHA,source_pin=prev.PIN,helpers=book['helpers'],domain=[8775,8900,'1/2','1'],profile=admin.sha(pdata),model=admin.sha(Path(__file__).read_bytes()),window='1/100000000')
    identity=admin.sha(admin.jsonbytes(ids))
    dest=HERE/'inputs.json'
    if dest.is_file():assert json.loads(dest.read_bytes())==ids
    else:admin.atomic(dest,admin.jsonbytes(ids))

def coordinates(h):return h['l'],h['r'],F(h['p']),F(h['q'])
def parameters(h):
    mode,width=h.get('mode',arch[h['key']][0])
    return mode,F(width)
def prior(h):
    if 'certificate' not in h:
        assert h['method']=='archive';return arch[h['key']][1][1]
    return [book['multipliers'][i] for i in book['certificates'][h['certificate']]]
@lru_cache(maxsize=3)
def context(l,r,mode,width):
    return native.refined.prepare(*profiles,F(l,10000),F(r,10000),width,mode)
def matrix(l,r,p,q,mode,width,method):
    assert 8775<=l<r<=8900 and F(1,2)<=p<q<=1 and mode in (19,25,36,40,41)
    if mode in (40,41):
        assert r<=8786 and (mode==40 or p>=F(5,8))
    m,n=F(l,10000),F(r,10000);ctx=context(l,r,mode,width)
    moments=native.refined.rows_at(ctx,profiles[2],m,n,p,q,T)
    system=native.refined.matrix(moments,m,n,p,q,T)
    return extend(system,ctx,mode,m,n,p,q,method)

def extend(system,ctx,mode,m,n,p,q,method):
    assert method in ('archive','rich','density',*prev.STAGES)
    if method=='archive':return system
    mat=rows['matched_rows'];cnt=rows['count_rows'];lex=rows['lex_rows']
    denrows=rows['density_rows'];tail=rows['tail_rows']
    system=rows['rich_core'].rich_system(system,mode,m,n,p,q,base,np,mat,cnt,lex,T)
    if method=='rich':return system
    system=denrows.augment(system,m,n,p,q,lex)
    if method=='density':return system
    system=tail.augment(system,m,n,p,q,lex)
    system=rows['raw_rows'].augment(system,mode,m,n,p,q,lex,denrows)
    system=rows['budget_rows'].augment(system,ctx[3],m,n,T)
    system=rows['kernel_pair_charge'].augment(system,mode,m,n,p,q)
    if method=='pair':return system
    with patch.dict(sys.modules,{'matched_rows':mat}):
        system=rows['unsigned_pay'].augment(system,mode,m,n,p,q,T)
    system=rows['oriented_rows'].augment(system,mode,m,n,p,q,cnt,lex,denrows)
    if method=='oriented':return system
    system=rows['joint_oriented_rows'].augment(system,mode,m,n,p,q,cnt,lex,denrows,tail)
    if method=='joint-oriented':return system
    system=rows['pd_kernel'].augment(system,m,n,p,q,cnt)
    if method=='pd-joint':return system
    system=rows['matched_cut_rows'].augment(system,mode,m,n,rows['joint_oriented_rows'])
    if method=='matched-cut':return system
    system=rows['raw_signed_cut'].augment(system,mode,m,n,rows['joint_oriented_rows'])
    if method=='raw-signed':return system
    return rows['common_score'].augment(system,m,n,T,F(1,10**8),rows['common_local'])

def price(system,cert,den):
    assert isinstance(den,int) and den>0
    with patch.object(base,'MULTIPLIER',den):return base.certify(system,cert)
def scan_record(i):
    h=book['leaves'][i];l,r,p,q=coordinates(h);mode,width=parameters(h);kind=h['method']
    output=dict(index=i,l=l,r=r,p=str(p),q=str(q),mode=mode,width=str(width),target=str(T),method=kind,identity=identity)
    if kind in ('thin','paid'):
        upper,kind=prev.analytic(l,p,q);output['method']=kind
    else:
        den=h['denominator'];system=matrix(l,r,p,q,mode,width,kind)
        upper=price(system,prior(h),den);output['denominator']=den
    return dict(output,upper=str(upper),accepted=upper<=T)
