from pathlib import Path as _Path
from os import environ as _environ
_R3SRC = _Path(__file__).resolve().parent
_R3WORK = _Path(_environ.get("LEVINE_R3_WORK", ".rank3-work")).resolve()
_R3WORK.mkdir(parents=True, exist_ok=True)

import runpy
globals().update({k:v for k,v in runpy.run_path(str(_R3SRC / 'levine-r3-exterior.py')).items() if k[0]!='_'})
from collections import deque,Counter
def build():
    base=tuple(1<<i for i in range(15)); G=[(19660,4369,8738,1),(25057,1542,6168,2),(30727,120,1920,4),(6553,8738,17476,1)]
    def act(q,g):
        f,l,h,d=G[g]
        return tuple(((x&f)|((x&l)<<d)|((x&h)>>d)) for x in q)
    elements=[base]; words=[[]];seen={base:0}
    for q,word in zip(elements,words):
        for g in range(4):
            s=act(q,g)
            if s not in seen:
                seen[s]=len(elements);elements.append(s);words.append(word+[g])
    assert len(elements)==20160
    gl=np.array(elements,np.int32)
    def lut(i):
        lut=np.zeros((20160,32),np.int32)
        for s in range(1,32):
            b=s&-s;lut[:,s]=gl[:,i+b.bit_length()-1]^lut[:,s-b]
        return lut
    lo,mi,hi=[lut(i) for i in [0,5,10]]
    return lo,mi,hi,words
PST=pathlib.Path(str(_R3WORK / 'levine-r3-orbits'));PST.mkdir(exist_ok=True)
def run():
    lo,mi,hi,words=build()
    pathlib.Path(str(_R3WORK / 'levine-r3-GL-words.json')).write_text(json.dumps(words))
    total=Counter()
    for p in pathlib.Path(str(_R3WORK / 'levine-low-r3-leaves')).glob('chart-*.json'):
        k=int(p.stem.split('-')[1]);B=basis[k];table=C[k];bit=np.zeros(32768,dtype=bool);bit[table]=True
        keep=np.ones(len(words),dtype=bool)
        for t in C[k,[16,32,64]]:
            keep &= bit[lo[:,t&31]^mi[:,(t>>5)&31]^hi[:,t>>10]]
        indices=np.where(keep)[0]
        D=table # all possible stars
        lookup = lo[indices[:,None],D&31]^mi[indices[:,None],(D>>5)&31]^hi[indices[:,None],D>>10]
        data=json.loads(p.read_text());groups={};moves=[];inv={s:i for i,s in enumerate(D)}
        for stars in data:
            ss=tuple(sorted(stars))
            if ss in groups:continue
            m=lookup[:,[inv[s] for s in ss]]
            allsort=np.sort(m,axis=1)
            # resolve the canonical row first and record inverse action below
            canon=min(map(tuple,allsort.tolist()))
            m=lookup[:,[inv[s] for s in canon]]
            for a,r in zip(indices,m.tolist()):
                sr=tuple(sorted(r))
                if sr in groups:continue
                # r is transformed canonical in canonical vertex order
                # lookup inverse GL generator words, all generators involutive
                order=sorted(range(len(r)),key=lambda i:r[i])
                names=[order.index(i) for i in range(len(r))]
                groups[sr]=(canon,list(reversed(words[a])),names)
        canonical=sorted(set(g[0] for g in groups.values()))
        d={s:i for i,s in enumerate(canonical)}
        for s in data:
            g,w,ns=groups[tuple(sorted(s))]
            moves.append((d[g],w,ns))
        (PST/f'chart-{k}.json').write_text(json.dumps(dict(targets=canonical,moves=moves),separators=(',',':')))
        total['layouts']+=len(data);total['canonical']+=len(canonical)
    print(total,flush=True)
if __name__=='__main__':run()
