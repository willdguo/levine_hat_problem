"""Freeze all changed-premise scan rows and their exact collective coverage."""
from hashlib import sha256
import json
import region as r
from pathlib import Path
H=r.HERE;rows=[];ids=set()
for f in sorted((H/'scan').glob('*.json')):
    b=f.read_bytes();h=json.loads(b);i=h['index']
    assert f.name==f'{i:04d}.json' and i not in ids and r.F(h['target'])==r.T
    assert h['accepted']==(r.F(h['upper'])<=r.T)
    ids.add(i);rows.append((sha256(b).hexdigest(),h))
assert ids==set(range(752))
analytic=r.analytic()
kept=analytic+[h for _,h in rows if h['accepted']]
gaps=r.missing(*r.DOMAIN,[r.rect(h) for h in kept])
report=dict(target=str(r.T),prior_leaves=752,accepted_old=sum(h['accepted'] for _,h in rows),ids_sha256={h['index']:d for d,h in rows},accepted=[h['index'] for _,h in rows if h['accepted']],analytic=analytic,
            gaps=[[l,r0,str(p),str(q)] for l,r0,p,q in gaps],uncovered_fraction=str(sum((b-a)*(q-p) for a,b,p,q in gaps)/r.F(125,2)))
f=H/'baseline.json';data=(json.dumps(report,sort_keys=True,separators=(',',':'))+'\n').encode();f.write_bytes(data)
print(f.name,report['accepted_old'],len(gaps),report['uncovered_fraction'],sha256(data).hexdigest())
