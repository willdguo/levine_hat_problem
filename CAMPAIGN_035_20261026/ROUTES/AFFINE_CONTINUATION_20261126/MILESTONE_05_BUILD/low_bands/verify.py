"""Rebuild and price the selected western sampler box witnesses and verify their closed union."""
from collections import Counter
from fractions import Fraction as F
from hashlib import sha256
from pathlib import Path
from zipfile import ZipFile
import importlib.util,json,sys

HERE=Path(__file__).resolve().parent
PIN='51b697fce5d26401c8dc0ab347434a75cc94a484'
TARGET=F(201,320)
PACKET='0561622f3d2a805b32da7557bb77f6f938073ec9205ccd092076c2e284fd9302'
DOMAIN=['173/200','351/400','1/2','1']

def read(path,digest):
    data=path.read_bytes()
    assert sha256(data).hexdigest()==digest,path
    return data

def load(name,file):
    spec=importlib.util.spec_from_file_location(name,file);module=importlib.util.module_from_spec(spec);spec.loader.exec_module(module);return module

def verify(experiments,profiles):
    if not __debug__:raise RuntimeError('The exact western verifier requires assertions.')
    sys.dont_write_bytecode=True
    path=HERE/'western_certificates.zip';read(path,PACKET)
    with ZipFile(path) as zipfile:
        meta=json.loads(zipfile.read('leaves.json'));assert meta['pin']==PIN and F(meta['target'])==TARGET and meta['domain']==DOMAIN
        read(HERE/'western_oracle.py',meta['oracle'])
        oracle=load('western_native_oracle',HERE/'western_oracle.py')
        price,cover=oracle.create(experiments,profiles,meta['rows'])
        records=meta['leaves'];native_digests={h['dual'] for h in records if 'dual' in h}
        names=zipfile.namelist();assert len(set(names))==len(names) and set(names)=={'leaves.json'}|{'duals/'+v+'.json.gz' for v in native_digests}
        values=[];counts=Counter();boxes=[]
        for h in sorted(records,key=lambda h:(h['l'],h['r'],h.get('mode',0),F(h.get('width',1)),F(h['p']))):
            upper=price(h,zipfile.read('duals/'+h['dual']+'.json.gz') if 'dual' in h else None)
            assert upper==F(h['upper'])<=TARGET,(h,upper)
            boxes.append((h['l'],h['r'],F(h['p']),F(h['q'])));values.append(upper);counts[h['method']]+=1
        for group in meta['components']:
            name=group['name'];assert name in ('western_root','western_root_second','western_fano')
            fd=HERE/name;manifest=json.loads(read(fd/'MANIFEST.json',group['manifest']))
            assert F(manifest['target'])==TARGET
            for member,digest in manifest['files'].items():
                fp=(fd/member).resolve();assert fd.resolve() in fp.parents;read(fp,digest)
            module=load('western_nested_'+name,fd/'verify.py');out=module.verify(experiments,profiles)
            assert out['pin']==PIN and F(out['target'])==TARGET
            assert out['closed_domain']==group['domain']
            assert out['leaf_count']==group['leaves']==sum(out['counts'].values())
            upper=F(out['max_upper']);assert upper<=TARGET;values.append(upper)
            a,b,p,q=map(F,out['closed_domain']);l,r=a*10000,b*10000
            assert l.denominator==r.denominator==1 and 8650<=l<r<=8775 and F(1,2)<=p<q<=1
            boxes.append((int(l),int(r),p,q));counts.update(out['counts'])
        cover.check_cover(boxes,TARGET,8650,8775,allow_overlaps=True)
        assert sum(counts.values())==meta['leaf_count'] and dict(counts)==meta['counts']
        return dict(pin=PIN,target=str(TARGET),max_upper=str(max(values)),domain=DOMAIN[:2],closed_domain=DOMAIN,leaf_count=sum(counts.values()),counts=dict(counts))
