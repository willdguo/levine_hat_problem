"""Verify the selected closed cover, using the frozen inputs and no optimization."""
import argparse
from collections import Counter
from fractions import Fraction as F
from hashlib import sha256
import gzip
import json
from pathlib import Path
import sys
from datetime import datetime,timezone

sys.dont_write_bytecode=True
import scope as s
m=s.m
H=s.HERE


def reports():
    rows=[]
    for ent in s.baseline:
        row=ent['row']
        assert s.identity==row['identity'] and row['index'] in s.ids
        rows.append((ent['source'],ent['file'],ent['sha'],row,ent.get('frozen_dual')))
    for path in sorted((H/'receipts').glob('*.json')):
        data=path.read_bytes();row=json.loads(data)
        assert s.identity==row['identity'] and row['index'] in s.ids
        assert row['assignment']==s.DELEGATION and row['construction']==m.admin.sha((H/'inputs.json').read_bytes())
        rows.append(('local',path.name,m.admin.sha(data),row,row.get('dual')))
    return rows


def verify(work):
    if not __debug__:raise RuntimeError('Use Python assertions.')
    s.initialize(work)
    rows=reports();assert rows
    rects=[];checked=[];methods=Counter();values=[]
    for source,file,h,row,dual in rows:
        i=row['index'];l,r,p,q=s.coordinates(row)
        ll,rr,lo,hi=m.rect(m.leaves[i])
        assert ll<=l<r<=rr and lo<=p<q<=hi and F(row['upper'])<=m.T
        assert row.get('key',m.leaves[i]['key'])==m.leaves[i]['key']
        assert any(a<=l<r<=b and c<=p<q<=d for a,b,c,d in s.DOMAINS)
        rects.append((l,r,p,q))
    gaps=[gap for box in s.DOMAINS for gap in m.missing(*box,rects)]
    assert not gaps, (len(gaps),gaps[:3])
    assert all(not m.missing(*m.rect(m.leaves[i]),rects) for i in s.ids)
    start=datetime.now(timezone.utc).isoformat(timespec='seconds')
    print(start,'Fresh full geometry and pricing',len(rows),'receipts',flush=True)
    for j in sorted(range(len(rows)),key=lambda j:(rects[j][:2],rows[j][3].get('mode',0),rows[j][3].get('width',''),rects[j][2])):
        source,file,h,row,dual=rows[j];i=row['index'];l,r,p,q=rects[j]
        kind=row['method'];params=m.parameters(m.leaves[i]);mode=row.get('mode',params[0]);width=row.get('width',params[1])
        den=row.get('denominator',2**22);assert type(den) is int and den>0
        if kind in ('thin','paid'):
            u,method=m.analytic(l,p,q);assert method==kind and dual is None
        else:
            mat=s.matrix(i,l,r,p,q,kind,mode,width)
            if dual:
                data=(H/dual).read_bytes();assert m.admin.sha(data)==row['dual_sha']
                cert=json.loads(gzip.decompress(data))
            else:
                assert source=='scan';cert=m.prior(i)
            u=s.hp.price(mat,cert,den)
        assert u==F(row['upper'])<=m.T,(i,u,row['upper'])
        c=dict(source=source,file=file,receipt_sha256=h,index=i,key=m.leaves[i]['key'],l=l,r=r,p=str(p),q=str(q),method=kind,
               upper=str(u),mode=mode,width=width,denominator=den)
        if dual:c.update(dual=dual,dual_sha=row['dual_sha'])
        checked.append(c);methods[kind]+=1;values.append(u)
        if len(checked)%15==0:print('Repriced',len(checked),'/',len(rows),flush=True)
    result=dict(complete=True,target=str(m.T),domains=[[l,r,str(p),str(q)] for l,r,p,q in s.DOMAINS],
                assignment_sha=s.DELEGATION,inputs_sha=m.admin.sha((H/'inputs.json').read_bytes()),
                source_pin=m.PIN,source_profiles=m.PROFILE,identity=s.identity,closed_parents=s.ids,
                receipts=checked,leaf_count=len(checked),counts=methods,max_upper=str(max(values)),
                max_numerical_upper=str(max(u for u,c in zip(values,checked) if c['method'] not in ('thin','paid'))))
    m.admin.atomic(H/'complete.json',m.admin.jsonbytes(result))
    finish=datetime.now(timezone.utc).isoformat(timespec='seconds')
    m.admin.atomic(H/'replay_receipt.json',m.admin.jsonbytes(dict(complete_sha=m.admin.sha((H/'complete.json').read_bytes()),
        verifier_sha=m.admin.sha(Path(__file__).read_bytes()),start_utc=start,end_utc=finish,exit_code=0,
        target=str(m.T),domain_count=2,parents=18,leaves=len(checked),counts=methods)))
    print('COMPLETE',len(checked),'leaves',dict(methods),'max',max(values),flush=True)

if __name__=='__main__':
    arg=argparse.ArgumentParser();arg.add_argument('--work',required=True,type=Path)
    verify(arg.parse_args().work.resolve())
