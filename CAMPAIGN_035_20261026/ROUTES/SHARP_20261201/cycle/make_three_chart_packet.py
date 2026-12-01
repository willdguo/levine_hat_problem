"""Bundle the exact three-chart cycle proof and replay without a git checkout."""
from hashlib import sha256
from pathlib import Path
from zipfile import ZipFile,ZipInfo,ZIP_DEFLATED
import subprocess,json
HERE=Path(__file__).resolve().parent
PIN='5e7b1d9b10fa7c5c2ac3071fe28c6593526b80b4'
SOURCE='research_checkpoints/levine_v2/exterior_refinements_20261128/sources_by_packet/Levine_exterior_bound_v1/experiments/cycle_loss.py'
digest=lambda b:sha256(b).hexdigest()
def js(x):return (json.dumps(x,indent=2,sort_keys=True)+'\n').encode()
def main():
    packets=[('','verified-complete.json','b7b39928a69d4d8a19f48eb5e48108f083004ae213125b6000e79b4db7ca9e56'),('k5_103/','verified.json','72dd66829cee21db0e1bda73358b6e80b4cb1ba17dbfd70402bbb61fc6335934')]
    files={}
    for prefix,receipt,sha in packets:
        data=(HERE/(prefix+receipt)).read_bytes();assert digest(data)==sha;files[prefix+'reference-'+receipt]=data
        for name,need in json.loads(data)['files'].items():
            p=prefix+name;f=(HERE/p).read_bytes();assert digest(f)==need;files[p]=f
    source=subprocess.check_output(['git','show',PIN+':'+SOURCE],cwd=HERE)
    files['pinned-cycle-chart.py']=source
    driver='''"""Run the two proofs against the pinned in-packet carrier of the source chart."""
from pathlib import Path
from hashlib import sha256
from unittest.mock import patch
import json,runpy,sys
ROOT=Path(__file__).resolve().parent
def run():
    if not __debug__:raise RuntimeError('Assertions must be enabled.')
    meta=json.loads((ROOT/'MANIFEST.json').read_text())
    for name,digest in meta['files'].items():
        assert sha256((ROOT/name).read_bytes()).hexdigest()==digest,name
    source=(ROOT/'pinned-cycle-chart.py').read_bytes()
    def load_source(command,*a,**kw):
        assert command==['git','show',meta['pin']+':'+meta['source_chart_path']] and not a and not kw
        return source
    # Both original checkers ask git solely for this one byte-identical chart.
    # Supplying its pinned bytes leaves their comparisons and all weights intact.
    with patch('subprocess.check_output',load_source):
        for path,receipt in [('verify_complete.py','verified-complete.json'),('k5_103/verify.py','verified.json')]:
            f=ROOT/path;sys.path.insert(0,str(f.parent));runpy.run_path(str(f),run_name='__main__')
            assert (f.parent/receipt).read_bytes()==(f.parent/('reference-'+receipt)).read_bytes()
    return dict(pin=meta['pin'],strict_exterior='16/5',integrated_w='2/5',original_joint=400,additional_joint=224,templates=3,conditional=True)
if __name__=='__main__':print(json.dumps(run(),sort_keys=True))
'''
    files['run.py']=driver.encode()
    files['README.md']=b'''# Three five-head physical templates\n\nRun `python3 -B run.py` after extracting this folder. Python 3.10 or later and NumPy are required. The local receipt files are regenerated and compared with their reference copies. No optimizer, network, or git checkout is used. The theorem is conditional on every extension above 16/5 lying in these three templates. The proof is in SHARP_THEOREM.tex and k5_103/THEOREM.tex.\n'''
    meta=dict(pin=PIN,source_chart_path=SOURCE,files={name:digest(data) for name,data in files.items()});files['MANIFEST.json']=js(meta)
    dst=HERE/'three-cycle-proof.zip'
    with ZipFile(dst,'w') as z:
        for n,raw in sorted(files.items()):
            i=ZipInfo(n,(1980,1,1,0,0,0));i.external_attr=0o644<<16;i.compress_type=ZIP_DEFLATED;z.writestr(i,raw)
    print(digest(dst.read_bytes()),dst.stat().st_size)
if __name__=='__main__':main()
