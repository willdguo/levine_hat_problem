"""Price the numerical bottleneck against a short list of decreasing premises."""
from fractions import Fraction as F
import argparse
import gzip
import importlib.util
import json
import shutil
import tempfile
from pathlib import Path
from zipfile import ZipFile
import replay

def probe(work):
    report=json.loads((replay.HERE/'summary.json').read_bytes())
    assert report['complete'] and F(report['target'])==replay.TARGET
    i=report['worst_numerical']['index']
    _,native,base,np,profiles,archive=replay.setup(work)
    source = replay.HERE/'upper_bands'
    with tempfile.TemporaryDirectory(prefix="bridge-portable-probe-") as temporary:
        copy = Path(temporary).resolve()/'unpacked'/'upper_bands'
        shutil.copytree(source,copy)
        spec=importlib.util.spec_from_file_location('packed_upper_bands',copy/'verify.py')
        old=importlib.util.module_from_spec(spec)
        spec.loader.exec_module(old)
        assert old.HERE==copy and old.TARGET==replay.TARGET
        assert all(Path(getattr(old,k).__file__).parent==copy for k in ('matched_rows','count_rows','lex_rows','density_rows'))
        return replay_probes(source, old, native,base,np,profiles,archive,report,i)

def replay_probes(source, old,native,base,np,profiles,archive,report,i):
    with ZipFile(old.HERE/'certificates.zip') as pack:
        packed=json.loads(pack.read('leaves.json')); assert F(packed['target'])==replay.TARGET
        v=packed['leaves'][i]
        assert F(v['upper'])==F(report['worst_numerical']['upper'])
        k=v['key']; l,r=v['l'],v['r'];m,n=F(l,10000),F(r,10000); method=v['method']
        om,ow=archive[k][0];mode=v.get('mode',om); width=F(v.get('width',ow))
        ctx=native.refined.prepare(*profiles,m,n,width,mode)
        if method=='archive':assert archive[k][1][0]=='dual'; z=archive[k][1][1]
        else:
            data=pack.read('duals/'+v['dual']+'.json.gz')
            assert replay.sha(data)==v['dual'];z=json.loads(gzip.decompress(data))
        assert method in ('archive','native','matched','rich','density')
        def one(t):
            old.TARGET=t
            p,q=F(v['p']),F(v['q'])
            # Undo the bridge cutoff shift before probing any new threshold.
            inverse={replay.moved(x):x for x in (F(637,1250),F(8639,10000),F(2141,2500))}
            p,q=inverse.get(p,p),inverse.get(q,q)
            def moved(x):
                d=4*(replay.OLD-t)
                if x==F(637,1250):return x-d
                if x in (F(8639,10000),F(2141,2500)):return x+d
                return x
            p,q=moved(p),moved(q)
            local=native.refined.rows_at(ctx,profiles[2],m,n,p,q,t)
            mat=native.refined.matrix(local,m,n,p,q,t)
            if method=='matched':mat=old.matched_rows.augment_native(mat,mode,m,n,p,q,t)
            if method in ('rich','density'):
                mat=old._rich_system(mat,mode,m,n,p,q,base,np)
                if method=='density':mat=old.density_rows.augment(mat,m,n,p,q,old.lex_rows)
            return base.certify(mat,z)
        out=[]
        for decrease in map(F,('1/100000000','3/100000000','31/1000000000',
                                '313/10000000000','314/10000000000','32/1000000000','4/100000000')):
            t=replay.OLD-decrease; u=one(t)
            if t==replay.TARGET:assert u==F(report['worst_numerical']['upper'])
            out.append(dict(decrease=str(decrease),conditional_premise=str(t),dual_upper=str(u),
                            passes=u<=t,slack=str(t-u)))
        result=dict(index=i,key=k,source_receipts=report['receipts_sha256'],rows=out,
                    tested_portable_sha256=replay.sha((source/'certificates.zip').read_bytes()),
                    scope='One selected numerical leaf only; no wider target is asserted.')
        replay.atomic(replay.HERE/'limiting_cell.json',result)
        print(json.dumps(result,sort_keys=True))
if __name__=='__main__':
    ap=argparse.ArgumentParser();ap.add_argument('--work',type=Path,required=True)
    probe(ap.parse_args().work.resolve())
