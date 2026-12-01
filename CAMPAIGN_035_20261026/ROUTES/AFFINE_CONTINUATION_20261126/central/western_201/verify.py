"""Fresh proof-only pricing and closed-cover verification on the two frozen western rectangles."""
from collections import Counter
from fractions import Fraction as F
import argparse,gzip,json,sys
from pathlib import Path

sys.dont_write_bytecode=True
import scope as s
m=s.m

def verify(work, retained_only=False):
    assert __debug__
    s.initialize(work)
    domains=list(s.DOMAINS)
    rows=s.records()
    if retained_only:
        fence=(s.HERE/'subdelegated_wings.json').read_bytes()
        assert m.admin.sha(fence)=='ec44080c574c3fd97103fb0d8d4f16c573d5322f45613beed19fb2daa4a798a5'
        domains=[(8675,8700,F(9,16),F(5,8)),(8650,8700,F(27,32),F(7,8))]
        def inside(row):
            l,r,p,q=s.coordinates(row)
            return any(L<=l<r<=R and P<=p<q<=Q for L,R,P,Q in domains)
        rows=[(src,h) for src,h in rows if inside(h)]
    for l,r,p,q in domains:assert not m.missing(l,r,p,q,[s.coordinates(h) for _,h in rows])
    cells=[s.coordinates(h) for src,h in rows]
    selected=set()
    for L,R,P,Q in domains:
        xs=sorted({L,R}|{x for l,r,lo,hi in cells for x in (l,r) if L<x<R})
        for a,b in zip(xs,xs[1:]):
            active=[i for i,(l,r,p,q) in enumerate(cells) if l<=a<b<=r]
            x=P
            while x<Q:
                options=[i for i in active if cells[i][2]<=x<cells[i][3]]
                assert options,(a,b,x)
                rank={'thin':0,'paid':0,'archive':1,'native':1,'matched':2,'rich':3,'density':4,'extended':5,'pair':6,'oriented':7,'joint-oriented':8,'pd-joint':9,'matched-cut':10,'raw-signed':11,'common-window':12}
                keep=max(options,key=lambda i:(cells[i][3],-rank[rows[i][1]['method']],i in selected,cells[i][1]-cells[i][0]))
                selected.add(keep);x=cells[keep][3]
        assert not m.missing(L,R,P,Q,[cells[i] for i in selected])
    chosen=[]
    for j,(source,h) in enumerate(rows):
        if j in selected or source=='local':chosen.append((j,source,h))
    chosen.sort(key=lambda w:(w[2]['l'],w[2]['r'],w[2].get('mode',m.parameters(m.leaves[w[2]['index']])[0]),F(w[2]['p']),F(w[2]['q'])))
    href={m.admin.sha(m.admin.jsonbytes(z['row'])):z for z in s.baseline}
    localpaths={m.admin.sha(f.read_bytes()):f for f in (s.HERE/'receipts').glob('*.json')}
    verified=[];local=[]
    class Cuts(dict):
        # All these augmentations only append rows; storing their dimensions
        # suffices to test which nonzero multipliers use which family.
        def __setitem__(self,k,v):
            super().__setitem__(k,[len(v[0]),v[0].shape[1]-1,*map(len,v[2]),len(v[4][1])])
    for number,(j,source,h) in enumerate(chosen,1):
        i=h['index'];l,r,p,q=s.coordinates(h);key=m.leaves[i]['key'];assert key==h['key'] and i in s.ids
        L,R,P,Q=m.rect(m.leaves[i]);assert L<=l<r<=R and P<=p<q<=Q
        kind=h['method'];om,ow=m.parameters(m.leaves[i]);mode=h.get('mode',om);width=h.get('width',ow)
        usage=[]
        if h.get('extra_shas'):assert h['extra_shas']==s.shared.hashes
        if h.get('pair_sha'):assert h['pair_sha']==s.shared.pair_hash
        if h.get('orientation_shas'):assert h['orientation_shas']==s.shared.orientation_hashes
        auxfiles={'joint_orientation_sha':Path(s.joint.__file__),'pd_kernel_sha':s.HERE/'pd_kernel.py',
                  'matched_cut_sha':s.HERE/'matched_cut_rows.py','raw_signed_cut_sha':s.HERE/'raw_signed_cut.py',
                  'shell_sha':s.HERE/'common_score.py','localizer_sha':s.CONT/'matched/third/experimental/common_local.py'}
        for k,f in auxfiles.items():
            if k in h:assert h[k]==m.admin.sha(f.read_bytes()),(i,k)
        if kind=='common-window':assert F(h['score_window'])==F(1,10**8)
        if kind in ('paid','thin'):
            ub,actual=m.analytic(l,p,q);assert actual==kind
        else:
            parents=Cuts();mat=s.matrix(i,l,r,p,q,kind,mode,width,parents)
            if source=='scan':cert=m.prior(i)
            else:
                base=s.HERE if source=='local' else s.WINGS/source
                data=(base/h['dual']).read_bytes();assert m.admin.sha(data)==h['dual_sha']
                cert=json.loads(gzip.decompress(data))
            ub=s.hp.price(mat,cert,h.get('denominator',2**22))
            if parents:
                sizes=[*parents.items()]
                if sizes[-1][0]!=kind:sizes.append((kind,[len(mat[0]),mat[0].shape[1]-1,*map(len,mat[2]),len(mat[4][1])]))
                for (prev,lo),(name,hi) in zip(sizes,sizes[1:]):
                    if any(lo[j]<=index<hi[j] and z for j,part in enumerate(cert) for index,z in part):
                        usage.append(name)
        assert ub==F(h['upper'])<=m.T,(source,i,l,r,p,q,ub)
        if source=='local':
            dig=m.admin.sha(m.admin.jsonbytes(h));path=localpaths[dig]
            record=dict(h,source_receipt=str(path.relative_to(s.HERE)),receipt_sha256=dig,selected=j in selected,new_row_families=usage)
            local.append(record)
        else:
            z=href[m.admin.sha(m.admin.jsonbytes(h))]
            record=dict(h,source_receipt=f'{source}/{z["file"]}',receipt_sha256=z['sha'],selected=j in selected)
        if j in selected:verified.append(dict(record,source=source))
        if number%30==0:print('Verified',number,len(chosen),flush=True)
    summary=dict(target=str(m.T),model_identity=s.identity,selector=s.DELEGATION,indices=sorted({h["index"] for _,h in rows}),assigned_indices=s.ids,
                 domains=[[l,r,str(p),str(q)] for l,r,p,q in domains],local_leaves=local,selected=verified,complete_geometry=True,
                 methods=dict(Counter(v['method'] for v in verified)),max_upper=str(max(F(v['upper']) for v in verified)),
                 proof_sources={f.name:m.admin.sha(f.read_bytes()) for f in (Path(__file__),Path(s.__file__),s.HERE/'inputs.json')})
    names=[s.HERE/n for n in ('scope.py','verify.py','pd_kernel.py','matched_cut_rows.py','raw_signed_cut.py','common_score.py','inputs.json')]
    names.extend([Path(s.shared.__file__),Path(s.joint.__file__),Path(s.hp.__file__),s.CONT/'matched/third/experimental/common_local.py'])
    summary['row_and_verifier_sources']={str(f.relative_to(s.CONT)):m.admin.sha(f.read_bytes()) for f in names}
    output='retained_verified.json' if retained_only else 'complete.json'
    m.admin.atomic(s.HERE/output,m.admin.jsonbytes(summary))
    print('CLOSED',len(s.ids),'indexed witness regions;',len(local),'local receipts;',len(verified),'selected leaves;',summary['max_upper'],flush=True)
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--work',required=True,type=Path);ap.add_argument('--retained-only',action='store_true');args=ap.parse_args();verify(args.work,args.retained_only)
