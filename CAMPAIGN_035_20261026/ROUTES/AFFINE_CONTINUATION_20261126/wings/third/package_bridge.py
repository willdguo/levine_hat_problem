"""Freeze a stand-alone verify(experiments, profiles) module for the western bridge band."""
from collections import Counter
from fractions import Fraction as F
from hashlib import sha256
import gzip,json,re,shutil
from pathlib import Path
from zipfile import ZipFile,ZipInfo,ZIP_STORED,ZIP_DEFLATED
HERE=Path(__file__).resolve().parent;ROOT=HERE.parents[1];SRC=HERE/'bridge';OUT=ROOT/'bridge_upper_628391/low_bands';HIGH=ROOT/'bridge_upper_628391/high_bands/rows'
sha=lambda b:sha256(b).hexdigest()
js=lambda x:(json.dumps(x,sort_keys=True,separators=(',',':'))+'\n').encode()

def put(z,name,data,compressed=False):
    inf=ZipInfo(name,(1980,1,1,0,0,0));inf.external_attr=0o644<<16;inf.compress_type=ZIP_DEFLATED if compressed else ZIP_STORED;z.writestr(inf,data)

def main():
    verified=(SRC/'verified.json').read_bytes();v=json.loads(verified);assert v['complete'] and sha(verified)=='be3af40cba4e160c46f2f490d3b98cc72fb802374422041b29ccfa40d87e39f4';family=(SRC/'optional-families.json').read_bytes();d=json.loads(family);assert d['verified_sha']==sha(verified);options={x['receipt']:x for x in d['rows']};used=set();records=[];duals=set()
    methods={'marked_tail':'tail_rows','raw_mark':'raw_rows','common_budget':'budget_rows','pair_charge':'kernel_pair_charge','unsigned_pay':'unsigned_pay','orientation':'oriented_rows'}
    for h in v['leaves']:
        k=h.get('portable_method',h['method']);rect={name:h[name] for name in ('l','r','p','q')};rect.update(method=k,upper=h.get('portable_upper',h['upper']),premise=h.get('premise',str(F(628391,10**6))))
        if 'key' in h:rect.update(key=h['key'],mode=h['mode'],width=h['width'])
        if 'portable_dual' in h:
            dg=h['portable_dual'];rect['denominator']=h['denominator']
            if h['sha256'] in options:
                o=options[h['sha256']];dg=o['dual'];rect['upper']=o['upper'];used.update(o['active']);rect['method']='extra' if o['active'] else 'density';rect['families']=o['active']
            f=SRC/'proof-duals'/(dg+'.json.gz');assert sha(f.read_bytes())==dg;duals.add(dg);rect['dual']=dg
        assert max(F(rect['upper']),F(rect['premise']))<=F(628391,1000000);records.append(rect)
    (OUT/'rows').mkdir(parents=True,exist_ok=True)
    names={'rich_core','matched_rows','count_rows','density_rows','lex_rows'}|{methods[k] for k in used}
    hs={}
    for name in sorted(names):
        f=OUT/'rows'/(name+'.py');shutil.copyfile(HIGH/(name+'.py'),f);hs[name]=sha(f.read_bytes())
    meta=dict(pin='51b697fce5d26401c8dc0ab347434a75cc94a484',target=str(F(628391,10**6)),verified=sha(verified),families=sha(family),helpers=hs,leaves=records)
    packet=OUT/'certificates.zip'
    with ZipFile(packet,'w') as z:
        put(z,'leaves.json',js(meta),True)
        for dg in sorted(duals):put(z,'duals/'+dg+'.json.gz',(SRC/'proof-duals'/(dg+'.json.gz')).read_bytes())
    digest=sha(packet.read_bytes());vfile=OUT/'verify.py';s=vfile.read_text();s=re.sub(r"(?m)^PACKET='[^']*'$",'PACKET='+repr(digest),s);vfile.write_text(s)
    files={str(f.relative_to(OUT)):sha(f.read_bytes()) for f in sorted([vfile,packet,*[(OUT/'rows'/(k+'.py')) for k in names]])}
    manifest=dict(pin=meta['pin'],target=meta['target'],ceiling=meta['target'],domain=['173/200','351/400','1/2','1'],entry='verify.py',call='verify(experiments,profiles)',source_replay=sha(verified),selected_count=len(records),archive_sha='65e41ca37aff6b8bb42c07a7f685a7c2f91fd0faad8b0e1cc611c47d62b435a0',files=files,custom_duals=len(duals),methods=Counter(h['method'] for h in records),positive_optional_families=d['active_counts'])
    (OUT/'MANIFEST.json').write_bytes(js(manifest));print(len(records),len(duals),sorted(names),digest,sha((OUT/'MANIFEST.json').read_bytes()),flush=True)
if __name__=='__main__':main()
