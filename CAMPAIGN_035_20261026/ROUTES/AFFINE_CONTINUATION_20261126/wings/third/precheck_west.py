"""Warm proof audit against the portable native builder; never treats a partial cover as complete."""
from collections import Counter
from fractions import Fraction as F
from pathlib import Path
from hashlib import sha256
import argparse,fcntl,importlib.util,json,pickle,sys
import model as m,west_selection as ws
OUT=m.CONT/'MILESTONE_05_BUILD/low_bands'
CACHE=m.HERE/'m05-precheck'
CACHE.mkdir(exist_ok=True)
def perform(work,direct=False,preliminary=False):
    assert __debug__
    exp=m.admin.verified_experiments(work);sys.path.insert(0,str(exp));b=(work/'profiles.pkl').read_bytes();assert m.admin.sha(b)==m.PROFILE
    f=OUT/'western_oracle.py';sp=importlib.util.spec_from_file_location('western_checker',f);mod=importlib.util.module_from_spec(sp);sp.loader.exec_module(mod)
    hashes={x.stem:m.admin.sha(x.read_bytes()) for x in sorted((OUT/'rows').glob('*.py'))}
    price,cover=mod.create(exp,pickle.loads(b),hashes);identity=m.admin.sha(m.admin.jsonbytes(dict(rows=hashes,oracle=m.admin.sha(f.read_bytes()),source=m.PIN,profile=m.PROFILE)))
    defs=ws.load(preliminary=preliminary)
    fixed=[('western_root',ws.ROOT_BLOCK)]
    keys,_=ws.select(defs,fixed);keys=[key for key in keys if key in defs]
    if direct:keys=[key for key,(h,_,_) in defs.items() if h.get('direct_box')]
    for j,k in enumerate(sorted(keys,key=lambda k:(defs[k][0]['l'],defs[k][0]['r'],defs[k][0].get('mode',0),F(defs[k][0]['p'])))):
        h,source,raw=defs[k];fp=CACHE/(k+'.json');fact=dict(identity=identity,candidate=k,upper=h['upper'],passed=True)
        if fp.exists() and json.loads(fp.read_bytes())==fact:continue
        u=price(h,raw);assert u==F(h['upper'])<=m.T,(h,u)
        m.admin.atomic(fp,m.admin.jsonbytes(fact))
        if (1+j)%25==0:print('REPLAY',j+1,'/',len(keys),flush=True)
    print('PARTIAL NATIVE REPLAY',len(keys),identity,flush=True)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--work',type=Path,required=True);p.add_argument('--direct',action='store_true');p.add_argument('--preliminary',action='store_true');o=p.parse_args()
    with (CACHE/'proof.lock').open('a') as f:fcntl.flock(f,fcntl.LOCK_EX|fcntl.LOCK_NB);perform(o.work,o.direct,o.preliminary)
