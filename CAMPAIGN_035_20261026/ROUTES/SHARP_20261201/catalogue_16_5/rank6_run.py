"""Finish closed rank-six quotient intervals with stored extremal-price certificates."""
import argparse,fcntl,hashlib,json,subprocess,time
from pathlib import Path
import native,rank6_post
from quotients import put

def sha(f):return hashlib.sha256(f.read_bytes()).hexdigest()
def scan(a,b,work,root,ledger):
    expected=next(z for z in ledger['ranks'] if z['rank']==6)
    q=root/'quotients'/expected['file'];assert sha(q)==expected['sha256'] and 0<=a<=b<expected['orbits']==648
    folder=root/'shards'/f'r6-{a:05d}-{b:05d}';folder.mkdir(exist_ok=True)
    receipt=folder/'rank6-receipt.json'
    if receipt.exists():
        v=json.loads(receipt.read_bytes());assert v['first']==a and v['last']==b
        for f,h in v['files'].items():assert sha(folder/f)==h
        return
    start=time.monotonic();grad=folder/'gradient.data';cl=folder/'gradient-provenance.json'
    if grad.exists():
        if cl.exists():
            j=json.loads(cl.read_bytes());assert j['sha']==sha(grad) and j['source']==sha(work/'catalogue_gradients.cpp')
        else:
            previous=json.loads((folder/'receipt.json').read_bytes());assert previous['gradient_sha256']==sha(grad) and previous['first']==a and previous['last']==b
    else:
        partial=folder/'primary.partial'
        with partial.open('wb') as f,(folder/'native.log').open('wb') as log:
            subprocess.run([str(work/'catalogue_gradients'),str(q),str(a),str(b)],stdout=f,stderr=log,check=True)
        assert partial.read_bytes().splitlines()[-1].endswith(b' post-minor cut spaces');partial.replace(grad)
        put(cl,(json.dumps(dict(first=a,last=b,source=sha(work/'catalogue_gradients.cpp'),sha=sha(grad)))+'\n').encode())
    lines=grad.read_bytes().splitlines()
    for x in lines[:-1]:
        c,i,n,*rows=x.split();assert c==b'C' and a<=int(i)<=b and int(n)>0 and 6<=len(rows)<=10
    rank6_post.audit(folder,work)
    left=folder/'exterior-pending.data';pending=left.read_bytes().splitlines()
    old=folder/'covers.data';oldr=folder/'receipt.json'
    if old.exists() and oldr.exists():
        previous=json.loads(oldr.read_bytes());assert previous['cover_sha256']==sha(old)
        oldrows=old.read_bytes().splitlines();assert len(oldrows)==len(lines)-1
        table=dict(zip(lines[:-1],oldrows))
        answers=[table[x] for x in pending]
    else:
        raw=subprocess.run([str(work/'catalogue_covers')],input=left.read_bytes(),stdout=subprocess.PIPE,check=True).stdout
        answers=raw.splitlines()
    assert len(answers)==len(pending)
    put(folder/'pending-covers.data',b'\n'.join(answers)+b'\n' if answers else b'')
    bad=[]
    for x,y in zip(pending,answers):
        _,k,_,*basis=x.split();i,r,c,num,ori=map(int,y.split())
        assert int(k)==i and r==len(basis) and c>=0 and num>0 and 0<=ori<=1024*c
        # All orientations of any residual space are conventionally kept here: the
        # exact physical scorer has not yet intersected the two orientation masks.
        if ori:bad.append(dict(quotient=i,physical_rank=r,raw_orientations=ori,basis=list(map(int,basis))))
    fns=['gradient.data','exterior-mixtures.txt.gz','exterior-check.data','exterior-pending.data','exterior-receipt.json','pending-covers.data']
    result=dict(pin=native.PIN,threshold='16/5',rank=6,first=a,last=b,post_minor=int(lines[-1].split()[0]),gradient_candidates=len(lines)-1,unpriced_gradient_spaces=len(answers),surviving_physical_spaces=bad,files={f:sha(folder/f) for f in fns},sec=round(time.monotonic()-start,2))
    put(receipt,(json.dumps(result,indent=2)+'\n').encode());print(a,b,len(lines)-1,len(answers),len(bad),flush=True)

def main(o):
    root=native.HERE;rank6_post.build(o.work);native.build(o.work,'catalogue_gradients');native.build(o.work,'catalogue_covers')
    ledger=json.loads((root/'quotients/quotient-receipts.json').read_bytes())
    assert ledger['pin']==native.PIN and ledger['level']=='16/5'
    steps=[(0,15),(16,63)]+[(a,min(647,a+15)) for a in range(64,648,16)]
    for a,b in steps:
        if o.first<=a<=b<=o.last:scan(a,b,o.work,root,ledger)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--work',type=Path,default=Path('/private/tmp/levine-sharp-rank6-postscan'));p.add_argument('--first',type=int,default=0);p.add_argument('--last',type=int,default=647);o=p.parse_args()
    with (native.HERE/f'r6-worker-{o.first}-{o.last}.lock').open('a') as f:
        fcntl.flock(f,fcntl.LOCK_EX|fcntl.LOCK_NB);main(o)
