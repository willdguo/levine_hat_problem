"""Freeze an independent full band envelope or target, using actual native duals."""
from fractions import Fraction as F
from collections import Counter
from bisect import bisect_left
import gzip
import json
import os
from pathlib import Path
import tempfile
import check as state

HERE=Path(__file__).resolve().parent
OUT=HERE/'proof_packet_201_320'
OUT.mkdir(exist_ok=True)
LIMIT=F(201,320)
TARGET=state.TARGET
ex=HERE.parent/'stronger'/'proof_packet'
base_packet=json.loads(gzip.decompress((ex/'central_6284.json.gz').read_bytes()))
assert state.proof.sha((ex/'central_6284.json.gz').read_bytes())==state.PKT_SHA
root_input=state.proof.sha((HERE/'inputs.json').read_bytes())
candidates=[]
for folder,kind in [(HERE,'parents'),(HERE/'intervals','intervals'),(HERE/'oriented-22','or22'),(HERE/'oriented-30','or30')]:
    config=(folder/'inputs.json').read_bytes()
    source=state.proof.sha(config)
    assert F(json.loads(config)['target'])==TARGET
    for path in sorted((folder/'receipts').glob('*.json')):
        raw=path.read_bytes();row=json.loads(raw)
        assert row['inputs']==root_input
        if kind!='parents':assert row['source']==source
        upper=F(row['upper'])
        assert row['passed']==(upper<=TARGET)
        if upper>LIMIT:continue
        l,r,p,q=row['box'];p,q=F(p),F(q)
        assert 8400<=l<r<=8650 and r>8500 and F(1,2)<=p<q<=1
        stage=row['method']
        dref=None
        key=None
        if kind=='parents':
            i=row['source_index'];h=base_packet['leaves'][i]
            assert h['key']==row['key'] and h['box']==row['box']
            key=h['key']
            if row.get('dual_sha'):
                f=HERE/'duals'/(row['dual_sha']+'.json.gz');assert state.proof.sha(f.read_bytes())==row['dual_sha']
                dref=('file',f)
            elif stage!='paid':
                dref=('packed',h['dual']) if 'dual' in h else ('archive',key)
        else:
            stage='raw-grid' if kind=='intervals' else 'oriented'
            f=folder/'duals'/(row['dual_sha']+'.json.gz');assert state.proof.sha(f.read_bytes())==row['dual_sha']
            dref=('file',f)
        if stage=='paid':
            assert upper==max(F(5,8),F(17,16)-(F(l,10000)+p)/4)
        candidates.append(dict(box=(l,r,p,q),key=key,method=stage,
                    bits=30 if kind=='or30' else 22,upper=upper,ref=dref,
                    source=str(path.relative_to(HERE)),sha=state.proof.sha(raw)))
xs=sorted({8500,8650,*[z for v in candidates for z in v['box'][:2] if 8500<z<8650]})
ys=sorted({F(1,2),F(1),*[z for v in candidates for z in v['box'][2:]]})
nY=len(ys)-1
complete=(1<<((len(xs)-1)*nY))-1
def mask(box):
    l,r,p,q=box;l=max(8500,l);r=min(8650,r);left,right=bisect_left(ys,p),bisect_left(ys,q)
    bar=((1<<(right-left))-1)<<left
    return sum(bar<<(i*nY) for i in range(bisect_left(xs,l),bisect_left(xs,r)))
def union(items):
    val=0
    for v in items:val |=v['mask']
    return val
for h in candidates:h['mask']=mask(h['box'])
policies=[
 ('native-only',lambda h:h['method'] in ('paid','archive')),
 ('old-supplements',lambda h:h['method']!='oriented'),
 ('all-22-bit',lambda h:h['bits']==22),
 ('all',lambda h:True)]
for policy,allow in policies:
    usable=[h for h in candidates if allow(h)]
    if union(usable)==complete:break
else:raise RuntimeError('No verified finite envelope covers this band')
# Prioritize proof-only analytic and externally archived weights.
chosen=[];missing=complete
free=[h for h in usable if h['ref'] is None or h['ref'][0]=='archive']
for pool in (free,usable):
    while missing:
        best=max(pool,key=lambda h:((h['mask']&missing).bit_count(),-len(h['source'])))
        benefit=best['mask']&missing
        if not benefit:break
        chosen.append(best);missing ^=benefit
assert not missing
# Remove any now-redundant early analytic/archived boxes as well.
for i in range(len(chosen)-1,-1,-1):
    if union(chosen[:i]+chosen[i+1:])==complete:chosen.pop(i)
chosen.sort(key=lambda h:(h['box'][:2],h['box'][2:],h['method'],h['source']))
parts=[];pindex={};duals=[];dindex={};leaves=[];provenance=[]
for h in chosen:
    l,r,p,q=h['box'];entry=dict(box=[l,r,str(p),str(q)],method=h['method'],bits=h['bits'],upper=str(h['upper']))
    if h['key'] is not None:entry['key']=h['key']
    if h['ref'] and h['ref'][0]!='archive':
        tag,x=h['ref']
        c=json.loads(gzip.decompress(x.read_bytes())) if tag=='file' else [base_packet['parts'][i] for i in base_packet['duals'][x]]
        positions=[]
        for piece in c:
            b=state.proof.jsonbytes(piece)
            if b not in pindex:pindex[b]=len(parts);parts.append(piece)
            positions.append(pindex[b])
        k=tuple(positions)
        if k not in dindex:dindex[k]=len(duals);duals.append(positions)
        index=dindex[k];assert [parts[j] for j in duals[index]]==c
        entry['dual']=index
    leaves.append(entry)
    provenance.append(dict(source=h['source'],source_sha=h['sha'],conditional_upper=str(h['upper'])))
packet=dict(format=1,source=state.proof.PIN,target=str(TARGET),ceiling=str(LIMIT),band=[8500,8650],
            density=['1/2','1'],inverse_grid=10000,archive=state.ARC,archive_sha=state.proof.ARCHIVES[state.ARC],
            parts=parts,duals=duals,leaves=leaves)
data=gzip.compress(state.proof.jsonbytes(packet),mtime=0)
dest=OUT/'central_201_320.json.gz'
assert not dest.exists() or dest.read_bytes()==data,'Refusing to overwrite an already frozen export'
state.proof.atomic(dest,data)
state.proof.atomic(HERE/'strict_201_320-provenance.json',state.proof.jsonbytes(dict(method=policy,
    packet_sha=state.proof.sha(data),grid_intervals=[len(xs)-1,nY],selected=provenance)))
print(policy,len(leaves),Counter((x['method'],x['bits']) for x in leaves),len(duals),len(data),state.proof.sha(data),
      'max',max(h['upper'] for h in chosen),'near misses',sum(h['upper']>TARGET for h in chosen))
