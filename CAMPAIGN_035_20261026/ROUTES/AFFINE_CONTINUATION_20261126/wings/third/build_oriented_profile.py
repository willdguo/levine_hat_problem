"""Rebuild the sharpened local support banks and test endpoint comparisons."""
import argparse,fcntl,gzip,hashlib,json,pickle,sys,time
from fractions import Fraction as F
from functools import lru_cache
from pathlib import Path
from unittest.mock import patch
import model as m
import oriented_line_planes as orl


def build(work,baseline_path,output):
    m.initialize(work)
    import r27_sparse_marked_line as marked
    import r29_flat_fixed_difference as fixed
    if baseline_path:
        data=baseline_path.read_bytes();assert m.admin.sha(data)=='170567331a989d98b271dd914e96175ace13c25e0e79b3c247cb2cfde803539a'
        before=pickle.loads(data)
    else:before=fixed.Profiles(source=marked.Profiles())
    types=lru_cache(maxsize=1)(marked.types_and_charts)
    print('begin',time.strftime('%H:%M:%S'),flush=True)
    with patch.object(marked,'types_and_charts',types),patch.object(marked.transfer,'_profiles',lambda:before.source.old),patch.object(marked.matches,'profiles',lambda _data:before.source.pack),patch.object(marked,'local_planes',orl.local_planes):
        after=fixed.Profiles(source=marked.Profiles())
    raw=pickle.dumps(after);output.parent.mkdir(parents=True,exist_ok=True);tmp=output.with_suffix('.tmp');tmp.write_bytes(raw);tmp.replace(output)
    def compare(m0,n0,a,b,u,v):
        old=before.bounds(m0,n0,a,b,u,v);old.update({(j,F(1),t):x for (j,t),x in before.source.bounds(m0,n0,a,b,u,v)[17].items()})
        new=after.bounds(m0,n0,a,b,u,v);new.update({(j,F(1),t):x for (j,t),x in after.source.bounds(m0,n0,a,b,u,v)[17].items()})
        assert set(old)==set(new);dx={str(k):str(new[k]-old[k]) for k in old};assert all(F(z)>=0 for z in dx.values());return dx
    tests=[]
    for m0,n0 in ((8650,8700),(8725,8750)):
        for a,b in ((0,18000),(18000,24000),(30000,45000),(60000,80000)):
            for u,v in ((0,b//2),(b//2,b)):
                d=compare(55*m0,55*n0,a,b,u,v);tests.append(dict(coefficient=[m0,n0],A=[a,b],U=[u,v],increases=d))
    report=dict(pin=m.PIN,source=m.admin.sha(Path(orl.__file__).read_bytes()),fixed_cache=m.admin.sha(raw),bytes=len(raw),samples=tests,
                total_strict=sum(F(v)>0 for z in tests for v in z['increases'].values()),largest=str(max(F(v) for z in tests for v in z['increases'].values())))
    m.admin.atomic(m.HERE/'oriented-profile-result.json',m.admin.jsonbytes(report));print('Built',len(raw),report['fixed_cache'],report['total_strict'],report['largest'],flush=True)

if __name__=='__main__':
    assert __debug__;ap=argparse.ArgumentParser();ap.add_argument('--work',type=Path,required=True);ap.add_argument('--baseline',type=Path);ap.add_argument('--output',type=Path,required=True);o=ap.parse_args()
    with (m.HERE/'worker.lock').open('a') as lock:fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);build(o.work,o.baseline,o.output)
