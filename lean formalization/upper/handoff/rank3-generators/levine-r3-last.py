from pathlib import Path as _Path
from os import environ as _environ
_R3SRC = _Path(__file__).resolve().parent
_R3WORK = _Path(_environ.get("LEVINE_R3_WORK", ".rank3-work")).resolve()
_R3WORK.mkdir(parents=True, exist_ok=True)

import runpy
globals().update({k:v for k,v in runpy.run_path(str(_R3SRC / 'levine-r3-geometry.py')).items() if k[0]!='_'})
from collections import Counter
def layers(k):
    cols=[sum((int(C[k,1<<i])>>j&1)<<i for i in range(7)) for j in range(15)]
    cuts=list(map(int,C[k]))
    direct=getpaid(Wcache[:,C[k]],warr.sum(axis=1)[:,None])
    paid=direct.any(axis=0); gaps=np.where(~paid)[0]; geo={}; adds=[]; s=Solver(k)
    for ni in gaps:
        if paid[ni]:continue
        b=normals[ni];sc=[(u,w) for u,w in enumerate(cuts) if include[u,ni]]
        kept,rel=roundkeep(cols,sc,b)
        pairs,gap=visit(kept,sc)
        if pairs:
            w=s.solve(ni)
            if w is not None:
                yes=getpaid(allbounds(w,k),sum(w));paid|=yes;adds.append((w,yes));continue
        geo[int(ni)]=[rel,[[u for u,w in slot] for slot in kept],list(gap.items()),pairs]
    need=paid.copy();opts=list(zip(ws,direct))+adds;chosen=[]
    while need.any():
        which=max(range(len(opts)),key=lambda ix:np.sum(opts[ix][1]&need));w,yes=opts[which]
        if not (yes&need).any():raise ValueError(k)
        need&=~yes;chosen.append(w)
    geo={normals[k]:val for k,val in geo.items() if not paid[k]}
    return dict(prices=chosen,geometry=geo)
if __name__=='__main__':
    fails=list(map(int,json.load(open(str(_R3WORK / 'levine-r3-geo-failures.json')))))
    rows={};layouts=set()
    for ix,k in enumerate(fails):
        rows[k]=layers(k)
        for v in rows[k]['geometry'].values():
            for g in v[-1]:layouts.add(tuple(g))
        if ix%5==0:print(ix,k,len(layouts),flush=True)
    pathlib.Path(str(_R3WORK / 'levine-r3-last-rows.json')).write_text(json.dumps(rows))
    pathlib.Path(str(_R3WORK / 'levine-r3-signed-layouts.json')).write_text(json.dumps(sorted(layouts)))
    print('done',len(layouts),Counter(map(len,layouts)),flush=True)
