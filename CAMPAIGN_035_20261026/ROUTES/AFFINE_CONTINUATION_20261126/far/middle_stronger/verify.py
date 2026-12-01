"""Rebuild the final proof leaves independently from the pinned inputs."""
from fractions import Fraction as F
from functools import lru_cache
import argparse
import gzip
import json
import os
from pathlib import Path
import pickle
import sys
sys.dont_write_bytecode = True
import replay as run

def verify(work, partial=False):
    assert __debug__
    for key in ('OMP_NUM_THREADS','OPENBLAS_NUM_THREADS','VECLIB_MAXIMUM_THREADS'):
        os.environ[key]='1'
    sys.dont_write_bytecode=True
    sys.path.insert(0,str(run.CONT/'wings'))
    import replay_wings as sources
    exp=sources.checked_sources(work)
    sys.path.insert(0,str(exp))
    import numpy as np
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    import r26_refined_dense as refined
    ar=(exp/'r29_signed_middle_wing.json.gz').read_bytes()
    assert run.digest(ar)==run.ARCH
    archive=json.loads(gzip.decompress(ar))
    assert len(archive)==182
    native.cover.check_cover([native.cover.rectangle(k) for k in archive],run.T,8900,9120)
    dat=(work/'profiles.pkl').read_bytes()
    assert run.digest(dat)==run.CACHE
    profiles=pickle.loads(dat)
    @lru_cache(maxsize=3)
    def context(l,r,mode,width):
        return refined.prepare(*profiles,F(l,10000),F(r,10000),width,mode)
    receipts=(run.HERE/'receipts.jsonl').read_bytes()
    accepted={key:[] for key in archive}
    for line in receipts.splitlines():
        item=json.loads(line)
        assert item['target']==str(run.T) and item['key'] in archive
        if item['kind'] not in {'paid','thin','native','fresh'}:continue
        key=item['key'];l,r,lo,hi=native.cover.rectangle(key)
        p,q=F(item['p']),F(item['q'])
        assert lo<=p<q<=hi and F(item['upper'])<=run.T
        accepted[key].append((p,q,item))
    used=[];gaps=[]
    for key in sorted(archive,key=lambda k:(native.cover.rectangle(k)[:2],str(archive[k][0]),native.cover.rectangle(k)[2:])):
        l,r,lo,hi=native.cover.rectangle(key);m,n=F(l,10000),F(r,10000)
        cursor=lo
        while cursor<hi:
            choices=[v for v in accepted[key] if v[0]<=cursor<v[1]]
            if not choices:
                ahead=[a for a,b,_ in accepted[key] if a>cursor]
                jump=min(ahead,default=hi)
                gaps.append([key,str(cursor),str(jump)])
                cursor=jump
                continue
            p,q,item=max(choices,key=lambda v:v[1]);cursor=q
            kind=item['kind']
            if kind=='paid': upper=max(F(5,8),F(17,16)-(m+p)/4)
            elif kind=='thin':upper=max(F(5,8),F(313,500)+(q-F(1,2))/4)
            else:
                (mode,width),node=archive[key]
                mat=refined.matrix(refined.rows_at(context(l,r,mode,F(width)),profiles[2],m,n,p,q,run.T),m,n,p,q,run.T)
                if kind=='native':cert=node[1]
                else:
                    g,rhs,blocks,*rest=mat
                    new=[]
                    for old in blocks:
                        row=np.zeros((1,old.shape[1]),dtype=np.int64)
                        for k in range(5):
                            row[0,k]=base.lower_integer(min(k*z+(4-k)*(1-z)/2-F(5,2) for z in (m,n)))
                            row[0,15+k]=-base.COEFFICIENT
                        new.append(np.vstack((old,row)))
                    mat=(g,rhs,new,*rest)
                    data=(run.HERE/item['dual']).read_bytes()
                    assert run.digest(data)==item['sha256']
                    cert=json.loads(gzip.decompress(data))
                upper=base.certify(mat,cert)
            assert upper==F(item['upper']) and upper<=run.T, (item,upper)
            used.append(item)
    assert partial or not gaps,gaps
    summ=dict(pin=run.PIN,target=str(run.T),archive_sha256=run.ARCH,profiles_sha256=run.CACHE,
              receipts_sha256=run.digest(receipts),sources={name:run.digest((run.HERE/name).read_bytes()) for name in ['replay.py','verify.py','PROOF.md']},
              gaps=gaps,original_rectangles=182,leaf_count=len(used),counts={k:sum(v['kind']==k for v in used) for k in ('paid','thin','native','fresh')},
              maximum_upper=str(max(F(v['upper']) for v in used)),leaves=used)
    run.dump(run.HERE/('base-verified.json' if partial else 'verified.json'),run.js(summ))
    print('verified',len(archive),len(used),summ['counts'],summ['maximum_upper'])
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--work',required=True,type=Path);ap.add_argument('--partial',action='store_true');args=ap.parse_args();verify(args.work,args.partial)
