"""Evaluate one native western dual in the coefficient interval 173/200 to 351/400."""
from fractions import Fraction as F
from functools import lru_cache
from hashlib import sha256
from pathlib import Path
from unittest.mock import patch
import gzip,importlib.util,json,sys

HERE=Path(__file__).resolve().parent
T=F(201,320)
ARCHIVE='65e41ca37aff6b8bb42c07a7f685a7c2f91fd0faad8b0e1cc611c47d62b435a0'
STAGES=('extended','pair','oriented','joint-oriented','pd-joint','matched-cut','raw-signed','common-window')

def create(experiments,profiles,hashes):
    assert __debug__ and len(profiles)==5
    xp=Path(experiments).resolve(strict=True);sys.path.insert(0,str(xp))
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    import numpy as np
    for module in (native,base,native.refined,native.cover):assert Path(module.__file__).resolve().parent==xp
    data=(xp/'r31_signed_upper_wing.json.gz').read_bytes();assert sha256(data).hexdigest()==ARCHIVE
    ar=json.loads(gzip.decompress(data));assert len(ar)==590
    rows={}
    for name,digest in hashes.items():
        assert name.isidentifier()
        f=HERE/'rows'/(name+'.py');assert sha256(f.read_bytes()).hexdigest()==digest
        spec=importlib.util.spec_from_file_location('western_oracle_'+name,f)
        mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod);rows[name]=mod
    @lru_cache(maxsize=4)
    def context(l,r,mode,width):
        return native.refined.prepare(*profiles,F(l,10000),F(r,10000),width,mode)
    def price(h,raw):
        l,r,p,q=h['l'],h['r'],F(h['p']),F(h['q']);m,n=F(l,10000),F(r,10000)
        assert 8650<=l<r<=8775 and F(1,2)<=p<q<=1
        method=h['method']
        if method in ('paid','analytic-paid','thin','analytic-thinning'):
            assert not raw and 'dual' not in h
            return F(313,500)+(q-F(1,2))/4 if method in ('thin','analytic-thinning') else max(F(5,8),F(17,16)-(m+p)/4)
        if h.get('direct_box'):
            mode=h['mode'];width=F(h['width'])
            assert mode in (25,36,40,41) and width>0 and (width*10000).denominator==1
            assert mode not in (40,41) or F(3,4)<=m<=n<=F(8786,10000)
            assert mode!=41 or p>=F(5,8)
            assert raw is not None and 'key' not in h
        else:
            key=h['key'];L,R,P,Q=native.cover.rectangle(key);assert L<=l<r<=R and P<=p<q<=Q
            om,ow=ar[key][0];mode=h.get('mode',om);width=F(h.get('width',ow))
            assert (mode,width)==(om,F(ow)) or (mode,width)==(36,F(1,250))
        if raw is not None:
            assert sha256(raw).hexdigest()==h['dual']
            cert=json.loads(gzip.decompress(raw))
        else:
            assert 'dual' not in h and method=='archive' and ar[key][1][0]=='dual';cert=ar[key][1][1]
        ctx=context(l,r,mode,width);parts=native.refined.rows_at(ctx,profiles[2],m,n,p,q,T)
        mat=native.refined.matrix(parts,m,n,p,q,T)
        match=rows['matched_rows'];cnt=rows['count_rows'];lex=rows['lex_rows'];density=rows['density_rows']
        if method=='matched':mat=match.augment_native(mat,mode,m,n,p,q,T)
        elif method in ('rich','density',*STAGES):
            mat=rows['rich_core'].rich_system(mat,mode,m,n,p,q,base,np,match,cnt,lex,T)
            if method!='rich':mat=density.augment(mat,m,n,p,q,lex)
        else:assert method in ('native','archive')
        if method in STAGES:
            mat=rows['tail_rows'].augment(mat,m,n,p,q,lex)
            mat=rows['raw_rows'].augment(mat,mode,m,n,p,q,lex,density)
            mat=rows['budget_rows'].augment(mat,ctx[3],m,n,T)
        if method in STAGES[1:]:mat=rows['kernel_pair_charge'].augment(mat,mode,m,n,p,q)
        if method in STAGES[2:]:
            with patch.dict(sys.modules,{'matched_rows':match}):mat=rows['unsigned_pay'].augment(mat,mode,m,n,p,q,T)
            mat=rows['oriented_rows'].augment(mat,mode,m,n,p,q,cnt,lex,density)
        if method in STAGES[3:]:mat=rows['joint_oriented_rows'].augment(mat,mode,m,n,p,q,cnt,lex,density,rows['tail_rows'])
        if method in STAGES[4:]:mat=rows['pd_kernel'].augment(mat,m,n,p,q,cnt)
        if method in STAGES[5:]:mat=rows['matched_cut_rows'].augment(mat,mode,m,n,rows['joint_oriented_rows'])
        if method in STAGES[6:]:mat=rows['raw_signed_cut'].augment(mat,mode,m,n,rows['joint_oriented_rows'])
        if method in STAGES[7:]:mat=rows['common_score'].augment(mat,m,n,T,F(1,10**8),rows['common_local'])
        den=h['denominator'];assert isinstance(den,int) and den>0
        with patch.object(base,'MULTIPLIER',den):return base.certify(mat,cert)
    return price,native.cover
