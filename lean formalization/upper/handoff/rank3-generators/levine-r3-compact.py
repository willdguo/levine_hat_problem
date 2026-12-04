from pathlib import Path as _Path
from os import environ as _environ
_R3SRC = _Path(__file__).resolve().parent
_R3WORK = _Path(_environ.get("LEVINE_R3_WORK", ".rank3-work")).resolve()
_R3WORK.mkdir(parents=True, exist_ok=True)

import runpy
globals().update({k:v for k,v in runpy.run_path(str(_R3SRC / 'levine-r3-exterior.py')).items() if k[0]!='_'})
cs={int(k):{tuple(w) for w in v} for k,v in json.loads(pathlib.Path(str(_R3WORK / 'levine-r3-certificates.json')).read_text()).items()}
compact={}
for k,options in cs.items():
    cands=[(w,getpaid(allbounds(w,k),sum(w))) for w in sorted(options)]
    missing=np.ones(len(normals),dtype=bool)
    chosen=[]
    while missing.any():
        w,c=max(cands,key=lambda wc:np.sum(wc[1]&missing))
        missing &= ~c
        chosen.append(w)
    compact[k]=chosen
print(len(compact),'prices',sum(map(len,compact.values())),'max',max(map(len,compact.values())),'unique',len(set(w for ws in compact.values() for w in ws)))
pathlib.Path(str(_R3WORK / 'levine-r3-compact.json')).write_text(json.dumps(compact))
