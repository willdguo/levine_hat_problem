"""Read and replay the frozen high subcover. Only the local audit directory is written."""
import argparse
from collections import Counter
from datetime import datetime,timezone
from fractions import Fraction as F
from hashlib import sha256
import json
import os
from pathlib import Path
import subprocess
import sys

HERE=Path(__file__).resolve().parent
ROUTE=HERE.parents[1]
SOURCE=ROUTE/'far/third_upper_delegated'
SELECTED_SHA="8b1112647cc3283b8825d3eb9a93ebe0b423023ae91468c7084a220e6073810a"
CHECKER_SHA="935bf60aa2ebbfa4bc6705bd8d8e6a76936552036a781839bbac0b7262a4a289"
SOURCE_PIN="51b697fce5d26401c8dc0ab347434a75cc94a484"
PROFILE_SHA="912d620962ce1577b918e0290ecdd1821c1b7fca708e3f28910c176c2e90d689"
CEILING=F(44219039481705,70368744177664)
PREMISE=F(201,320)


def digest(path):
    return sha256(path.read_bytes()).hexdigest()


def write(path, value):
    tmp=path.with_suffix('.partial')
    tmp.write_text(json.dumps(value,indent=2,sort_keys=True)+'\n')
    tmp.replace(path)


def now():
    return datetime.now(timezone.utc).isoformat(timespec='seconds')


def run(work):
    if not __debug__: raise RuntimeError('Assertions must be enabled.')
    work=work.resolve()
    checker=SOURCE/'bridge.py'
    packet=SOURCE/'bridge'
    selected=packet/'selected.json'
    assert digest(checker)==CHECKER_SHA and digest(selected)==SELECTED_SHA
    assert digest(work/'profiles.pkl')==PROFILE_SHA
    record=json.loads(selected.read_bytes())
    assert record['identity']['pin']==SOURCE_PIN and record['identity']['profiles']==PROFILE_SHA
    assert F(record['pricing_premise'])==PREMISE and F(record['target'])==CEILING<=F(628391,1000000)
    assert record['scope']==[8775,8900,'1/2','1']
    rows=record['leaves']; analytics=record['analytic']
    assert len(rows)==247 and len(analytics)==84
    assert all(F(h['upper'])<=CEILING for h in rows+analytics)
    assert all(h['l']>=8775 and h['r']<=8900 and h['l']<h['r'] and F(1,2)<=F(h['p'])<F(h['q'])<=1 for h in rows+analytics)
    duals={h['dual']:h['dual_sha'] for h in rows if h.get('dual')}
    assert len(duals)==124
    for path,expected in duals.items():
        assert path=='duals/'+expected+'.json.gz' and digest(packet/path)==expected
    assert all((SOURCE/name).is_file() for name in ('inputs.json','inherited.json','ASSIGNMENT.json'))
    assert (ROUTE/'wings/third/inputs.json').is_file()

    input_paths=['far/third_upper_delegated/bridge.py','far/third_upper_delegated/scope.py',
                 'far/third_upper_delegated/ASSIGNMENT.json','far/third_upper_delegated/inputs.json',
                 'far/third_upper_delegated/inherited.json','far/third_upper_delegated/bridge/selected.json',
                 'wings/third/model.py','wings/third/inputs.json','wings/third/delegated-sparse.json',
                 'wings/third/strengthen.py','wings/third/high_precision.py','far/middle_third/oriented_rows.py',
                 'matched/stronger/run_slab.py']
    source_hashes={name:digest(ROUTE/name) for name in input_paths}
    original_provenance=[]
    for h in rows:
        f=ROUTE/h['receipt']
        original_provenance.append(f.is_file() and digest(f)==h['receipt_sha256'])
    start=now()
    inputs=dict(source_commit=SOURCE_PIN,snapshot_sha256=SELECTED_SHA,requested_ceiling="628391/1000000",
                selection_ceiling=str(CEILING),pricing_premise=str(PREMISE),profiles_sha256=PROFILE_SHA,
                checker_sha256=CHECKER_SHA,source_files=source_hashes,custom_duals=duals,
                method_counts=dict(Counter(h['method'] for h in rows)),analytic_counts=dict(Counter(h['method'] for h in analytics)),
                original_provenance_hashes_matching=sum(original_provenance),original_provenance_hashes_checked=len(rows))
    write(HERE/'inputs.json',inputs)
    cmd=[sys.executable,'-B','-u',str(checker),'verify','--work',str(work),'--report',str(HERE/'verified.json')]
    with (HERE/'replay.log').open('w') as stream:
        print(start,'Exact frozen high subcover read-only verification',file=stream,flush=True)
        print('command',json.dumps(cmd),file=stream,flush=True)
        process=subprocess.run(cmd,cwd=HERE,stdout=stream,stderr=subprocess.STDOUT)
        print(now(),'exit',process.returncode,file=stream,flush=True)
    assert process.returncode==0,process.returncode
    verified=json.loads((HERE/'verified.json').read_bytes())
    assert verified['complete'] and verified['selected_sha256']==SELECTED_SHA
    assert (verified['leaf_count'],verified['analytic_count'])==(247,84)
    assert F(verified['pricing_premise'])==PREMISE and F(verified['target'])==CEILING
    for path,pin in source_hashes.items():
        assert digest(ROUTE/path)==pin,path
    for path,pin in duals.items():assert digest(packet/path)==pin,path
    write(HERE/'audit.json',dict(start_utc=start,end_utc=now(),exit_code=process.returncode,
          fresh_process=True,discovery=False,dense_band=['351/400','89/100','1/2','1'],
          input_manifest_sha256=digest(HERE/'inputs.json'),log_sha256=digest(HERE/'replay.log'),
          verified_sha256=digest(HERE/'verified.json'),**verified))
    print('Verified frozen high bridge',CEILING,'<=',F(628391,1000000),flush=True)


if __name__=='__main__':
    arg=argparse.ArgumentParser();arg.add_argument('--work',type=Path,required=True)
    run(arg.parse_args().work)
