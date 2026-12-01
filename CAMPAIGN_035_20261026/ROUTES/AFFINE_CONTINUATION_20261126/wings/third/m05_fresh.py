"""Place the frozen western verifier in a new directory and reprice its entire selection."""
from pathlib import Path
from fractions import Fraction as F
from tempfile import TemporaryDirectory
import argparse,fcntl,importlib.util,json,pickle,sys,time
import model as m
OUT=m.CONT/'MILESTONE_05_BUILD/low_bands'
MANIFEST='efc6b62c3f7dbaf962cc3bb117f593ecb5740eabd4078443ca553f42080b2b6f'
def run(work):
    ex=m.admin.verified_experiments(work);sys.path.insert(0,str(ex));b=(work/'profiles.pkl').read_bytes()
    assert m.admin.sha(b)==m.PROFILE;profiles=pickle.loads(b)
    source=(OUT/'MANIFEST.json').read_bytes();assert m.admin.sha(source)==MANIFEST
    book=json.loads(source);assert book['leaf_count']==375 and F(book['target'])==m.T
    with TemporaryDirectory(prefix='levine-m05-west-fresh-',dir='/private/tmp') as tmp:
        dst=Path(tmp)/'low_bands';dst.mkdir();(dst/'MANIFEST.json').write_bytes(source)
        for file,hash_value in book['files'].items():
            data=(OUT/file).read_bytes();assert m.admin.sha(data)==hash_value
            copy=dst/file;copy.parent.mkdir(parents=True,exist_ok=True);copy.write_bytes(data)
        spec=importlib.util.spec_from_file_location('clean_final_west',dst/'verify.py');mod=importlib.util.module_from_spec(spec);spec.loader.exec_module(mod)
        print('Starting independent relocated proof-only run',book['leaf_count'],flush=True);start=time.monotonic();result=mod.verify(ex,profiles)
        assert result['counts']==book['counts'] and result['closed_domain']==book['closed_domain'] and result['leaf_count']==book['leaf_count'] and F(result['max_upper'])<=m.T
        res=dict(manifest_sha256=MANIFEST,pin=m.PIN,profile_sha256=m.PROFILE,entry=m.admin.sha((dst/'verify.py').read_bytes()),source_files=book['files'],elapsed_seconds=round(time.monotonic()-start,3),result=result)
        output=m.HERE/'m05-clean-replay.json';m.admin.atomic(output,m.admin.jsonbytes(res));print('CLOSED',result,'receipt-sha256',m.admin.sha(output.read_bytes()),flush=True)
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--work',required=True,type=Path);o=p.parse_args()
    with (m.HERE/'m05-clean.lock').open('a') as f:fcntl.flock(f,fcntl.LOCK_EX|fcntl.LOCK_NB);run(o.work)
