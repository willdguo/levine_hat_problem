"""Compute candidate whole-ticket relabelings for a fixed book diagram.

The output names an actual original ticket in every orbit. Its ceiling is
minimal in that orbit and breaks ties in favour of existing kernel checks.
"""
import argparse
from functools import lru_cache
from pathlib import Path
import gzip
import json
import re
from ledger import cells
from replay import current, source
from assemble import checked_batches
from symmetry import automorphisms

def checked_ranges(j,total):
    known=bytearray(total)
    for name,module in checked_batches.items():
        if not name.startswith(f'batch{j:04}_') or not current(module):
            continue
        match=re.search(r'theorem '+name+r'\s*:\s*Projected\.batch\s+\d+\s+\d+\s+\S+\s+\S+\s+(\d+)\s+(\d+)\s+(\d+)\s*=',source(module).read_text())
        if not match:
            continue
        step,start,count=map(int,match.groups())
        for idx in range(step*start,step*(start+count)):
            known[idx%total]=1
    return known

def inverse(p):
    result=[0]*len(p)
    for i,j in enumerate(p):
        result[j]=i
    return tuple(result)

def save(record,path):
    with gzip.open(path,'wt',encoding='utf8',compresslevel=3) as output:
        json.dump(record,output,separators=(',',':'))

def load(path):
    with gzip.open(path,'rt',encoding='utf8') as input_file:
        return json.load(input_file)

def compute(j):
    n,rows=cells(j)
    # The physical lemma uses a change of hat names with no global flip.
    group=[(h,s,f,q)for h,s,f,mul,q in automorphisms(j)if mul==1]
    known=checked_ranges(j,len(rows))
    print('row',j,'input tickets',len(rows),'already checked',sum(known),'core symmetries',len(group),flush=True)
    lookup={(h,s,f):a for a,(h,s,f,_)in enumerate(group)}
    symmetries=[]
    for h,s,flip,_ in group:
        directions=tuple((s[u],bool(flip>>u&1))for u in range(8))
        lifted=h+tuple(range(n,16))
        symmetries.append((directions,lifted))
    byKey={}
    targets=[]
    moves=[]
    movesLookup={}
    def number_move(core,hats):
        key=(core,hats)
        if key not in movesLookup:
            movesLookup[key]=len(moves)
            moves.append(key)
        return movesLookup[key]
    for idx,(ts,p,c) in enumerate(rows):
        shortest=None
        for action,(perm,hats) in enumerate(symmetries):
            raw=sorted((perm[u][0],hats[b],hats[a])if perm[u][1]else(perm[u][0],hats[a],hats[b])for u,a,b in ts)
            names={}
            for _,a,b in raw:
                for v in (a,b):
                    if v>=n and v not in names:
                        names[v]=n+len(names)
            key=tuple((u,names.get(a,a),names.get(b,b))for u,a,b in raw)
            if shortest is None or key<shortest:
                shortest=key
                best=action
                fresh=names
        key=(shortest,p)
        h=list(group[best][0])+[-1]*(16-n)
        for a,b in fresh.items():
            h[a]=b
        free=iter(sorted(set(range(16))-set(h)))
        for a in range(n,16):
            if h[a]==-1:
                h[a]=next(free)
        move=number_move(best,tuple(h))
        priority=(c,not known[idx],idx)
        if key not in byKey:
            orbit=len(byKey)
            byKey[key]=[priority,idx,move,orbit]
        else:
            saved=byKey[key]
            orbit=saved[3]
            if priority<saved[0]:
                saved[0:3]=priority,idx,move
        targets.append((orbit,move))
    print('row',j,'orbits',len(byKey),'already checked representatives',sum(known[s[1]]for s in byKey.values()),flush=True)
    reps=[None]*len(byKey)
    for _,idx,move,orbit in byKey.values():
        reps[orbit]=(idx,move,bool(known[idx]))
    @lru_cache(maxsize=None)
    def relative(a,b):
        i,hs=moves[a];k,ht=moves[b]
        _,s,f,_=group[i];_,t,e,_=group[k]
        invt=inverse(t);invh=inverse(ht)
        hats=tuple(invh[v]for v in hs)
        slots=tuple(invt[v]for v in s)
        signs=sum((bool(f>>u&1)^bool(e>>slots[u]&1))<<u for u in range(8))
        core=lookup[(hats[:n],slots,signs)]
        return core,hats
    full=[]
    offsets={}
    claims=[]
    for orbit,move in targets:
        key=relative(move,reps[orbit][1])
        if key not in offsets:
            offsets[key]=len(full)
            full.append(key)
        claims.append((orbit,offsets[key]))
    print('row',j,'full relabelings',len(full),'unchecked units',sum(not entry[2] for entry in reps),flush=True)
    return dict(row=j,n=n,original=len(rows),group=group,moves=full,
                representatives=[(idx,checked)for idx,_,checked in reps],claims=claims)

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('rows',type=int,nargs='+')
    parser.add_argument('--cache',type=Path)
    args=parser.parse_args()
    for j in args.rows:
        record=compute(j)
        if args.cache:
            args.cache.mkdir(parents=True,exist_ok=True)
            save(record,args.cache/f'row{j:04}.json.gz')
