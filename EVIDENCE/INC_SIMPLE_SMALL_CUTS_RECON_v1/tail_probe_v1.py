import random, json, itertools
rng=random.Random(240914)
out=[]
for n in [7,8,9]:
 pairs=list(itertools.combinations(range(n),2))
 masks=[sum(((s>>u)^(s>>v))%2 << j for j,(u,v) in enumerate(pairs)) for s in range(1<<(n-1))]
 best=(1<<n,None,None)
 for t in range(3000):
  inds=rng.sample(range(len(pairs)),15)
  selected=sum(1<<j for j in inds)
  ws=[(m&selected).bit_count() for m in masks]
  if ws.count(0)!=1: continue
  tail=sum(w>=9 for w in ws)
  if tail<best[0]: best=(tail,[pairs[j] for j in inds],{w:ws.count(w) for w in sorted(set(ws))})
 out.append({'n':n,'best':best})
print(json.dumps(out,indent=2))
