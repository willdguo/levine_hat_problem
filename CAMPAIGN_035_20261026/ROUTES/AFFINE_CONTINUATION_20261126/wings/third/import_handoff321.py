"""Independently price the separate whole-parent Fano-free witness."""
from fractions import Fraction as F
import gzip,json,sys
from pathlib import Path
import model as m
m.initialize(Path(sys.argv[1]));import strengthen as sh
sh.init();up=m.CONT/'matched/third/upper_leaf_321';report=up/'standard-verified.json';raw=report.read_bytes();v=json.loads(raw);assert v['closed'] and F(v['target'])==m.T and v['index']==321
cells=[]
for h in v['selected']:
    i=h['index'];assert i==321 and h['key']==m.leaves[i]['key'];l,r,p,q=h['box'];p,q=F(p),F(q);kind=h['kind'];mode,width=h['mode'],h['width'];mat=sh.make(i,l,r,p,q,mode,width,kind)
    bits=(up/'duals'/(h['dual_sha']+'.json.gz')).read_bytes();assert m.admin.sha(bits)==h['dual_sha'] and h['denominator_bits']==22
    z=m.base.certify(mat,json.loads(gzip.decompress(bits)));assert z==F(h['exact_upper'])<=m.T
    dest=m.HERE/'accepted';name='handoff-321-'+h['dual_sha'][:14];df=dest/(name+'.dual.json.gz');m.admin.atomic(df,bits)
    record=dict(index=i,key=h['key'],l=l,r=r,p=str(p),q=str(q),method=kind,mode=mode,width=width,target=str(m.T),upper=str(z),identity=m.admin.sha(m.admin.jsonbytes(m.ident)),accepted=True,denominator=2**22,dual=df.name,dual_sha=h['dual_sha'],extra_shas=sh.hashes,orientation_shas=sh.orientation_hashes,pair_sha=sh.pair_hash,handoff_proof=m.admin.sha(raw))
    m.admin.atomic(dest/(name+'.json'),m.admin.jsonbytes(record));cells.append((l,r,p,q))
assert not m.missing(*m.rect(m.leaves[321]),cells);print('Imported complete',321,z,m.admin.sha(raw),flush=True)
