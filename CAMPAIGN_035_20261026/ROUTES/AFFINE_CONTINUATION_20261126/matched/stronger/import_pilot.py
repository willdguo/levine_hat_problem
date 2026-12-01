"""Transfer already checked pilot duals when the full original matrix was identical."""
import fcntl
import gzip
import json
from pathlib import Path

import run_slab as common

HERE=Path(__file__).resolve().parent
PILOT=HERE/'8550-8556'
BAND=HERE/'band-r31_signed_middle_upper-8500-8650'


def main():
    source_bytes=(PILOT/'inputs.json').read_bytes()
    canonical=(BAND/'inputs.json').read_bytes()
    a,b=json.loads(source_bytes),json.loads(canonical)
    for k,j in [('pin','source'),('target','target'),('archive','archive'),
                ('archive_sha','archive_sha'),('profile_sha','source_profiles'),('rows_sha','augment')]:
        assert a[k]==b[j]
    assert a['runner_sha']==common.sha((HERE/'run_slab.py').read_bytes())
    assert b['driver']==common.sha((HERE/'run_band.py').read_bytes())
    report=(PILOT/'progress.json').read_bytes()
    assert common.sha(report)==json.loads((PILOT/'complete.json').read_bytes())['proof']
    copied=[]
    for row in json.loads(report)['accepted_leaves']:
        if row['method']!='matched-discovery':continue
        assert row['inputs']==common.sha(source_bytes)
        k,p,q=row['key'],row['p'],row['q']
        token=common.sha(common.jsonbytes([k,p,q]))[:24]
        dest=BAND/(token+'.json')
        if dest.exists():continue
        dual=PILOT/row['dual_file']
        data=dual.read_bytes()
        assert common.sha(data)==row['dual_sha'] and isinstance(json.loads(gzip.decompress(data)),list)
        target=dest.with_suffix('.dual.json.gz')
        common.atomic(target,data)
        converted=dict(key=k,p=p,q=q,method='matched',inputs=common.sha(canonical),upper=row['bound'],
                       dual=target.name,dual_sha=row['dual_sha'],source_receipt=common.sha(common.jsonbytes(row)),
                       source_manifest=common.sha(source_bytes),source_completion=common.sha(report))
        common.atomic(dest,common.jsonbytes(converted));copied.append(converted)
    common.atomic(BAND/'pilot-transfer.json',common.jsonbytes(dict(transferred=copied)))
    print('Transferred',len(copied),'verified full-interval pilot duals')


if __name__=='__main__':
    with (HERE/'worker.lock').open('a') as lock:
        fcntl.flock(lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
        main()
