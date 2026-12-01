"""Freeze or reprice a closed cover using individually source-backed conditional ceilings."""
import argparse
from collections import Counter
from fractions import Fraction as F
from pathlib import Path
import gzip,hashlib,json,sys
sys.dont_write_bytecode=True
import scope as s
m=s.m
BRIDGE=s.HERE/'bridge'

def select(work,target):
    s.initialize(work);BRIDGE.mkdir(exist_ok=True);duals=BRIDGE/'duals';duals.mkdir(exist_ok=True)
    candidates=[]
    for source,folder in [('scan',s.WINGS/'scan'),('accepted',s.WINGS/'accepted'),('near',s.WINGS/'near'),('local',s.HERE/'receipts'),('local-near',s.HERE/'near')]:
        if not folder.exists():continue
        for f in sorted(folder.glob('*.json')):
            raw=f.read_bytes();h=json.loads(raw)
            if h.get('index') not in s.ids or h.get('upper') in (None,'None'):continue
            assert h['identity']==s.identity
            if F(h['upper'])>target:continue
            if h['method'] not in ('thin','paid') and source!='scan' and not h.get('dual'):continue
            if h.get('dual'):
                path=(s.HERE/h['dual'] if source in ('local','local-near') else folder/h['dual'])
                if not path.exists() or m.admin.sha(path.read_bytes())!=h['dual_sha']:continue
            candidates.append((source,f,h))
    boxes=[s.coordinates(h) for _,_,h in candidates]
    knots=sorted({8775,8900}|{v for l,r,p,q in boxes for v in (l,r)})
    chosen=set();analytic=[]
    for l,r in zip(knots,knots[1:]):
        eligible=[(i,v[2],v[3]) for i,v in enumerate(boxes) if v[0]<=l<r<=v[1]]
        threshold=F(1,2)+4*(target-F(313,500))
        cut=F(17,4)-F(l,10000)-4*target
        eligible += [(-1,F(1,2),threshold),(-2,cut,F(1))]
        x=F(1,2)
        while x<1:
            poss=[rec for rec in eligible if rec[1]<=x<rec[2]]
            assert poss,(l,r,x,target)
            def order(v):
                i,_,q=v
                return (q,i in chosen,i<0 or candidates[i][0]=='scan',str(i))
            i,p,q=max(poss,key=order)
            if i>=0:chosen.add(i)
            else:
                u,method=m.analytic(l,p,q);assert u<=target
                analytic.append(dict(l=l,r=r,p=str(p),q=str(q),method=method,upper=str(u)))
            x=q
    leaves=[]
    for i in sorted(chosen,key=lambda k:boxes[k]):
        source,f,h=candidates[i];l,r,p,q=boxes[i];old=m.leaves[h['index']];om,ow=m.parameters(old)
        rec=dict(index=h['index'],key=old['key'],l=l,r=r,p=str(p),q=str(q),method=h['method'],
                 mode=h.get('mode',om),width=str(h.get('width',ow)),upper=h['upper'],
                 denominator=h.get('denominator',2**22),source=source,receipt=str(f.relative_to(s.CONT)),receipt_sha256=m.admin.sha(f.read_bytes()))
        assert rec['key']==h.get('key',rec['key'])
        if h.get('dual'):
            path=(s.HERE/h['dual'] if source in ('local','local-near') else f.parent/h['dual'])
            data=path.read_bytes();digest=m.admin.sha(data);assert digest==h['dual_sha']
            dest=duals/(digest+'.json.gz')
            if dest.exists():assert m.admin.sha(dest.read_bytes())==digest
            else:m.admin.atomic(dest,data)
            rec['dual']=str(dest.relative_to(BRIDGE));rec['dual_sha']=digest
        leaves.append(rec)
    rect=[(h['l'],h['r'],F(h['p']),F(h['q'])) for h in leaves+analytic]
    m.native.cover.check_cover(rect,target,8775,8900,allow_overlaps=True)
    result=dict(target=str(target),pricing_premise=str(m.T),scope=[8775,8900,'1/2','1'],identity=m.ident,
                delegated_sha256=s.DELEGATION,complete_geometry=True,replayed=False,leaves=leaves,
                analytic=analytic,counts=dict(Counter(h['source'] for h in leaves)))
    filename=BRIDGE/'selected.json';m.admin.atomic(filename,m.admin.jsonbytes(result))
    print('BRIDGE SELECTED',len(leaves),len(analytic),'frozen duals',sum('dual' in r for r in leaves),'sha',m.admin.sha(filename.read_bytes()),flush=True)
    return result

def verify(work,report=None):
    s.initialize(work);file=BRIDGE/'selected.json';data=file.read_bytes();doc=json.loads(data);target=F(doc['target'])
    assert doc['identity']==m.ident and F(doc['pricing_premise'])==m.T and m.T<=target<=m.OLD
    rows=doc['leaves'];anal=doc['analytic']
    m.native.cover.check_cover([(h['l'],h['r'],F(h['p']),F(h['q'])) for h in rows+anal],target,8775,8900,allow_overlaps=True)
    for h in anal:
        u,k=m.analytic(h['l'],F(h['p']),F(h['q']));assert k==h['method'] and u==F(h['upper'])<=target
    for j,h in enumerate(rows):
        idx=h['index'];assert idx in s.ids and h['key']==m.leaves[idx]['key']
        l,r,p,q=s.coordinates(h);kind=h['method']
        if kind in ('paid','thin'):
            u,method=m.analytic(l,p,q);assert method==kind
        else:
            mat=s.matrix(idx,l,r,p,q,kind,h['mode'],h['width'])
            if h.get('dual'):
                buf=(BRIDGE/h['dual']).read_bytes();assert m.admin.sha(buf)==h['dual_sha'];cert=json.loads(gzip.decompress(buf))
            else:assert h['source']=='scan';cert=m.prior(idx)
            u=s.hp.price(mat,cert,h['denominator'])
        assert u==F(h['upper']) and max(u,m.T)<=target
        if j%50==0:print('Verified',j+1,'/',len(rows),flush=True)
    out=dict(selected_sha256=m.admin.sha(data),leaf_count=len(rows),analytic_count=len(anal),target=str(target),pricing_premise=str(m.T),complete=True)
    m.admin.atomic(BRIDGE/'verified.json' if report is None else report,m.admin.jsonbytes(out));print('BRIDGE VERIFIED',out,flush=True)
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('action',choices=['select','verify']);ap.add_argument('--target',type=F,default=F(628391,1000000));ap.add_argument('--work',type=Path,required=True);ap.add_argument('--report',type=Path);a=ap.parse_args()
    if a.action=='select':select(a.work,a.target)
    else:verify(a.work,a.report)
