"""Gather passed rational candidates for the western proof and select a closed subcover."""
from collections import Counter
from fractions import Fraction as F
from pathlib import Path
from zipfile import ZipFile
import gzip,json
import model as m

HERE=m.HERE
COMPONENT=(8650,8775,F(1,2),F(1))
ROOT_BLOCK=(8650,8700,F(5,8),F(27,32))
PROVED=[
    ('matched/third/upper_block_next/wings_import.json','f8f7075a0bfe84e229a25c0d2ab90bb4f252270c8cef9ded156411d06e6b6007','leaves'),
    ('matched/third/upper_block_8725_8750/wings_import.json','5c06d52b4e807b2339f48a65402c986b5a93293ebd5775579f0e6b24804513a0','leaves'),
    ('far/third_upper_west/complete.json','73c69d7ba6ee79a65723916b75a9a9b9ad4bfe7b468c696b1e9541b745ac2002','local_leaves'),
]
PENDING_ASSIGNMENTS=('delegated-cut-range.json','delegated-central-new.json')

def load(preliminary=False):
    previous=ZipFile(m.PREVIOUS/'certificates.zip')
    assert m.admin.sha((m.PREVIOUS/'certificates.zip').read_bytes())==m.BUNDLE
    old=json.loads(previous.read('leaves.json'))['leaves']
    defs={}
    def add(h,source,raw=None):
        if h.get('upper') is None or F(h['upper'])>m.T:return
        l,r,p,q=m.rect(h)
        if not 8650<=l<r<=8775:return
        assert F(1,2)<=p<q<=1
        k=h['method'];x=dict(l=l,r=r,p=str(p),q=str(q),method=k,upper=h['upper'])
        if k in ('paid','thin','analytic-paid','analytic-thinning'):
            upper=F(313,500)+(q-F(1,2))/4 if k in ('thin','analytic-thinning') else max(F(5,8),F(17,16)-(F(l,10000)+p)/4)
            assert F(x['upper'])==upper,(x,upper)
        else:
            i=h['index'];prev=old[i];key=prev['key'];assert h['key']==key
            ol,orr,op,oq=m.rect(prev);assert ol<=l<r<=orr and op<=p<q<=oq
            x['key']=key
            if 'mode' in h:x.update(mode=h['mode'],width=h['width'])
            elif 'mode' in prev:x.update(mode=prev['mode'],width=prev['width'])
            x['denominator']=h.get('denominator',2**22);assert x['denominator']>0
            if h.get('dual'):
                assert raw and m.admin.sha(raw)==h['dual_sha']
                x['dual']=h['dual_sha']
            elif prev.get('dual'):
                dig=prev['dual'];assert h.get('source_dual',dig)==dig
                raw=previous.read('duals/'+dig+'.json.gz');assert m.admin.sha(raw)==dig;x['dual']=dig
            else:assert k=='archive'
        digest=m.admin.sha(m.admin.jsonbytes(x));defs[digest]=(x,source,raw)
    for tag in ('scan','accepted','window/receipts'):
        base=HERE/tag
        for f in sorted(base.glob('*.json')):
            h=json.loads(f.read_bytes())
            if not h.get('accepted'):continue
            assert F(h.get('target',m.T))==m.T
            folder=base.parent if tag=='window/receipts' else base
            raw=(folder/h['dual']).read_bytes() if h.get('dual') else None
            add(h,str(f.relative_to(m.CONT)),raw)
    for path,dig,field in PROVED:
        file=m.CONT/path;data=file.read_bytes();assert m.admin.sha(data)==dig
        h=json.loads(data);assert F(h['target'])==m.T
        for x in h[field]:
            raw=(file.parent/x['dual']).read_bytes() if x.get('dual') else None
            add(x,path,raw)
    if preliminary:
        for sub in ('central/western_201','upper_delegated_cut_range_201'):
            root=m.CONT/sub
            for f in sorted((root/'receipts').glob('*.json')):
                h=json.loads(f.read_bytes())
                if not h.get('accepted') or F(h['upper'])>m.T:continue
                assert F(h['target'])==m.T
                raw=(root/h['dual']).read_bytes() if h.get('dual') else None
                add(h,str(f.relative_to(m.CONT)),raw)
        root=m.CONT/'matched/third/upper_block_next'
        for sub in ('receipts','supplement'):
            for f in sorted((root/sub).glob('*.json')):
                h=json.loads(f.read_bytes())
                if not h.get('passed') or F(h['upper'])>m.T:continue
                assert h['inputs']=='ba25cbf3072ce2ca7c7b30f999ba5422ddbdcfed3816ee44134db6bfc9b60f90'
                l,r,p,q=h['box'];method=h['kind']
                x=dict(index=h['index'],key=h['key'],l=l,r=r,p=p,q=q,method=method,upper=h['upper'],mode=h['mode'],width=h['width'])
                raw=None
                if h.get('dual_sha'):
                    d=h['dual_sha'];raw=(root/'duals'/(d+'.json.gz')).read_bytes()
                    x.update(dual=d,dual_sha=d,denominator=2**h['bits'])
                add(x,str(f.relative_to(m.CONT)),raw)
    def direct(h,raw,source):
        x={k:h[k] for k in ('l','r','p','q','mode','width','method','denominator','upper')}
        x.update(direct_box=True,dual=m.admin.sha(raw))
        assert x['dual']==h.get('dual_sha',h['dual']) and F(x['upper'])<=m.T
        key=m.admin.sha(m.admin.jsonbytes(x));defs[key]=(x,source,raw)
    for dest in ('endgame','endgame-second','endgame-central'):
        for f in sorted((HERE/dest/'receipts').glob('*.json')):
            h=json.loads(f.read_bytes());x=h['candidate']
            assert h['target']==str(m.T) and x['direct_box']
            raw=(HERE/dest/'duals'/(x['dual']+'.json.gz')).read_bytes()
            direct(x,raw,str(f.relative_to(m.CONT)))
    fr=m.CONT/'western_root_396/selected.json';rd=fr.read_bytes()
    assert m.admin.sha(rd)=='e76a5aeb107d2dac04ffd4839c459b8f468caedf4bc45d7219132cb8feb55844'
    hr=json.loads(rd);assert F(hr['target'])==m.T and hr['count']==2
    for rec in hr['leaves']:
        x=rec['candidate'];raw=(fr.parent/rec['dual_path']).read_bytes()
        direct(x,raw,str(fr.relative_to(m.CONT)))
    f=m.CONT/'far/third_west_native_low/complete.json'
    if f.is_file():
        data=f.read_bytes();assert m.admin.sha(data)=='e752987257b15a37681ed6f7baf4be0515fae00b237cac98b6b7f630a6778518'
        h=json.loads(data);assert h['complete'] and F(h['target'])==m.T
        for x in h['leaves']:direct(x,(f.parent/x['dual']).read_bytes(),str(f.relative_to(m.CONT)))
    add(dict(l=8650,r=8775,p='1/2',q=str(F(1,2)+4*(m.T-F(313,500))),upper=str(m.T),method='analytic-thinning'),'thinning')
    knots=sorted({8650,8775}|{v for h,s,d in defs.values() for v in (h['l'],h['r'])})
    for l,r in zip(knots,knots[1:]):
        add(dict(l=l,r=r,p=str(F(17,4)-F(l,10000)-4*m.T),q='1',upper=str(m.T),method='analytic-paid'),'paid')
    return defs

def rect(h):return h['l'],h['r'],F(h['p']),F(h['q'])

def select(defs,fixed=()):
    current=[(key,rect(h)) for key,(h,_,_) in defs.items()]+[(key,box) for key,box in fixed]
    xs=sorted({v for key,(a,b,p,q) in current for v in (a,b)}|{8650,8775})
    selected=set();missing=[]
    for l,r in zip(xs,xs[1:]):
        options=[(key,p,q) for key,(a,b,p,q) in current if a<=l<r<=b]
        density=F(1,2)
        while density<1:
            usable=[x for x in options if x[1]<=density<x[2]]
            if not usable:
                end=min([p for _,p,q in options if p>density]+[F(1)])
                missing.append((l,r,density,end));density=end;continue
            key,lo,density=max(usable,key=lambda row:(row[2],row[0] not in defs,row[0] in selected,not defs.get(row[0],({},))[0].get('dual'),row[0]))
            selected.add(key)
    return sorted(selected),missing

def snapshot():
    defs=load()
    from fano_geometry import regions
    fano=[('fano:'+x['source'],rect(x)) for x in regions() if x['replayed'] and F(x['score'])<=m.T]
    assigned=[('western_root',ROOT_BLOCK)]
    for path in PENDING_ASSIGNMENTS:
        h=json.loads((HERE/path).read_bytes())
        for i,(a,b,u,v) in enumerate(h['domains']):assigned.append((path+str(i),(a,b,F(u),F(v))))
    area=lambda gaps:sum((b-a)*(q-p) for a,b,p,q in gaps)
    _,gaps=select(defs,fano+assigned);_,nofano=select(defs,assigned)
    own=m.missing(*COMPONENT,[rect(h) for h,_,_ in defs.values()]+[box for _,box in fano+assigned])
    x=dict(target=str(m.T),native_candidates=len(defs),methods=Counter(h['method'] for h,_,_ in defs.values()),fano_certified_boxes=len(fano),pending_sources=[a for a,_ in assigned],remaining_native_and_fano_area=str(area(gaps)),remaining_native_area=str(area(nofano)),unclaimed_gaps=[[a,b,str(p),str(q)] for a,b,p,q in own])
    m.admin.atomic(HERE/'west-frontier.json',m.admin.jsonbytes(x))
    print(x,flush=True)
if __name__=='__main__':snapshot()
