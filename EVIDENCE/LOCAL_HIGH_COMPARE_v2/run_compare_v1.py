from pathlib import Path
import hashlib
import json
import re
import subprocess
import sys
import time

base=Path(__file__).resolve().parent
root=base.parent.parent
sources=['replay_high_v1.cpp','replay_low_v1.cpp','replay_verify_v1.cpp','compare_v1.py']
outputs=['high_v1.bin','low_v1.bin','verify_v1.bin','high_witnesses_v1.jsonl','high_summary_v1.json',
         'low_witnesses_v1.jsonl','low_summary_v1.json','replayed_orbit_certificate_v1.csv',
         'replayed_catalogue_v1.csv','replayed_verification_summary_v1.txt','comparison_result_v1.json',
         'comparison_run_v1.json','comparison_evidence_v1.sha256']
stages=['compile_high','compile_low','compile_verify','run_high','run_low','run_verify','compare']
outputs += [stage+'_v1.'+stream+'.log' for stage in stages for stream in ['stdout','stderr']]
for name in outputs:
    if (base/name).exists():
        raise SystemExit('Refusing overwrite: '+name)
assignment=root/'AUDITS/LOCAL_HIGH_CATALOGUE_v2/COMPARISON_ASSIGNMENT_v1.md'
inputs=[]
for name,digest in re.findall(r'^\| ([^|]+?) \| ([0-9a-f]{64}) \|$',assignment.read_text(),re.M):
    actual=hashlib.sha256((root/name).read_bytes()).hexdigest()
    if actual!=digest:
        raise SystemExit('Input changed: '+name)
    inputs.append({'path':name,'sha256':actual})
report={'status':'running','stdin':'DEVNULL','started_unix':time.time(),'input_hashes':inputs,'stages':[]}

def stage(name,command,timeout):
    started=time.monotonic()
    with (base/(name+'_v1.stdout.log')).open('xb') as out, (base/(name+'_v1.stderr.log')).open('xb') as err:
        result=subprocess.run(command,stdin=subprocess.DEVNULL,stdout=out,stderr=err,timeout=timeout,check=False)
    report['stages'].append({'stage':name,'command':command,'timeout_seconds':timeout,'returncode':result.returncode,'elapsed_seconds':time.monotonic()-started})
    if result.returncode:
        raise RuntimeError('Stage failed: '+name)

try:
    for short in ['high','low','verify']:
        stage('compile_'+short,['/usr/bin/xcrun','--sdk','macosx','clang++','-O3','-std=c++17',str(base/('replay_'+short+'_v1.cpp')),'-o',str(base/(short+'_v1.bin'))],120)
    for short in ['high','low']:
        stage('run_'+short,[str(base/(short+'_v1.bin')),str(base/(short+'_witnesses_v1.jsonl')),str(base/(short+'_summary_v1.json'))],120)
    stage('run_verify',[str(base/'verify_v1.bin'),str(root/'EVIDENCE/LOCAL_HIGH_RECON_v2/representatives_v2.csv'),str(base/'replayed_orbit_certificate_v1.csv'),str(base/'replayed_catalogue_v1.csv'),str(base/'replayed_verification_summary_v1.txt')],120)
    stage('compare',[sys.executable,str(base/'compare_v1.py')],60)
    report['status']='complete'
except Exception as exc:
    report['status']='failed'
    report['error']=type(exc).__name__+': '+str(exc)
finally:
    report['finished_unix']=time.time()
    with (base/'comparison_run_v1.json').open('x') as f:
        json.dump(report,f,indent=2); f.write('\n')
    names=sources+['run_compare_v1.py','RUN_PLAN_v1.md']+[n for n in outputs if n!='comparison_evidence_v1.sha256']
    with (base/'comparison_evidence_v1.sha256').open('x') as f:
        for name in names:
            path=base/name
            if path.exists():
                f.write(hashlib.sha256(path.read_bytes()).hexdigest()+'  '+name+'\n')
print(json.dumps({'status':report['status'],'stages':report['stages'],'error':report.get('error')},sort_keys=True))
if report['status']!='complete':
    raise SystemExit(1)
