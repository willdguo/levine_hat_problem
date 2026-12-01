"""Reprice a selected exact subcover in a separate process, including analytic leaves."""
from fractions import Fraction as F
from pathlib import Path
import argparse,gzip,json,sys
sys.dont_write_bytecode=True
import model as s,region as rg,weighted_count,unrestricted_marks

def select(rows):
    boxes=[rg.rect(h) for h in rows];chosen=set()
    links=sorted({k for l,r,p,q in boxes for k in (l,r)}|{8775,8900})
    for l,r in zip(links,links[1:]):
        active=[i for i,(a,b,p,q) in enumerate(boxes) if a<=l<r<=b]
        runs=rg.missing(l,r,F(1,2),F(1),[boxes[i] for i in active])
        cuts=sorted({F(1,2),F(1)}|{k for _,_,u,v in runs for k in (u,v)})
        for lo,hi in zip(cuts,cuts[1:]):
            if any(u<=lo<hi<=v for _,_,u,v in runs):continue
            x=lo
            while x<hi:
                opts=[i for i in active if boxes[i][2]<=x<boxes[i][3]]
                assert opts,(l,r,x)
                i=max(opts,key=lambda i:(boxes[i][3],rows[i]['method'] in ('thin','paid'),i in chosen,boxes[i][1]-boxes[i][0]))
                chosen.add(i);x=boxes[i][3]
    return [rows[i] for i in sorted(chosen)]

def run(o):
    s.initialize(o.work);rows=rg.records()
    chosen=select(rows);gaps=rg.missing(*rg.DOMAIN,[rg.rect(h) for h in chosen])
    assert gaps==rg.missing(*rg.DOMAIN,[rg.rect(h) for h in rows])
    if not o.partial:
        assert not gaps
        s.native.cover.check_cover([rg.rect(h) for h in chosen],s.T,8775,8900,allow_overlaps=True)
    ordered=sorted(chosen,key=lambda h:(h['l'],h['r'],h.get('mode',0),F(h['p'])))
    for pos,h in enumerate(ordered,1):
        l,r,p,q=rg.rect(h)
        assert 8775<=l<r<=8900 and F(1,2)<=p<q<=1 and F(h['target'])==s.T
        kind=h['method']
        if kind in ('paid','thin'):
            u,how=s.prev.analytic(l,p,q);assert kind==how
        elif 'index' in h:
            assert s.scan_record(h['index'])==h
            u=F(h['upper'])
        else:
            assert kind in ('weighted-window','unrestricted-marks') and h['identity']==s.identity
            mode,width=h['mode'],F(h['width'])
            assert h['weighted_count']==s.admin.sha(Path(weighted_count.__file__).read_bytes())
            if kind=='unrestricted-marks':
                assert mode==36 and h['marks_sha']==s.admin.sha(Path(unrestricted_marks.__file__).read_bytes())
                mat=unrestricted_marks.build(s,l,r,p,q,width,weighted_count)
            else:
                assert mode in (25,36)
                mat=s.matrix(l,r,p,q,mode,width,'common-window')
                mat=weighted_count.augment(mat,s.context(l,r,mode,width)[3],F(l,10000),F(r,10000),p,q)
            d=(s.HERE/h['dual']).read_bytes();assert s.admin.sha(d)==h['dual_sha']
            u=s.price(mat,json.loads(gzip.decompress(d)),h['denominator'])
        assert u==F(h['upper'])<=s.T
        if pos%50==0:print('Verified',pos,len(ordered),flush=True)
    out=dict(target=str(s.T),domain=[8775,8900,'1/2','1'],complete=not gaps,identity=s.identity,leaves=ordered,
             gaps=[[l,r,str(p),str(q)] for l,r,p,q in gaps],source_pin=s.prev.PIN,model_sha=s.admin.sha(Path(s.__file__).read_bytes()),
             verifier_sha=s.admin.sha(Path(__file__).read_bytes()),weighted_count_sha=s.admin.sha(Path(weighted_count.__file__).read_bytes()))
    dest=s.HERE/('verified-partial.json' if o.partial else 'complete.json');s.admin.atomic(dest,s.admin.jsonbytes(out))
    print('VERIFIED',len(ordered),'gaps',len(gaps),s.admin.sha(dest.read_bytes()),flush=True)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--work',type=Path,required=True);p.add_argument('--partial',action='store_true');run(p.parse_args())
