"""Reprice and map the owner's direct boxes to the original assigned indices."""
from fractions import Fraction as F
import gzip,json,sys
from pathlib import Path
import scope as s
m=s.m

def main():
    s.initialize(Path(sys.argv[1]).resolve())
    src=s.WINGS/'endgame-central';fixed=(s.HERE/'subdelegated_wings.json').read_bytes()
    assert m.admin.sha(fixed)=='ec44080c574c3fd97103fb0d8d4f16c573d5322f45613beed19fb2daa4a798a5'
    data=json.loads(fixed);l0,r0,p0,q0=data['exclusive_rectangle'];p0,q0=F(p0),F(q0)
    rows=s.records();added=[]
    for fp in sorted((src/'receipts').glob('*.json')):
        raw=fp.read_bytes();rec=json.loads(raw);h=rec['candidate']
        l,r,p,q=h['l'],h['r'],F(h['p']),F(h['q'])
        assert l0<=l<r<=r0 and p0<=p<q<=q0
        assert F(rec['target'])==m.T and h['direct_box'] and F(h['upper'])<=m.T
        origin=[i for i in data['intersecting_original_indices'] if (
            (lambda b:b[0]<=l<r<=b[1] and b[2]<=p<q<=b[3])(m.rect(m.leaves[i])))]
        assert len(origin)==1,(h,origin)
        i=origin[0];mode,width=m.parameters(m.leaves[i])
        assert (int(h['mode']),F(h['width']))==(mode,F(width)) and h['method']=='common-window'
        archive=(src/'duals'/(h['dual']+'.json.gz')).read_bytes()
        assert m.admin.sha(archive)==h['dual']
        c=json.loads(gzip.decompress(archive));den=h.get('denominator',2**22)
        mat=s.matrix(i,l,r,p,q,'common-window',mode,width)
        bound=s.hp.price(mat,c,den)
        assert bound==F(h['upper'])<=m.T
        s.publish(rows,i,l,r,p,q,'common-window',mode,width,bound,c,den)
        added.append(dict(index=i,box=[l,r,str(p),str(q)],source_file=str(fp.relative_to(s.CONT)),
                          source_sha=m.admin.sha(raw),source_dual=h['dual'],
                          upper=str(bound),denominator=den,local=s.m.admin.sha(m.admin.jsonbytes(rows[-1][1]))))
        print('Imported',i,l,r,p,q,bound,flush=True)
    assert not m.missing(l0,r0,p0,q0,[s.coordinates(dict(l=x['box'][0],r=x['box'][1],p=x['box'][2],q=x['box'][3])) for x in added])
    m.admin.atomic(s.HERE/'wings_import.json',m.admin.jsonbytes(dict(target=str(m.T),fence=m.admin.sha(fixed),leaves=added,complete=True)))
    print('Combined status',s.snap(rows),flush=True)
if __name__=='__main__':main()
