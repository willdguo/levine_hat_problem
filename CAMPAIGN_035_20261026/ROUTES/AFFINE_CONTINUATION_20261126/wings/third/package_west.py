"""Freeze the complete western cover after its native or auxiliary components have closed."""
from collections import Counter
from fractions import Fraction as F
from pathlib import Path
from zipfile import ZipFile
import argparse,json,re
import model as m,west_selection as ws
from package_bridge import put
OUT=m.CONT/'MILESTONE_05_BUILD/low_bands'
DOMAIN=['173/200','351/400','1/2','1']
CHILDREN=[('western_root','2a86c0cd48536b28199d89e6c16e35d2ee2587c257382ff62cc5fe5362e33db4')]
def freeze():
    defs=ws.load(preliminary=True);components=[];fixed=[];counts=Counter()
    for folder,digest in CHILDREN:
        fd=OUT/folder;data=(fd/'MANIFEST.json').read_bytes();assert m.admin.sha(data)==digest
        source=json.loads(data);assert source['pin']==m.PIN and F(source['target'])==m.T
        for path,sha in source['files'].items():assert m.admin.sha((fd/path).read_bytes())==sha
        domain=source['closed_domain'];l,r,p,q=map(F,domain);assert (l*10000).denominator==(r*10000).denominator==1
        fixed.append((folder,(int(l*10000),int(r*10000),p,q)))
        components.append(dict(name=folder,manifest=digest,domain=domain,leaves=source['leaf_count']))
        if 'counts' in source:counts.update(source['counts'])
        else:
            import gzip
            packet=json.loads(gzip.decompress((fd/'certificates.json.gz').read_bytes()))
            counts.update(v['method'] for v in packet['leaves'])
    selected,gaps=ws.select(defs,fixed)
    assert not gaps,gaps
    ids=[k for k in selected if k in defs];rows=[defs[k][0] for k in ids];counts.update(x['method'] for x in rows)
    helpers={f.stem:m.admin.sha(f.read_bytes()) for f in sorted((OUT/'rows').glob('*.py'))}
    meta=dict(pin=m.PIN,target=str(m.T),domain=DOMAIN,oracle=m.admin.sha((OUT/'western_oracle.py').read_bytes()),rows=helpers,components=components,counts=dict(counts),leaf_count=sum(counts.values()),leaves=rows)
    b=OUT/'western_certificates.zip'
    proofs={defs[k][0]['dual']:defs[k][2] for k in ids if defs[k][0].get('dual')}
    with ZipFile(b,'w') as z:
        put(z,'leaves.json',m.admin.jsonbytes(meta),True)
        for h,raw in sorted(proofs.items()):assert m.admin.sha(raw)==h;put(z,'duals/'+h+'.json.gz',raw)
    digest=m.admin.sha(b.read_bytes());f=OUT/'verify.py';s=f.read_text();s=re.sub(r"(?m)^PACKET='[^']*'$",'PACKET='+repr(digest),s);f.write_text(s)
    files=[f,b,OUT/'western_oracle.py',*(OUT/'rows').glob('*.py')]
    for name,_ in CHILDREN:
        fd=OUT/name;files.append(fd/'MANIFEST.json');files.extend(fd/k for k in json.loads((fd/'MANIFEST.json').read_bytes())['files'])
    lineage=[dict(candidate=k,source=defs[k][1],source_sha=m.admin.sha((m.CONT/defs[k][1]).read_bytes()) if (m.CONT/defs[k][1]).is_file() else None) for k in ids]
    m.admin.atomic(m.HERE/'m05-selected-sources.json',m.admin.jsonbytes(lineage))
    manifest=dict(pin=m.PIN,target=str(m.T),closed_domain=DOMAIN,leaf_count=meta['leaf_count'],counts=dict(counts),files={str(fp.relative_to(OUT)):m.admin.sha(fp.read_bytes()) for fp in sorted(files)},components=components)
    m.admin.atomic(OUT/'MANIFEST.json',m.admin.jsonbytes(manifest))
    print('FROZEN',meta['leaf_count'],counts,digest,m.admin.sha((OUT/'MANIFEST.json').read_bytes()),flush=True)
if __name__=='__main__':freeze()
