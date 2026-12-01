import argparse,importlib.util,pickle,sys,time
from pathlib import Path
import model as m
def run(work):
    ex=m.admin.verified_experiments(work);sys.path.insert(0,str(ex));file=m.HERE/'fano-fallback/verify.py'
    sp=importlib.util.spec_from_file_location('isolated_west_fano',file);mod=importlib.util.module_from_spec(sp);sp.loader.exec_module(mod)
    b=(work/'profiles.pkl').read_bytes();assert m.admin.sha(b)==m.PROFILE
    start=time.monotonic();res=mod.verify(ex,pickle.loads(b));print(res,time.monotonic()-start,flush=True)
    report=dict(result=res,manifest=m.admin.sha((file.parent/'MANIFEST.json').read_bytes()),source=m.PIN,elapsed=time.monotonic()-start);m.admin.atomic(m.HERE/'fano-fallback-replay.json',m.admin.jsonbytes(report))
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--work',type=Path,required=True);o=p.parse_args();run(o.work)
