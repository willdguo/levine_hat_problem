"""Replay M05 with the disputed density ceilings relaxed to a proved bound."""
import argparse,fcntl,gzip,hashlib,json,sys
from fractions import Fraction as F
from pathlib import Path
from unittest.mock import patch

HERE=Path(__file__).resolve().parent
NEW=HERE.parent/'next_628'
sys.path.insert(0,str(NEW))
import model as m
from scan import atomic

def main(work):
    import time
    def log(*x):print(time.strftime('%T',time.gmtime()),*x,flush=True)
    identity=m.initialize(work);target=m.STAGE5
    import r27_superhigh_sampler as sup
    from r26_conditional_verify import lower_integer,upper_integer
    import numpy as np
    sup_original=sup.augment
    touched=[];delta_info={}
    def safe(system,intervals,m,n,p,q,cut,upper,lower=F(0),offset=0,*,extended=False):
        assert lower==0 and offset==0
        result=sup_original(system,intervals,m,n,p,q,cut,upper,lower,offset,extended=extended)
        # high-only gives theta*(cut-d) <= (M-d)/2. The RHS ratio
        # is nondecreasing with M since cut >= 2/3.
        assert cut>1-F(m,2) and cut>=F(2,3)
        hi=min(q,(3*n/2-1)/(2*(cut-1+n/2)))
        assert F(0)<=hi<=F(3,4)
        g,rhs,blocks,tags,(cross,limits),aux=result
        oldg,oldrhs,oldblocks,oldtags,(oldcross,oldlimits),oldaux=system
        w=oldblocks[0].shape[1]
        assert aux==oldaux+11 and all(nb.shape[1]==w+11 for nb in blocks)
        original_laws=sup.moment_rows(p,q,lower,upper)
        true_laws=sup.moment_rows(p,q,lower,hi)
        assert len(limits)-len(oldlimits)==len(original_laws)+1 and len(true_laws)==len(original_laws)
        # All other terms, especially tangent rows, stay at their original
        # prices; tangent validity does not require theta to lie on its knots.
        cc=(6,7)
        for j in cc:
            assert original_laws[j][1]==true_laws[j][1]==0
        for arr,base in zip(cross,oldcross):
            for j in cc:
                assert np.array_equal(arr[len(base)+j,w:w+10],[lower_integer(x) for x in original_laws[j][0]])
                arr[len(base)+j,w:w+10]=[lower_integer(x) for x in true_laws[j][0]]
        limits[-1]=upper_integer(min(1,4*hi**3))
        for nb,ob in zip(blocks,oldblocks):
            assert np.all(nb[len(ob),:5]==lower_integer(-4*upper))
            nb[len(ob),:5]=lower_integer(-4*hi)
        touched.append((tuple(len(x) for x in oldblocks),[len(oldlimits)+j for j in cc]+[len(limits)-1],hi))
        return g,rhs,blocks,tags,(cross,limits),aux
    dst=HERE/'receipts';dst.mkdir(exist_ok=True)
    print('Analytic 387 M05 leaves independent',flush=True)
    jobs=[(i,h,m.param(h)) for i,h in enumerate(m.leaves) if h['method']!='paid']
    for count,(i,h,(dt,w)) in enumerate(sorted(jobs,key=lambda a:(a[2][0]!=41,a[1]['box'][:2],str(a[2][1]),F(a[1]['box'][2]))),1):
        out=dst/f'{i:03d}.json'
        if out.exists():continue
        box=m.decode(h['box']);cert=m.donor(h)
        touched.clear()
        with patch.object(m,'TARGET',target),patch.object(sup,'augment',safe):
            system=m.matrix(box,h['method'],dt,w)
        assert len(touched)==1
        ids,cs,cap=touched[0];tloc=sum(any(k==j and z for k,z in part) for j,part in zip(ids,cert[2:-1]))
        used={str(j):sum(z for k,z in cert[-1] if k==j) for j in cs}
        observed=m.price(system,cert,h['bits']);passed=observed<=target
        old=F(h['upper'])
        if not tloc and not any(used.values()):assert observed==old
        rec=dict(index=i,old_upper=h['upper'],safe_upper=str(observed),safe_cap=str(cap),accepted=passed,
                 method=h['method'],mode=dt,bits=h['bits'],box=h['box'],changed_local_groups=tloc,changed_cross=used)
        atomic(out,rec)
        if count%8==0 or count==len(jobs):
            records=[json.loads(f.read_bytes()) for f in dst.glob('*.json')]
            log('checked',len(records),'passing safe',sum(h['accepted'] for h in records),
                'unaffected',sum(not h['changed_local_groups'] and not any(h['changed_cross'].values()) for h in records))
    R=[json.loads(f.read_bytes()) for f in dst.glob('*.json')];assert len(R)==215
    gaps=m.missing((8500,8650,F(1,2),F(1)),[m.decode(h['box']) for h in m.leaves if h['method']=='paid']+[m.decode(h['box']) for h in R if h['accepted']])
    result=dict(target=str(target),checked=len(R),safely_passing=sum(h['accepted'] for h in R),
                affected={str(d):[h['index'] for h in R if h['mode']==d and not h['accepted']] for d in (40,41)},
                gaps=[m.encoded(x) for x in gaps])
    atomic(HERE/'result.json',result);log(result)

if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--work',required=True,type=Path);a=ap.parse_args()
    with (NEW/'worker.lock').open('a') as f:
        fcntl.flock(f,fcntl.LOCK_EX);main(a.work)
