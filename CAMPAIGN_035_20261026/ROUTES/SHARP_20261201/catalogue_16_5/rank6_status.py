"""Check all frozen rank-six arithmetic reports, validating each physical and gradient join."""
from pathlib import Path
import argparse,hashlib,json
import native
from quotients import put
HERE=native.HERE

def hashdata(data):return hashlib.sha256(data).hexdigest()
def run(final=False):
    q=json.loads((HERE/'quotients/quotient-receipts.json').read_bytes())
    assert q['level']=='16/5' and q['pin']==native.PIN
    row=next(x for x in q['ranks'] if x['rank']==6);assert row['orbits']==648
    assert hashdata((HERE/'quotients'/row['file']).read_bytes())==row['sha256']
    seen=set();inc=[];weights=[];total_raw=pos=post_minor=covers=visits=0
    files=sorted((HERE/'shards').glob('r6-*/rank6-receipt.json'))
    for f in files:
        h=json.loads(f.read_bytes());d=f.parent
        assert h['pin']==native.PIN and h['threshold']=='16/5' and h['rank']==6
        a,b=h['first'],h['last'];assert 0<=a<=b<648 and not seen.intersection(range(a,b+1))
        seen.update(range(a,b+1))
        for file,dig in h['files'].items():assert hashdata((d/file).read_bytes())==dig
        gradient=(d/'gradient.data').read_bytes().splitlines()
        assert gradient[-1]==f"{h['post_minor']} post-minor cut spaces".encode()
        raw=gradient[:-1];mix=(d/'exterior-check.data').read_bytes().splitlines()
        assert len(raw)==len(mix)==h['gradient_candidates']
        if not raw:assert h['unpriced_gradient_spaces']==0
        rest=[]
        for src,line in zip(raw,mix,strict=True):
            c,i,u,*basis=src.split();qi,old,left=map(int,line.split())
            assert c==b'C' and a<=int(i)==qi<=b and int(u)==old and 0<=left<=old
            if left:rest.append(src)
        assert rest==(d/'exterior-pending.data').read_bytes().splitlines() and len(rest)==h['unpriced_gradient_spaces']
        replies=(d/'pending-covers.data').read_bytes().splitlines();assert len(replies)==len(rest)
        resulting=[]
        for src,rep in zip(rest,replies,strict=True):
            c,i,u,*basis=src.split();qi,p,n,nodes,r=map(int,rep.split())
            assert qi==int(i) and len(basis)==p and n>=0 and nodes>0 and 0<=r<=1024*n
            covers+=n;visits+=nodes
            if r:resulting.append(dict(quotient=qi,physical_rank=p,raw_orientations=r,basis=list(map(int,basis))))
        assert resulting==h['surviving_physical_spaces'];inc+=resulting
        total_raw+=len(raw);pos+=len(rest);post_minor+=h['post_minor']
        weights.append(dict(first=a,last=b,report_sha=hashdata(f.read_bytes())))
    gaps=sorted(set(range(648))-seen)
    assert not final or not gaps
    data=dict(pin=native.PIN,strict_level='16/5',rank=6,orbit_count=648,checked=len(seen),unprocessed=gaps,complete=not gaps,post_minor=post_minor,raw_gradient_candidates=total_raw,post_pricing_gradient_candidates=pos,required_physical_covers=covers,required_physical_nodes=visits,potentially_unpriced=inc,shards=weights,quotient_sha=row['sha256'])
    out=HERE/('rank6-complete.json' if not gaps else 'rank6-progress.json');put(out,(json.dumps(data,indent=2)+'\n').encode())
    print(len(seen),'of 648',total_raw,'raw gradient',pos,'post-pricing',len(inc),'physical residuals',hashdata(out.read_bytes()))
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--final',action='store_true');args=p.parse_args();run(args.final)
