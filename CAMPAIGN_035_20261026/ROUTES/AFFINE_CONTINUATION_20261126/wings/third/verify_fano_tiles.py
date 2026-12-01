"""Freshly reconstruct the Fano data once and reprice the closed spatial packets."""
import argparse,fcntl,json
from pathlib import Path
from types import SimpleNamespace
from unittest.mock import patch
import model as m
import fano_joint as fj
import fano_geometry, fano_tiles,refine_fano

def run(work):
    fj.prepare(work,None)
    initial=fano_geometry.regions()
    with patch.object(fj,'prepare',lambda work,cache:None):
        for row in initial:
            if row['replayed'] or row['score']!=str(m.T):continue
            file=m.HERE/row['source'];folder=file.parent if file.parent.name!='refinements' else file.parent.parent
            conf=json.loads((folder/'inputs.json').read_bytes());print('Rebuilding',folder.name,flush=True)
            if folder.parent.name=='fano':
                fj.run(SimpleNamespace(work=work,fixed_cache=None,action='verify',index=conf['index'],m=[conf['l'],conf['r']],p=[fj.F(conf['p']),fj.F(conf['q'])],parts=conf['parts'],u_parts=conf['u_parts'],localize=conf['localize'],upgrade=conf['mode']!=m.parameters(m.leaves[conf['index']])[0]))
            elif file.parent.name=='refinements':
                d=json.loads(file.read_bytes())['depth'];refine_fano.perform(SimpleNamespace(work=work,action='verify',tile=folder.name,fixed_cache=None,depth=d))
            else:
                fano_tiles.process(SimpleNamespace(work=work,fixed_cache=None,action='verify',m=[conf['l'],conf['r']],p=[fj.F(conf['p']),fj.F(conf['q'])],mode=conf['native'][0],width=fj.F(conf['native'][1]),parts=conf['parts'],u_parts=conf['u_parts'],enhanced=conf['enhanced'],localize=conf['localized']))
    final=fano_geometry.regions();m.admin.atomic(m.HERE/'fano-source-replay.json',m.admin.jsonbytes(final));print('Source-reconstructed target tiles',sum(r['replayed'] and r['score']==str(m.T) for r in final),flush=True)
if __name__=='__main__':
    a=argparse.ArgumentParser();a.add_argument('--work',type=Path,required=True);o=a.parse_args()
    with (m.HERE/'fano-proof.lock').open('a') as lock:fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB);run(o.work)
