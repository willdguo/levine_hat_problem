"""Restartable exact higher-stage re-evaluation using the frozen M05 donors."""
import argparse
from collections import Counter
import fcntl
from fractions import Fraction as F
import json
from pathlib import Path
import time
import model as m

HERE=m.HERE
DOMAIN=(8500,8650,F(1,2),F(1))

def atomic(file,rec):
    p=file.with_suffix('.tmp')
    p.write_text(json.dumps(rec,sort_keys=True,separators=(',',':'))+'\n')
    p.replace(file)

def run(work):
    ident=m.initialize(work)
    out=HERE/'scan';out.mkdir(exist_ok=True)
    def save(i,box,method,ub,**kwargs):
        f=out/f'{i:04}.json'
        rec=dict(source=ident,index=i,box=m.encoded(box),method=method,upper=str(ub),accepted=ub<=m.TARGET,**kwargs)
        atomic(f,rec)
    # Under p<=.508 the thinned bound is <=.628. Above the sloped paid threshold,
    # each coefficient slab has its own maximal closed analytic strip.
    for k,l in enumerate(range(8500,8650,5)):
        lo=F(17,4)-F(l,10000)-4*m.TARGET
        rect=l,l+5,lo,F(1)
        u,h=m.analytic(rect);assert u<=m.TARGET
        save(602+k,rect,h,u)
    low=(*DOMAIN[:3],F(1,2)+4*(m.TARGET-F(313,500)))
    u,h=m.analytic(low);assert u<=m.TARGET;save(632,low,h,u)
    def geometry():
        cards=[json.loads(f.read_bytes()) for f in sorted(out.glob('*.json'))]
        wins=[r for r in cards if r['accepted']]
        regions=[m.decode(r['box']) for r in wins]
        gaps=m.missing(DOMAIN,regions)
        complete=[]
        for l in range(8500,8650):
            if not m.missing((l,l+1,*DOMAIN[2:]),regions):
                if complete and complete[-1][1]==l:complete[-1][1]=l+1
                else:complete.append([l,l+1])
        r=dict(target=str(m.TARGET),scanned=len(cards),originals_scanned=sum(x['index']<602 for x in cards),
               originals_pass=sum(x['index']<602 for x in wins),accepted_methods=Counter(x['method'] for x in wins),
               gaps=[m.encoded(g) for g in gaps],complete_coefficient_ranges=complete)
        atomic(HERE/'progress.json',r)
        return r
    jobs=[]
    for i,h in enumerate(m.leaves):
        if (out/f'{i:04}.json').is_file():continue
        b=m.decode(h['box']);u,k=m.analytic(b)
        if u<=m.TARGET:save(i,b,k,u);continue
        d,w=m.param(h);jobs.append((b[:2],d,str(w),b[2:],i))
    r=geometry();print('Initial',r['originals_scanned'],r['originals_pass'],len(jobs),flush=True)
    for j,(_,d,w,_,i) in enumerate(sorted(jobs),1):
        h=m.leaves[i];b=m.decode(h['box']);method=h['method']
        if method=='paid':method='archive'
        mat=m.matrix(b,method,d,w);u=m.price(mat,m.donor(h),h['bits'])
        save(i,b,method,u,donor=i,mode=d,width=w,bits=h['bits'])
        if j%10==0 or j==len(jobs):
            r=geometry();print('Originals',r['originals_scanned'],r['originals_pass'],'completed M',r['complete_coefficient_ranges'],'UTC',time.strftime('%T',time.gmtime()),flush=True)
    geometry()

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--work',type=Path,required=True);a=ap.parse_args()
    with (HERE/'worker.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);run(a.work)
