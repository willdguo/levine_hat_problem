"""Proof-only upper band on [173/200,351/400] at signed 628391/1000000."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from hashlib import sha256
import gzip,importlib.util,json,sys
from pathlib import Path
from unittest.mock import patch
from zipfile import ZipFile

HERE=Path(__file__).resolve().parent
PIN='51b697fce5d26401c8dc0ab347434a75cc94a484'
TARGET=F(628391,1000000)
EARLY=F(201,320)
ARCHIVE='65e41ca37aff6b8bb42c07a7f685a7c2f91fd0faad8b0e1cc611c47d62b435a0'
PACKET='c9c546ed104bc6966572250767a3ea8e1e749e921e5269c351e6aecf44b1d8a5'
ORDER=('marked_tail','raw_mark','common_budget','pair_charge','unsigned_pay','orientation')


def digest(data):return sha256(data).hexdigest()


def helpers(hashes):
    allowed={'matched_rows','count_rows','lex_rows','density_rows','rich_core','tail_rows','raw_rows','budget_rows','kernel_pair_charge','unsigned_pay','oriented_rows'}
    assert set(hashes)<=allowed and {'matched_rows','count_rows','lex_rows','density_rows','rich_core'}<=set(hashes)
    out={}
    for name,h in hashes.items():
        fp=HERE/'rows'/(name+'.py');assert digest(fp.read_bytes())==h
        sp=importlib.util.spec_from_file_location('packed_low_'+name,fp);module=importlib.util.module_from_spec(sp);sp.loader.exec_module(module);out[name]=module
    return out


def verify(experiments,profiles):
    if not __debug__:raise RuntimeError('Enable Python assertions in the exact verifier.')
    if len(profiles)!=5:raise ValueError('Expected the five source-reconstructed physical profiles.')
    xp=Path(experiments).resolve(strict=True);sys.path.insert(0,str(xp))
    import numpy as np
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    for module in (native,base,native.refined,native.cover):assert Path(module.__file__).resolve().parent==xp
    b=(xp/'r31_signed_upper_wing.json.gz').read_bytes();assert digest(b)==ARCHIVE;ar=json.loads(gzip.decompress(b));assert len(ar)==590
    bundle=HERE/'certificates.zip';assert digest(bundle.read_bytes())==PACKET
    @lru_cache(maxsize=4)
    def prep(l,r,mode,width):return native.refined.prepare(*profiles,F(l,10000),F(r,10000),width,mode)
    with ZipFile(bundle) as z:
        meta=json.loads(z.read('leaves.json'));assert meta['pin']==PIN and F(meta['target'])==TARGET and meta['verified']== 'be3af40cba4e160c46f2f490d3b98cc72fb802374422041b29ccfa40d87e39f4'
        h=helpers(meta['helpers']);rows=meta['leaves'];assert len(rows)==402
        assert len(z.namelist())==len(set(z.namelist())) and set(z.namelist())=={'leaves.json'}|{'duals/'+i['dual']+'.json.gz' for i in rows if 'dual' in i}
        boxes=[];uppers=[];modes=Counter()
        for item in sorted(rows,key=lambda v:(v['l'],v['r'],v.get('mode',0),F(v.get('width',1)),F(v['p']))):
            l,r,p,q=item['l'],item['r'],F(item['p']),F(item['q']);m,n=F(l,10000),F(r,10000);method=item['method'];premise=F(item.get('premise',TARGET));assert premise in (EARLY,TARGET) and 8650<=l<r<=8775 and F(1,2)<=p<q<=1
            boxes.append((l,r,p,q));modes[method]+=1
            if method in ('thin','paid','analytic-thinning','analytic-paid'):
                assert 'dual' not in item
                upper=F(313,500)+(q-F(1,2))/4 if method in ('thin','analytic-thinning') else max(F(5,8),F(17,16)-(m+p)/4)
            else:
                key=item['key'];ol,orr,op,oq=native.cover.rectangle(key);assert ol<=l<r<=orr and op<=p<q<=oq
                mode,width=item['mode'],F(item['width']);om,ow=ar[key][0]
                assert (mode,width)==(om,F(ow)) or (mode,width)==(36,F(1,250))
                ctx=prep(l,r,mode,width);parts=native.refined.rows_at(ctx,profiles[2],m,n,p,q,premise);mat=native.refined.matrix(parts,m,n,p,q,premise)
                if method=='matched':mat=h['matched_rows'].augment_native(mat,mode,m,n,p,q,premise)
                elif method in ('rich','density','extra'):
                    mat=h['rich_core'].rich_system(mat,mode,m,n,p,q,base,np,h['matched_rows'],h['count_rows'],h['lex_rows'],premise)
                    if method!='rich':mat=h['density_rows'].augment(mat,m,n,p,q,h['lex_rows'])
                else:assert method in ('native','archive')
                if method=='extra':
                    sel=item['families'];assert sel==[tag for tag in ORDER if tag in sel]
                    if 'marked_tail' in sel:mat=h['tail_rows'].augment(mat,m,n,p,q,h['lex_rows'])
                    if 'raw_mark' in sel:mat=h['raw_rows'].augment(mat,mode,m,n,p,q,h['lex_rows'],h['density_rows'])
                    if 'common_budget' in sel:mat=h['budget_rows'].augment(mat,ctx[3],m,n,premise)
                    if 'pair_charge' in sel:mat=h['kernel_pair_charge'].augment(mat,mode,m,n,p,q)
                    if 'unsigned_pay' in sel:
                        with patch.dict(sys.modules,{'matched_rows':h['matched_rows']}):mat=h['unsigned_pay'].augment(mat,mode,m,n,p,q,premise)
                    if 'orientation' in sel:mat=h['oriented_rows'].augment(mat,mode,m,n,p,q,h['count_rows'],h['lex_rows'],h['density_rows'])
                den=item['denominator'];assert isinstance(den,int) and den>0
                cert=z.read('duals/'+item['dual']+'.json.gz');assert digest(cert)==item['dual']
                with patch.object(base,'MULTIPLIER',den):upper=base.certify(mat,json.loads(gzip.decompress(cert)))
            assert upper==F(item['upper']) and max(premise,upper)<=TARGET,(item,upper)
            uppers.append(max(premise,upper))
        native.cover.check_cover(boxes,TARGET,8650,8775,allow_overlaps=True)
    return dict(pin=PIN,target=str(TARGET),domain=['173/200','351/400'],closed_domain=['173/200','351/400','1/2','1'],max_upper=str(max(uppers)),leaf_count=len(rows),counts=dict(modes))
