from termanalyze import *
import sys
j=int(sys.argv[1])
def gl():
 base=tuple(1<<i for i in range(15));generators=[(19660,4369,8738,1),(25057,1542,6168,2),(30727,120,1920,4),(6553,8738,17476,1)]
 elements=[base];words=[[]];seen={base}
 for q,w in zip(elements,words):
  for g,(f,l,h,step) in enumerate(generators):
   mv=tuple((x&f)|((x&l)<<step)|((x&h)>>step) for x in q)
   if mv not in seen:seen.add(mv);elements.append(mv);words.append(w+[g])
 def table(i):
  v=np.zeros((len(elements),32),np.int32);a=np.array(elements,np.int32)
  for s in range(1,32):
   b=s&-s;v[:,s]=v[:,s^b]^a[:,i+b.bit_length()-1]
  return v
 return [table(i) for i in [0,5,10]],words
tabs,rot=gl()
def move(stars,indices):
 star=np.array(stars,np.int32);return tabs[0][indices[:,None],star&31]^tabs[1][indices[:,None],star>>5&31]^tabs[2][indices[:,None],star>>10]
basis=list(map(int,(d/'quotients.data').read_text().splitlines()[j].split()))[2:]
def section(c):return sum((c>>u&1)<<(v-1) for u,v in enumerate(v for v in range(1,16) if v&(v-1)))
def span(B):
 r=[0]
 for b in B:r+=[x^b for x in r]
 return r
B=[section(b) for b in basis]
E=np.array(sorted({int(d)^w for w in span(B) for d in qs}),dtype=int)
group=np.where(np.isin(move(B,np.arange(len(rot))),E).all(1))[0]
allr=json.loads((d/f'prices{j}.json').read_text())['leaves']
leaves=[tuple(reversed(v)) for vs in allr.values() for v in vs]
# Every layout that matches a published representative can be accepted in every
# orientation by a previously checked terminal. Find its exact star transport.
old={tuple(s):z for z,(t,s) in sigs}
lookup={tuple(sorted(s)):(s,idx) for s,idx in old.items()}
gid=np.arange(len(rot));unseen={};canon=[];links=[]
for idx,stars in enumerate(leaves):
 m=move(stars,group)
 key=min(map(tuple,np.sort(m,axis=1).tolist()))
 if key not in unseen:
  mm=move(key,gid);valid=[(p,lookup[k]) for p,arr in enumerate(np.sort(mm,axis=1)) if (k:=tuple(arr)) in lookup]
  if valid:
   turn,(t,k)=valid[0];unseen[key]=(k,tuple(t),turn)
  else:
   k=-len(canon)-1;canon.append(key);unseen[key]=(k,key,0)
 k,t,extra=unseen[key]
 if k<0:
  turn=next(g for g,arr in zip(group,m) if tuple(sorted(arr))==key)
  actual=move(stars,np.array([turn]))[0].tolist();w=rot[turn]
 else:
  turn=next(g for g,arr in zip(group,m) if tuple(sorted(arr))==key)
  actual=move(move(stars,np.array([turn]))[0],np.array([extra]))[0].tolist();w=rot[turn]+rot[extra]
 used=set();names=[]
 for a in t:
  pos=next(x for x,b in enumerate(actual) if b==a and x not in used)
  names.append(pos);used.add(pos)
 links.append(dict(stars=stars,k=int(k),turns=w,names=names))
print('chart',j,'GL stabilizer',len(group),'unreduced',len(leaves),'orbits',len(unseen),'nonterminal',len(canon),'published linked',sum(l['k']>=0 for l in links),flush=True)
json.dump(dict(leaves=links,canon=canon),open(d/f'links{j}.json','w'),separators=(',',':'))
