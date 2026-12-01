from pathlib import Path
import json,sys
from fractions import Fraction as F
HERE=Path(sys.argv[1]);sys.path.insert(0,str(HERE));import fano_geometry
T=F(201,320);prior=F(1571,2500);mark=F(628390697,10**9);cs=[]
for name in ('scan','accepted','near'):
 for f in (HERE/name).glob('*.json'):
  h=json.loads(f.read_bytes());v=h.get('upper')
  if v in ('None',None):continue
  l,r=h['l'],min(8775,h['r']);p,q=F(h['p']),F(h['q'])
  if l<r:cs.append((l,r,p,q,max(T,F(v)),f'{name}/{f.name}'))
for h in fano_geometry.regions():
 l,r=h['l'],min(8775,h['r']);p,q=F(h['p']),F(h['q'])
 if l<r:cs.append((l,r,p,q,max(T,F(h['score'])),h['source']))
cs.append((8659,8662,F(33,64),F(133,256),T,'prior Fano'))
knots=sorted({8650,8775}|{v for l,r,p,q,b,k in cs for v in (l,r)}); worst=T;tight=[];fail=0;fa=F(0);counter=set()
for l,r in zip(knots,knots[1:]):
 rows=[(p,q,ub,k) for a,b,p,q,ub,k in cs if a<=l and r<=b];ps=sorted({F(1,2),F(1),*[v for p,q,ub,k in rows for v in (p,q)]});hot=F(19,8)-F(l,20000)-2*F(313,500)
 for p,q in zip(ps,ps[1:]):
  y=max(p,min(q,hot));thin=F(313,500)+(y-F(1,2))/4;paid=F(17,16)-(F(l,10000)+y)/4
  cand=[(max(thin,T),'thin'),(max(paid,T),'paid'),*[(ub,k) for a,b,ub,k in rows if a<=p<q<=b]];z,key=min(cand)
  if z>worst:worst=z;tight=[]
  if z==worst:tight.append([l,r,str(p),str(q),key])
  if z>=mark:
   lo=max(p,F(1,2)+4*(mark-F(313,500)));hi=min(q,F(17,4)-F(l,10000)-4*mark)
   if lo<hi:fa+=(r-l)*(hi-lo);fail+=1;counter.add(key)
print('new only',worst,float(worst),'capped by previous',min(prior,worst),'worst',tight[:2],'gapfront',fail,'distinct witnesses',len(counter),'uncovered at requested',float(fa/F(125,2)))
(HERE/'owned-envelope.json').write_text(json.dumps(dict(target=str(T),old=str(prior),entries=len(cs),worst_new=str(worst),upper_with_prior=str(min(prior,worst)),worst=tight,bridge_test=str(mark),missing_area_upper=str(fa/F(125,2)),elementary_above=fail,source_keys_current_envelope=sorted(counter),diagnostic=True),indent=2)+'\n')
