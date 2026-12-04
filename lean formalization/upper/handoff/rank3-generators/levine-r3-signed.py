from pathlib import Path as _Path
from os import environ as _environ
_R3SRC = _Path(__file__).resolve().parent
_R3WORK = _Path(_environ.get("LEVINE_R3_WORK", ".rank3-work")).resolve()
_R3WORK.mkdir(parents=True, exist_ok=True)

import runpy
globals().update({k:v for k,v in runpy.run_path(str(_R3SRC / 'levine-r3-exterior.py')).items() if k[0]!='_'})
layouts=json.load(open(str(_R3WORK / 'levine-r3-signed-layouts.json')))
ori=np.array([sum(((z>>i)&1)<<j for i,j in enumerate([11,9,8,7,5,4,3,2,1,0])) for z in range(1024)])
phases=[int(a)^b for a in simplex for b in [0,32767]]
Z=np.empty(32768,np.int32)
for z,o in enumerate(ori):
    for p in phases:Z[p^o]=z
def representation(stars):
    m=len(stars)
    inds=[[t for t,w in enumerate(stars) if w&(1<<j)] for j in range(15)]
    hats=np.arange(2**m);tail=bits(hats,m)
    neg=tail[:,[p[1] for p in inds]]@ (1<<np.arange(15))
    cut=(tail[:,[p[1] for p in inds]]^tail[:,[p[0] for p in inds]]) @ (1<<np.arange(15))
    return cut,neg
cache={}
exceptions={}
for t,stars in enumerate(layouts):
   cut,neg=representation(stars)
   total=np.zeros(1024,np.int32)
   for c,n in zip(cut,neg):
       if int(c) not in cache:
           scores=pop[c&(ori[:,None]^simplex)]
           cache[int(c)]= (scores.min(axis=1),scores.max(axis=1),scores.max(axis=1)-scores.min(axis=1))
       total+=cache[int(c)][2][np.arange(1024)^Z[n]]
   exceptions[t]=np.where(total>6*len(cut))[0].tolist()
pathlib.Path(str(_R3WORK / 'levine-r3-uniform-except.json')).write_text(json.dumps(exceptions))
print('cuts',len(cache),'exceptions',sum(map(len,exceptions.values())),'layouts',sum(bool(v) for v in exceptions.values()),'max',max(map(len,exceptions.values())),flush=True)
np.savez_compressed(str(_R3WORK / 'levine-r3-widths.npz'),**{str(c):np.array(data,dtype=np.int8) for c,data in cache.items()})
