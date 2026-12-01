"""Portable proof-only replay for the upper coefficient band [0.8775, 0.89]."""
from collections import Counter
from fractions import Fraction as F
from functools import lru_cache
from hashlib import sha256
import gzip
import importlib.util
import json
from pathlib import Path
import sys
from unittest.mock import patch
from zipfile import ZipFile

DIRECTORY = Path(__file__).resolve().parent
PIN = '51b697fce5d26401c8dc0ab347434a75cc94a484'
TARGET = F(628391,1000000)
CEILING = F(44219039481705,70368744177664)
PREMISE = F(201,320)
ARCHIVE_SHA = '65e41ca37aff6b8bb42c07a7f685a7c2f91fd0faad8b0e1cc611c47d62b435a0'
SELECTED_SHA = '8b1112647cc3283b8825d3eb9a93ebe0b423023ae91468c7084a220e6073810a'
PACKAGE_SHA = '0e9be949d0e4e4b856a6d634ebfe7a72d311a74a8d0b76d78cdadc2da02d5209'
METHODS = {'archive':48, 'matched':1, 'rich':54, 'density':66, 'pair':12,
           'oriented':13, 'joint-oriented':53}
ANALYTIC = {'thin':42, 'paid':42}


def digest(data):
    return sha256(data).hexdigest()


def load_rows(expected):
    names={'matched_rows','count_rows','lex_rows','density_rows','rich_core','tail_rows',
           'raw_rows','budget_rows','kernel_pair_charge','unsigned_pay',
           'oriented_rows','joint_oriented_rows'}
    assert set(expected)==names
    result={}
    for name in sorted(names):
        path=DIRECTORY/'rows'/(name+'.py')
        assert digest(path.read_bytes())==expected[name],name
        spec=importlib.util.spec_from_file_location('packed_high_'+name,path)
        module=importlib.util.module_from_spec(spec)
        spec.loader.exec_module(module)
        result[name]=module
    return result


def analytic(left,p,q):
    thin=F(313,500)+(q-F(1,2))/4
    paid=F(17,16)-(F(left,10000)+p)/4
    return max(F(5,8),min(thin,paid)), 'thin' if thin<=paid else 'paid'


def verify(experiments,profiles):
    """Use pinned experiments and the (raw,marks,outer,conditional,asymmetric) tuple."""
    if not __debug__:raise RuntimeError('Run the verifier with assertions enabled.')
    if profiles is None or len(profiles)!=5:
        raise ValueError('Five source-verified native profiles are required.')
    ex=Path(experiments).resolve(strict=True)
    sys.path.insert(0,str(ex))
    sys.dont_write_bytecode=True
    import numpy as np
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    for mod in (base,native,native.refined,native.cover):
        assert Path(mod.__file__).resolve().parent==ex
    arc_bytes=(ex/'r31_signed_upper_wing.json.gz').read_bytes()
    assert digest(arc_bytes)==ARCHIVE_SHA
    archive=json.loads(gzip.decompress(arc_bytes))
    assert len(archive)==590
    packet=DIRECTORY/'certificates.zip'
    assert digest(packet.read_bytes())==PACKAGE_SHA
    @lru_cache(maxsize=4)
    def context(l,r,mode,width):
        return native.refined.prepare(*profiles,F(l,10000),F(r,10000),width,mode)
    values=[]
    with ZipFile(packet) as z:
        payload=json.loads(z.read('leaves.json'))
        assert payload['format']==1 and payload['pin']==PIN and payload['selected']==SELECTED_SHA
        assert F(payload['target'])==TARGET and F(payload['ceiling'])==CEILING and F(payload['premise'])==PREMISE
        assert F(5,8)<PREMISE<=CEILING<=TARGET
        helpers=load_rows(payload['helpers'])
        rows, strips=payload['numeric'],payload['analytic']
        assert Counter(r['method'] for r in rows)==METHODS and Counter(r['method'] for r in strips)==ANALYTIC
        hashes={r['dual'] for r in rows if 'dual' in r}
        assert len(z.namelist())==len(set(z.namelist())) and set(z.namelist())=={'leaves.json'}|{'duals/'+d+'.json.gz' for d in hashes}
        boxes=[]
        for h in rows+strips:
            l,r,p,q=h['l'],h['r'],F(h['p']),F(h['q'])
            assert 8775<=l<r<=8900 and F(1,2)<=p<q<=1
            boxes.append((l,r,p,q))
        native.cover.check_cover(boxes,CEILING,8775,8900,allow_overlaps=True)
        for h in strips:
            u,k=analytic(h['l'],F(h['p']),F(h['q']))
            assert u==F(h['upper'])<=CEILING and k==h['method']
            values.append(u)
        def numeric(h):
            l,r,p,q=h['l'],h['r'],F(h['p']),F(h['q'])
            m,n=F(l,10000),F(r,10000)
            key,method=h['key'],h['method']
            L,R,P,Q=native.cover.rectangle(key)
            sl,sr,sp,sq=h['source_box']
            assert L<=sl<=l<r<=sr<=R and P<=F(sp)<=p<q<=F(sq)<=Q
            src_mode,src_w=h['source_mode']; om,ow=archive[key][0]
            assert (src_mode,F(src_w))==(om,F(ow)) or (src_mode,F(src_w))==(36,F(1,250))
            mode,width=h['mode'],F(h['width'])
            assert (mode,width)==(src_mode,F(src_w)) or (mode,width)==(36,F(1,250))
            ctx=context(l,r,mode,width)
            parts=native.refined.rows_at(ctx,profiles[2],m,n,p,q,PREMISE)
            mat=native.refined.matrix(parts,m,n,p,q,PREMISE)
            matched=helpers['matched_rows'];counts=helpers['count_rows'];lex=helpers['lex_rows']
            density=helpers['density_rows']; tail=helpers['tail_rows']
            if method=='matched':mat=matched.augment_native(mat,mode,m,n,p,q,PREMISE)
            elif method!='archive':
                mat=helpers['rich_core'].rich_system(mat,mode,m,n,p,q,base,np,matched,counts,lex,PREMISE)
                if method!='rich':mat=density.augment(mat,m,n,p,q,lex)
            if method in ('pair','oriented','joint-oriented'):
                mat=tail.augment(mat,m,n,p,q,lex)
                mat=helpers['raw_rows'].augment(mat,mode,m,n,p,q,lex,density)
                mat=helpers['budget_rows'].augment(mat,ctx[3],m,n,PREMISE)
                mat=helpers['kernel_pair_charge'].augment(mat,mode,m,n,p,q)
            if method in ('oriented','joint-oriented'):
                # The byte-identical unsigned helper imports its historical module name.
                with patch.dict(sys.modules,{'matched_rows':matched}):
                    mat=helpers['unsigned_pay'].augment(mat,mode,m,n,p,q,PREMISE)
                mat=helpers['oriented_rows'].augment(mat,mode,m,n,p,q,counts,lex,density)
            if method=='joint-oriented':
                mat=helpers['joint_oriented_rows'].augment(mat,mode,m,n,p,q,counts,lex,density,tail)
            if 'dual' in h:
                d=h['dual'];raw=z.read('duals/'+d+'.json.gz');assert digest(raw)==d
                cert=json.loads(gzip.decompress(raw))
            else:
                assert h['source']=='scan' and method=='archive' and archive[key][1][0]=='dual'
                cert=archive[key][1][1]
            den=h['denominator'];assert isinstance(den,int) and den>0
            with patch.object(base,'MULTIPLIER',den):
                return base.certify(mat,cert)
        for h in sorted(rows,key=lambda v:(v['l'],v['r'],v['mode'],F(v['width']),F(v['p']),F(v['q']))):
            u=numeric(h)
            assert u==F(h['upper']) and max(u,PREMISE)<=CEILING,(h['key'],u,h['upper'])
            values.append(max(u,PREMISE))
    assert max(values)==CEILING
    return dict(pin=PIN,target=str(TARGET),pricing_premise=str(PREMISE),domain=['351/400','89/100'],
                closed_domain=['351/400','89/100','1/2','1'],max_upper=str(CEILING),
                leaf_count=len(values),counts={**METHODS,**ANALYTIC})
