from pathlib import Path as _Path
from os import environ as _environ
_R3SRC = _Path(__file__).resolve().parent
_R3WORK = _Path(_environ.get("LEVINE_R3_WORK", ".rank3-work")).resolve()
_R3WORK.mkdir(parents=True, exist_ok=True)

import runpy
globals().update({k:v for k,v in runpy.run_path(str(_R3SRC / 'levine-r3-exterior.py')).items() if k[0]!='_'})
from collections import Counter
from functools import lru_cache
path=pathlib.Path(str(_R3WORK / 'levine-r3-compact.json'))
oldrows={int(k):v for k,v in json.loads(path.read_text()).items()}
ws=sorted({tuple(w) for l in oldrows.values() for w in l},key=lambda w:sum(w))
warr=np.array(ws)
A=bits(np.arange(32768),15)
Wcache=np.load(str(_R3WORK / 'levine-r3-pricemax.npy')) if pathlib.Path(str(_R3WORK / 'levine-r3-pricemax.npy')).exists() else None
if Wcache is None:
    Wcache=np.empty((len(ws),32768),np.int32)
    for wi,w in enumerate(ws):
        raw=A@(np.array(w)@M[1:])
        Wcache[wi]=raw[np.arange(32768)[:,None]&simplex].max(axis=1)
    np.save(str(_R3WORK / 'levine-r3-pricemax.npy'),Wcache)
def roundkeep(cols,sc,asmask):
    kept=[[],[],[],[],[],[],[],[],[],[],[],[],[],[],[]]
    bad={}
    effective=[c if c< (c^asmask) else c^asmask for c in cols] if asmask else cols
    for u,w in sc:
        if not w:continue
        for c in bad:
            if c&w==c:
                break
        else:
            basis={}
            unique=set()
            for j,raw in enumerate(effective):
                if (w>>j)&1 and raw not in unique:
                    unique.add(raw)
                    x,y=raw,1<<j
                    while x:
                        bit=x.bit_length()-1
                        if bit not in basis:
                            basis[bit]=x,y
                            break
                        xx,yy=basis[bit]
                        x,y=x^xx,y^yy
                    if not x:
                        bad[y]=1
                        break
            else:
                kept[(w&-w).bit_length()-1].append((u,w))
    return kept,tuple(bad)
def visit(slots,sc):
    layout=[]
    deficient={}
    pairs=[]
    cf=np.array([w for k,w in sc],dtype=np.int32)
    def rec(once,closed,last=15,lower=0):
        if closed==32767:
            for a in deficient:
                if all((a&w).bit_count()%2==0 for w in layout):return
            # test linear independence and produce the column witness in the original coordinates
            cols=[sum(((w>>e)&1)<<i for i,w in enumerate(layout)) for e in range(15)]
            base={}
            for e,x in enumerate(cols):
                v=1<<e
                while x:
                    j=x.bit_length()-1
                    if j not in base:
                        base[j]=x,v;break
                    z,t=base[j];x^=z;v^=t
                if not x:
                    hits=np.where(pop[cf&v]%2==1)[0]
                    if len(hits):
                        deficient[v]=sc[hits[0]][0]
                        return
            pairs.append(layout[::-1])
            return
        v=((closed+1)&~closed).bit_length()-1
        for _,w in slots[v]:
            if not w&closed and (v!=last or lower<=w):
                layout.append(w)
                rec(once^w,closed|(once&w),v,w)
                layout.pop()
    rec(0,0)
    return pairs,deficient
def chart(k):
    cols=[sum((int(C[k,1<<i])>>j&1)<<i for i in range(7)) for j in range(15)]
    cuts=list(map(int,C[k]))
    direct=getpaid(Wcache[:,C[k]],warr.sum(axis=1)[:,None])
    paid=direct.any(axis=0)
    gaps=np.where(~paid)[0]
    geometry={}
    add=[]
    s=Solver(k)
    for ni in gaps:
        if paid[ni]:continue
        b=normals[ni]
        sc=[(u,w) for u,w in enumerate(cuts) if include[u,ni]]
        kept,rel=roundkeep(cols,sc,b)
        layouts,gap=visit(kept,sc)
        if not layouts:
            geometry[int(ni)]=[rel,[[u for u,w in slot] for slot in kept],list(gap.items())]
        else:
            w=s.solve(ni)
            if w is not None:
                yes=getpaid(allbounds(w,k),sum(w))
                paid|=yes
                add.append((w,yes))
            else:
                return None,(ni,len(layouts))
    chosen=[]
    need=paid.copy()
    opts=list(zip(ws,direct))+add
    while need.any():
        which=max(range(len(opts)),key=lambda ix:np.sum(opts[ix][1]&need))
        w,yes=opts[which]
        if not (yes&need).any():raise ValueError(k)
        need &= ~yes;chosen.append(w)
    geo={normals[key]:val for key,val in geometry.items() if not paid[key]}
    return {'prices':chosen,'geometry':geo},(len(chosen),len(geo))
if __name__=='__main__':
    out=pathlib.Path(str(_R3WORK / 'levine-r3-geo-rows.json'))
    rows={};failed={}
    for ix,k0 in enumerate(k for k in heavy if k not in oldrows):
        k=int(k0)
        data,status=chart(k)
        if data:rows[k]=data
        else:failed[k]=[int(x) for x in status]
        if ix%10==0:
            print(ix,k,len(rows),len(failed),status,flush=True)
            out.write_text(json.dumps(rows))
    out.write_text(json.dumps(rows))
    print('total',len(rows),'failed',len(failed),flush=True)
    pathlib.Path(str(_R3WORK / 'levine-r3-geo-failures.json')).write_text(json.dumps(failed))
