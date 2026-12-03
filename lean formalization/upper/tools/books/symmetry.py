"""Find candidate symmetries of a book's 32 score frequencies and eight Walsh signs.

Only permutations with their coefficient and sign equalities checked by Lean can
be used to transfer a numerical price.
"""
from itertools import product,permutations
from collections import defaultdict,Counter
from functools import lru_cache
from pathlib import Path
import json,re,sys
from assemble import base
from ledger import cells
catalogue=list(map(lambda x:int(x,16),re.findall(r'0x[0-9a-f]+',(base/'BookPairCatalogue.lean').read_text())))
def raw(j):
    word=catalogue[j//16]>>(250*(j%16))
    n=(word%16)+1
    axis=(word>>4)%4
    hats=[[0]*32 for _ in range(n)]
    slot=[[0,2,4,6,8,10,12,14],[0,1,4,5,8,9,12,13],[0,3,4,7,8,11,12,15]][axis]
    sign=lambda r,v:-1 if (r&v).bit_count()%2 else 1
    phases=[]
    for i in range(32):
        l=i%16;r=l if i<16 else l^(axis+1)
        phases.append(sum(1<<u for u,v in enumerate(slot) if sign(l,v)*(1 if l==r else -1)==-1))
        for off,state in [(6,l),(128,r)]:
            h=lambda t:(word>>(off+5*t))%32%n
            for t in range(7):
                d=((t+1)&1)+2*((t+1)&6);wt=(word>>(off+80+6*t))%64
                for v in [0,1]:
                    c=wt*sign(state,d^(6 if v else 0))
                    hats[h(1-v)][i]+=c
                    hats[h(2*(t+1)+v)][i]-=c
    return hats,phases

@lru_cache(maxsize=None)
def slotperms():
    out=set()
    for a,b,c in permutations(range(1,8),3):
        if c==a^b:continue
        for shift in range(8):
            out.add(tuple(shift^(a if i&1 else 0)^(b if i&2 else 0)^(c if i&4 else 0)for i in range(8)))
    assert len(out)==1344
    return sorted(out)

def automorphisms(j):
    hats,phase=raw(j);N=len(hats);pats=sorted(set(phase));assert len(pats)==16
    classes=[[i for i,b in enumerate(phase)if b==p]for p in pats]
    sig=[tuple(tuple(sorted((row[a],row[b])))for a,b in classes)for row in hats]
    lookup=defaultdict(list)
    for v,line in enumerate(sig):lookup[line].append(v)
    result=[];seen=set()
    for slot in slotperms():
        child={p:sum(((p>>v)&1)<<slot[v] for v in range(8))for p in pats}
        for flip in pats:
            ix=[pats.index(child[p^flip]) for p in pats]
            for mul in [1,-1]:
                # Reorder the target pair signatures to source slot names.
                by=defaultdict(list)
                for v,row in enumerate(sig):
                    key=tuple(row[i]for i in ix)if mul==1 else tuple((-row[i][1],-row[i][0])for i in ix)
                    by[key].append(v)
                if len(by)!=len(lookup) or any(len(by[k])!=len(v)for k,v in lookup.items()):continue
                ordered=list(lookup)
                for ca in product(*(permutations(by[k])for k in ordered)):
                    p=[0]*N
                    for k,vals in zip(ordered,ca):
                        for x,y in zip(lookup[k],vals):p[x]=y
                    state=[None]*32
                    for group,t in enumerate(ix):
                        a,b=classes[group];u,v=classes[t]
                        if not all(hats[z][a]==mul*hats[p[z]][u] and hats[z][b]==mul*hats[p[z]][v] for z in range(N)):
                            u,v=v,u
                            if not all(hats[z][a]==mul*hats[p[z]][u] and hats[z][b]==mul*hats[p[z]][v] for z in range(N)):break
                        state[a],state[b]=u,v
                    if None in state:continue
                    which=(tuple(p),slot,flip,mul)
                    if which in seen:continue
                    seen.add(which);result.append((tuple(p),slot,flip,mul,tuple(state)))
    return result

def transferred(ts,auto,n):
    hats,slots,flip,mul,_=auto
    transformed=[]
    for u,a,b in ts:
        a=hats[a]if a<n else a;b=hats[b]if b<n else b
        if (mul==-1)^bool((flip>>u)&1):a,b=b,a
        transformed.append((slots[u],a,b))
    transformed.sort()
    # Fresh hat names carry no information. Number each fresh hat on first use.
    names={}
    def new(v):
        if v<n:return v
        if v not in names:names[v]=n+len(names)
        return names[v]
    return tuple((u,new(a),new(b))for u,a,b in transformed)

if __name__=='__main__':
    for j in map(int,sys.argv[1:]):
        autos=automorphisms(j);n,tickets=cells(j)
        print('row',j,'automorphisms',len(autos), 'uncomplemented',sum(m==1 for _,_,_,m,_ in autos),flush=True)
        sample=tickets[:min(7500,len(tickets))]
        same=set((transferred(ts,(tuple(range(n)),tuple(range(8)),0,1,()),n),p)for ts,p,c in sample)
        keys=set((min(transferred(ts,a,n)for a in autos),p) for ts,p,c in sample)
        print('original unique',len(same),'orbit representatives',len(keys),'among',len(sample),flush=True)
