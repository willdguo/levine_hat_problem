from pathlib import Path
import numpy as np
from collections import deque
from functools import lru_cache
from termanalyze import d,analyze
import json,sys
steps=[(19660,4369,8738,1),(25057,1542,6168,2),(30727,120,1920,4),(6553,8738,17476,1)]
def step(g,m):
 f,l,h,k=steps[g];return (m&f)|((m&l)<<k)|((m&h)>>k)
gen=list(range(4));origin=tuple(1<<v for v in range(15));images=[origin];words=[()];which={origin:0}
for perm,word in zip(images,words):
 for g in gen:
  q=tuple(step(g,v) for v in perm)
  if q not in which:
   which[q]=len(images);images.append(q);words.append(word+(g,))
assert len(images)==20160
im=np.array(images,dtype=np.uint16).T.copy()
@lru_cache(maxsize=1024)
def codes(m):
 a=np.zeros(20160,np.uint16)
 while m:
  low=m&-m; a|=im[low.bit_length()-1];m^=low
 return a
def canonical(s):
 rows=np.sort(np.stack([codes(x) for x in s],1),axis=1)
 candidates=np.arange(20160)
 for k in range(len(s)):
  v=rows[candidates,k]
  candidates=candidates[v==v.min()]
  if len(candidates)==1:break
 perm=int(candidates[0]);return tuple(map(int,rows[perm])),perm
def transform(turns,v):
 for g in turns:v=step(g,v)
 return v
def make_move(s, t, perm_s, perm_t):
 # Follow the source's canonicalizing word and undo the target's.
 w=words[perm_s]+tuple(reversed(words[perm_t]))
 w=words[which[tuple(transform(w,1<<i) for i in range(15))]]
 order=tuple(transform(w,m) for m in s)
 used=set();ats=[]
 for m in t:
  idx=next(j for j,x in enumerate(order) if x==m and j not in used);used.add(idx);ats.append(idx)
 assert len(used)==len(s)==len(t)
 return w,sum(j<<(4*i) for i,j in enumerate(ats))
def run():
 raw=json.loads((d/'targetanalysis.json').read_text())
 orbit={}
 for i,row in enumerate(raw):
  s=tuple(row['stars']); key,perm=canonical(s)
  if key not in orbit:orbit[key]={'i':i,'s':s,'perm':perm}
 uniq_positive=len(orbit)
 # Reuse a published-terminal certificate if a new raw layout has the same unsigned orbit.
 data=[];picks={};cards={}
 for l in (Path(__file__).with_name('uniform.tsv')).read_text().splitlines():
  vals=tuple(map(int,l.split())); k,num=vals[:2];s=vals[2:]
  if sum(x.bit_count() for x in s)!=30:continue
  assert len(set(s))==len(s),('repeat',k,s)
  key,perm=canonical(s)
  if key not in orbit:
   j=len(orbit)-uniq_positive
   orbit[key]={'i':len(raw)+j,'s':s,'perm':perm};picks[len(raw)+j]=s
  t=orbit[key];w,h=make_move(s,t['s'],perm,t['perm'])
  data.append((k,num,s,t['i'],w,h));cards[k]=cards.get(k,0)+num
 assert cards=={int(k):v for k,v in json.loads((Path(__file__).with_name('indices.json')).read_text()).items()},(len(cards),sum(cards.values()))
 (d/'roster.json').write_text(json.dumps({'raw':data,'extras':picks}))
 print('chart',len(cards),'graph leaves',len(data),'uniform positive orientations',sum(cards.values()),'terminal classes',uniq_positive,'extra unsigned classes',len(picks),flush=True)
 results=[]
 for j,s in picks.items():
  row=analyze(s,{})
  if row['fails']:print('miss',j,row['fails'],flush=True)
  results.append(row)
 (d/'residualanalysis.json').write_text(json.dumps(results))
 print('remaining',sum(len(r['fails']) for r in results),'prices',sum(len(r['prices']) for r in results),'unique masks cache',codes.cache_info(),flush=True)
if __name__=='__main__':run()
