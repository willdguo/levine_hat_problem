"""Exact unrestricted-comparison subcover for 351/400 <= M <= 89/100."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
import gzip
from hashlib import sha256
import importlib.util
import json
from pathlib import Path
import sys
from unittest.mock import patch


DIRECTORY=Path(__file__).resolve().parent
PIN='51b697fce5d26401c8dc0ab347434a75cc94a484'
TARGET=F(201,320)
PACKET='d0fca2b9f709e28f23b038c0bca631fb2310b3089056283fad6cdf35519f6f8c'
SOURCE_RECORD='32f09fe321202fdf7bdc6fcd7563ee8db871010a4a76f4b5c2fb515aa6b714f4'
ARCHIVE='65e41ca37aff6b8bb42c07a7f685a7c2f91fd0faad8b0e1cc611c47d62b435a0'
METHODS={'archive':1,'common-window':133,'density':11,'joint-oriented':309,
         'matched-cut':96,'oriented':50,'paid':103,'pair':16,'pd-joint':18,'rich':4,'thin':11}
FAMILIES={'joint-oriented':535,'pd-joint':44,'matched-cut':229,'raw-signed':118,'common-window':133}
STAGES=('pair','oriented','joint-oriented','pd-joint','matched-cut','raw-signed','common-window')


def pinned(path,digest):
    data=path.read_bytes()
    assert sha256(data).hexdigest()==digest,path
    return data


def helpers(expected):
    result={}
    for name in sorted(expected):
        assert name.isidentifier()
        path=DIRECTORY/'rows'/(name+'.py')
        pinned(path,expected[name])
        spec=importlib.util.spec_from_file_location('high201_'+name,path)
        module=importlib.util.module_from_spec(spec)
        spec.loader.exec_module(module)
        result[name]=module
    return result


def analytic(l,p,q):
    thin=F(313,500)+(q-F(1,2))/4
    paid=F(17,16)-(F(l,10000)+p)/4
    return max(F(5,8),min(thin,paid)), 'thin' if thin<=paid else 'paid'


def sizes(system):
    g,_,blocks,_,cross,_=system
    return (len(g),g.shape[1]-1,*[len(z) for z in blocks],len(cross[1]))


def verify(experiments,profiles):
    if not __debug__:raise RuntimeError('Use Python with assertions enabled.')
    if len(profiles)!=5:raise ValueError('The five native physical profiles are required.')
    ex=Path(experiments).resolve(strict=True)
    sys.path.insert(0,str(ex));sys.dont_write_bytecode=True
    import numpy as np
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    for module in (native,base,native.refined,native.cover):
        assert Path(module.__file__).resolve().parent==ex
    archive=json.loads(gzip.decompress(pinned(ex/'r31_signed_upper_wing.json.gz',ARCHIVE)))
    assert len(archive)==590
    book=json.loads(gzip.decompress(pinned(DIRECTORY/'certificates.json.gz',PACKET)))
    assert book['pin']==PIN and F(book['target'])==TARGET and book['source_record']==SOURCE_RECORD
    assert book['domain']==[8775,8900,'1/2','1']
    rows=helpers(book['helpers']);leaves=book['leaves']
    counts=Counter(h['method'] for h in leaves)
    assert len(leaves)==752 and counts==METHODS and dict(counts)==book['methods']
    assert book['active_families']==FAMILIES
    boxes=[(h['l'],h['r'],F(h['p']),F(h['q'])) for h in leaves]
    assert all(8775<=l<r<=8900 and F(1,2)<=p<q<=1 for l,r,p,q in boxes)
    native.cover.check_cover(boxes,TARGET,8775,8900,allow_overlaps=True)

    @lru_cache(maxsize=4)
    def context(l,r,mode,width):
        return native.refined.prepare(*profiles,F(l,10000),F(r,10000),width,mode)

    totals=Counter();values=[]
    order=sorted(range(len(leaves)),key=lambda i:(
        leaves[i]['l'],leaves[i]['r'],leaves[i].get('mode',archive[leaves[i]['key']][0])[0],F(leaves[i]['p'])))
    for i in order:
        h=leaves[i];l,r,p,q=boxes[i]
        m,n=F(l,10000),F(r,10000)
        key,method=h['key'],h['method']
        ol,orr,op,oq=native.cover.rectangle(key)
        sl,sr,sp,sq=h['source_box']
        assert ol<=sl<=l<r<=sr<=orr and op<=F(sp)<=p<q<=F(sq)<=oq
        om,ow=archive[key][0]
        pm,pw=h.get('source_mode',(om,ow))
        mode,ws=h.get('mode',(pm,pw));width=F(ws)
        assert (pm,F(pw))==(om,F(ow)) or (pm,F(pw))==(36,F(1,250))
        assert (mode,width)==(pm,F(pw)) or (mode,width)==(36,F(1,250))
        used=[]
        if method in ('thin','paid'):
            upper,how=analytic(l,p,q)
            assert how==method and 'certificate' not in h
        else:
            ctx=context(l,r,mode,width)
            moments=native.refined.rows_at(ctx,profiles[2],m,n,p,q,TARGET)
            system=native.refined.matrix(moments,m,n,p,q,TARGET)
            mat=rows['matched_rows'];cnt=rows['count_rows'];lex=rows['lex_rows']
            denrows=rows['density_rows'];tail=rows['tail_rows']
            if method!='archive':
                system=rows['rich_core'].rich_system(system,mode,m,n,p,q,base,np,mat,cnt,lex,TARGET)
                if method!='rich':system=denrows.augment(system,m,n,p,q,lex)
            if method in STAGES:
                system=tail.augment(system,m,n,p,q,lex)
                system=rows['raw_rows'].augment(system,mode,m,n,p,q,lex,denrows)
                system=rows['budget_rows'].augment(system,ctx[3],m,n,TARGET)
                system=rows['kernel_pair_charge'].augment(system,mode,m,n,p,q)
            if method in STAGES[1:]:
                with patch.dict(sys.modules,{'matched_rows':mat}):
                    system=rows['unsigned_pay'].augment(system,mode,m,n,p,q,TARGET)
                system=rows['oriented_rows'].augment(system,mode,m,n,p,q,cnt,lex,denrows)
            stages=[]
            if method in STAGES[2:]:
                stages.append(('oriented',sizes(system)))
                system=rows['joint_oriented_rows'].augment(system,mode,m,n,p,q,cnt,lex,denrows,tail)
                stages.append(('joint-oriented',sizes(system)))
            if method in STAGES[3:]:
                system=rows['pd_kernel'].augment(system,m,n,p,q,cnt)
                stages.append(('pd-joint',sizes(system)))
            if method in STAGES[4:]:
                system=rows['matched_cut_rows'].augment(system,mode,m,n,rows['joint_oriented_rows'])
                stages.append(('matched-cut',sizes(system)))
            if method in STAGES[5:]:
                system=rows['raw_signed_cut'].augment(system,mode,m,n,rows['joint_oriented_rows'])
                stages.append(('raw-signed',sizes(system)))
            if method==STAGES[6]:
                system=rows['common_score'].augment(system,m,n,TARGET,F(1,10**8),rows['common_local'])
                stages.append(('common-window',sizes(system)))
            if 'certificate' in h:
                ci=h['certificate'];assert 0<=ci<len(book['certificates'])
                parts=book['certificates'][ci]
                assert all(0<=j<len(book['multipliers']) for j in parts)
                cert=[book['multipliers'][j] for j in parts]
            else:
                assert method=='archive' and archive[key][1][0]=='dual'
                cert=archive[key][1][1]
            denominator=h['denominator'];assert isinstance(denominator,int) and denominator>0
            with patch.object(base,'MULTIPLIER',denominator):
                upper=base.certify(system,cert)
            for (_,lo),(stage,hi) in zip(stages,stages[1:]):
                assert len(cert)==len(lo)==len(hi)
                if any(lo[j]<=idx<hi[j] and w for j,part in enumerate(cert) for idx,w in part):
                    used.append(stage)
        assert used==h['families']
        assert upper==F(h['upper'])<=TARGET,(key,l,r,p,q,upper,h['upper'])
        totals.update(used);values.append(upper)
    assert dict(totals)==FAMILIES and max(values)==TARGET
    return dict(pin=PIN,target=str(TARGET),max_upper=str(max(values)),domain=['351/400','89/100'],
                closed_domain=['351/400','89/100','1/2','1'],leaf_count=len(values),
                method_counts=dict(counts),active_families=dict(totals))

