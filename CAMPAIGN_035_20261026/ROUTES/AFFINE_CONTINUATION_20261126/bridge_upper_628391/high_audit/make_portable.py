"""Freeze the selected high-band proof, without rerunning discovery or retaining search inputs."""
from fractions import Fraction as F
from hashlib import sha256
import gzip
import json
from pathlib import Path
from zipfile import ZipFile,ZIP_STORED,ZIP_DEFLATED,ZipInfo
import re

HERE=Path(__file__).resolve().parent
ROUTE=HERE.parents[1]
DEST=HERE.parent/'high_bands'
OLD=ROUTE/'MILESTONE_02_DRAFT/replay/upper_bands'
BR=ROUTE/'far/third_upper_delegated/bridge'
def sha(bytes_):return sha256(bytes_).hexdigest()
def raw(x):return (json.dumps(x,sort_keys=True,separators=(',',':'))+'\n').encode()
def checked(path,h):
    b=path.read_bytes();assert sha(b)==h,path;return b

def main():
    selected_sha='8b1112647cc3283b8825d3eb9a93ebe0b423023ae91468c7084a220e6073810a'
    packet=json.loads(checked(BR/'selected.json',selected_sha))
    pins=json.loads((BR.parent/'inputs.json').read_bytes());ident=packet['identity']
    assert ident==pins['ident'] and ident['target']==str(F(201,320))
    assert F(packet['target'])==F(44219039481705,70368744177664)
    assert F(packet['pricing_premise'])==F(201,320)
    core=checked(OLD/'verify.py',ident['builder']).decode()
    first=core.index('def _rich_system(');end=core.index('def verify(',first)
    core=core[first:end].rstrip()
    old='def _rich_system(system, mode, m, n, p, q, base, np):'
    new='def rich_system(system, mode, m, n, p, q, base, np, matched_rows, count_rows, lex_rows, target):'
    assert core.count(old)==1 and core.count('TARGET')==1
    core=core.replace(old,new).replace('TARGET','target')
    dest=DEST/'rows'
    (dest/'rich_core.py').write_text('"""The sealed milestone-02 rich system, with explicit helper and score arguments."""\nfrom fractions import Fraction\n\n\n'+core+'\n')
    rowpaths={name[:-3]:(OLD/name,h) for name,h in ident['old_helper_hashes'].items()}
    for name in ('raw_rows','tail_rows','budget_rows'):
        rowpaths[name]=(ROUTE/'wings/stronger/rich'/(name+'.py'),pins['extended'][name])
    rowpaths['kernel_pair_charge']=(ROUTE/'wings/third/kernel_pair_charge.py',pins['pair'])
    rowpaths['unsigned_pay']=(ROUTE/'matched/third/experimental/unsigned_pay.py',pins['orientation']['unsigned_pay'])
    rowpaths['oriented_rows']=(ROUTE/'wings/third/oriented_rows.py',pins['orientation']['oriented_rows'])
    rowpaths['joint_oriented_rows']=(ROUTE/'far/middle_third/oriented_rows.py','b48f4ea8057d3f893fbcdccedfe1c126ba8bb015557d3289d539f7f4f1f5cb57')
    for name,(p,h) in rowpaths.items():(dest/(name+'.py')).write_bytes(checked(p,h))
    helpers={p.stem:sha(p.read_bytes()) for p in dest.glob('*.py')}
    assert len(helpers)==12
    archive_path=OLD/'certificates.zip'
    assert sha(archive_path.read_bytes())==ident['bundle']
    duals={}; rows=[]
    with ZipFile(archive_path) as oldzip:
        old=json.loads(oldzip.read('leaves.json'));assert old['selection_sha256']==ident['selection']
        for v in packet['leaves']:
            original=old['leaves'][v['index']]
            h={k:v[k] for k in ('index','key','l','r','p','q','method','mode','width','denominator','upper','receipt_sha256','source')}
            assert h['key']==original['key']
            orig_mode=original.get('mode',None)
            orig_width=original.get('width',None)
            h['source_box']=[original[k] for k in ('l','r','p','q')]
            h['source_mode']=[orig_mode,orig_width] if orig_mode is not None else None
            if 'dual' in v:
                d=v['dual_sha'];blob=checked(BR/v['dual'],d)
            elif 'dual' in original:
                assert v['source']=='scan';d=original['dual']
                blob=oldzip.read('duals/'+d+'.json.gz');assert sha(blob)==d
            else:
                assert v['source']=='scan' and v['method']=='archive'
                d=None
            if d is not None:
                if d in duals:assert duals[d]==blob
                duals[d]=blob;h['dual']=d
            rows.append(h)
    # Some rows inherit their mode directly from the main archive. The frozen
    # delegation records the resolved mode/width unless it upgrades the mode.
    # Read the old packet's omitted defaults from the native Git object.
    import subprocess
    repo=Path(subprocess.check_output(['git','rev-parse','--show-toplevel'],cwd=HERE,text=True).strip())
    name='research_checkpoints/levine_v2/affine_20261119/sources_by_packet/Levine_affine_upper_bound_v1/experiments/r31_signed_upper_wing.json.gz'
    arc=subprocess.check_output(['git','-C',str(repo),'show',ident['pin']+':'+name])
    assert sha(arc)==ident['archive'];original=json.loads(gzip.decompress(arc))
    for v in rows:
        defaults=original[v['key']][0]
        if v['source_mode'] is None:v['source_mode']=defaults
        else:
            p,q=v['source_mode'];v['source_mode']=[p if p is not None else defaults[0],q if q is not None else defaults[1]]
    data=dict(format=1,pin=ident['pin'],target=str(F(628391,1000000)),ceiling=packet['target'],premise=packet['pricing_premise'],
              selected=selected_sha,helpers=helpers,numeric=rows,analytic=packet['analytic'])
    out=DEST/'certificates.zip'
    tmp=out.with_suffix('.tmp')
    with ZipFile(tmp,'w') as z:
        for fn in sorted(['leaves.json',*['duals/'+d+'.json.gz' for d in duals]]):
            hdr=ZipInfo(fn,(1980,1,1,0,0,0))
            if fn=='leaves.json':hdr.compress_type=ZIP_DEFLATED;contents=raw(data)
            else:hdr.compress_type=ZIP_STORED;contents=duals[fn[6:-8]]
            z.writestr(hdr,contents)
    tmp.replace(out);zp=sha(out.read_bytes())
    driver=DEST/'verify.py';text=driver.read_text()
    text,nt=re.subn("^PACKAGE_SHA = '(?:PENDING-FROZEN-PACKET|[0-9a-f]{64})'$","PACKAGE_SHA = '"+zp+"'",text,flags=re.M)
    assert nt==1;driver.write_text(text)
    files=[driver,out,*sorted(dest.glob('*.py'))]
    manifest=dict(format=1,entry='verify.py',call='verify(experiments,profiles)',target=data['target'],
                  ceiling=data['ceiling'],pricing_premise=data['premise'],domain=['351/400','89/100','1/2','1'],
                  pin=ident['pin'],archive_sha=ident['archive'],source_selection=selected_sha,numeric=len(rows),
                  analytic=len(data['analytic']),custom_duals=len(duals),source_checksums=helpers,
                  files={x.relative_to(DEST).as_posix():sha(x.read_bytes()) for x in files})
    m=DEST/'MANIFEST.json';m.write_bytes(raw(manifest))
    print('numeric',len(rows),'analytic',len(data['analytic']),'packaged duals',len(duals),'packet',zp,
          'manifest',sha(m.read_bytes()),'total bytes',sum(p.stat().st_size for p in [*files,m]))

if __name__=='__main__':main()
