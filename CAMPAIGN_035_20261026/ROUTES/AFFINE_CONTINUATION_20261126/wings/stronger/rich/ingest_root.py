"""Lift the separately verified lex-cell dual across one inserted global row."""
import argparse,fcntl,gzip,json
from fractions import Fraction as F
from pathlib import Path
import model as m


def main(work):
    m.setup(work)
    key='8659/8662/33/64/133/256'
    l,r,p,q=m.bounds[key];mode,width=m.archive[key][0];assert mode==25
    origin=m.CONT/'dual_search/lex-cell';name='8659-8662-33_64-133_256'
    a=json.loads((origin/(name+'.json')).read_bytes());b=(origin/a['dual_file']).read_bytes()
    assert m.common.sha(b)==a['dual_sha256']=='804c7b1928549863d2a66c5b260a1e65805759e4713b87f7b953e91e2970d032'
    assert (a['key'],a['left'],a['right'],F(a['p']),F(a['q']),F(a['target']))==(key,l,r,p,q,m.T)
    cert=json.loads(gzip.decompress(b))
    native=m.make(key,l,r,p,q,rich=False);base_len=len(native[0]);full=m.make(key,l,r,p,q)
    assert m.np.all(full[0][base_len,:5]==[-m.base.COEFFICIENT*k//16 for k in range(5)])
    unshifted=(m.np.delete(full[0],base_len,axis=0),m.np.delete(full[1],base_len),*full[2:])
    expected=F(a['bound']);assert m.base.certify(unshifted,cert)==expected<=m.T
    cert[0]=[[i+(i>=base_len),z] for i,z in cert[0]]
    assert m.base.certify(full,cert)==expected
    f=m.DATA/'root-8659-8662.json';ds=f.with_suffix('.dual.json.gz');raw=gzip.compress(m.common.jsonbytes(cert),mtime=0);m.common.atomic(ds,raw)
    h=dict(key=key,l=l,r=r,p=str(p),q=str(q),mode=mode,width=width,identity=m.common.sha(m.common.jsonbytes(m.identity)),
           upper=str(expected),method='rich',dual=ds.name,dual_sha=m.common.sha(raw),imported=a['dual_sha256'])
    m.common.atomic(f,m.common.jsonbytes(h));print('verified imported',key,expected,m.common.sha(raw),flush=True)

if __name__=='__main__':
    assert __debug__
    ap=argparse.ArgumentParser();ap.add_argument('--work',type=Path,required=True);args=ap.parse_args()
    with (m.V1/'worker.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX);main(args.work)
