#!/usr/bin/env python3
"""Run only after root's exact advance operational registration."""
from pathlib import Path
import hashlib
import json
import subprocess
import sys
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parent.parent
ORIGINAL = HERE.parent / 'LOCAL_STRUCTURE'
LOG = HERE / 'hostile_run_v1.log'
CERT = HERE / 'hostile_certificate_v1.json'
compiler = '/Library/Developer/CommandLineTools/usr/bin/clang++'
sdk = '/Library/Developer/CommandLineTools/SDKs/MacOSX.sdk'
inputs = {
 'STATEMENT.md':'e97fa105989167164add9cc09f0db99616a5e97641e970aeb3ccd447485e3020',
 'CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CLAIM_CONTRACT_v2.md':'1558f7385cdbc4ad7ffb22f9d45f7aee27b554150805d20664ee9e576095333a',
 'CANDIDATES/LOCAL_HIGH_CATALOGUE_v2/CANDIDATE_PROOF_v2.md':'22d1ae4df759c3b3bb7737e48cda0d9b5638e5b079a53525586a7e2d590194a6',
 'AUDIT_CHECKLIST.md':'00a4a9eea81a158c749e4c7c4a14be4f319abe28d0ba7d19ef8c18144c23c200',
 'AUDITS/LOCAL_HIGH_CATALOGUE_v2/HOSTILE_ASSIGNMENT_v1.md':'f0699551acc46ee884a504e0a4a706f37799638b59e0179be1f1bbae411e6e01',
}
appendices = {
 'W4_high_cycle_classifier_v1.cpp':'ab88589041007126163ca9c3f524c8acd7a8880525939d24410fa71ff2bc90ea',
 'W4_high_cycle_runner_v2.py':'0da542ef63002286fcccda44873c49727e0e36b8233c30ca9188d9e91cc1cf41',
 'W4_high_cycle_summary_v2.json':'e3f810a82a60c333f4ed10125768a6116e687f8c2976d6dc4097a9c38a112ee7',
 'W4_high_cycle_witnesses_v2.jsonl':'ca7efbfc2de8938b57a7b2aa474456f4ff35402b445f5b468966e6e3c3aeff94',
 'W4_high_cycle_certificate_v2.json':'20dc65a254561947f7ddb023d866d851345132d1a7379213293b3151a5fd4325',
 'W4_high_cycle_run_v2.log':'90c413c62f5ef5a5e74684ddbfd45b49c65d8552b2401033c5bd30ecb7172a4a',
 'W5_low_cycle_classifier_v1.cpp':'307e17d7570dfa6f1953b2d6bcc6109ed8e23ba0a3a65f4ef50bd894d144f48a',
 'W5_low_cycle_runner_v1.py':'52960e294d18f38c8ea83f6c67776a95be5a36a3210f198db61317ea14ae49b1',
 'W5_low_cycle_summary_v1.json':'ae0edbf88b1bc733b409ad853e238550951acb0a8f0bd315eba62de314d63de2',
 'W5_low_cycle_witnesses_v1.jsonl':'c750d0b006da0c6dcb2290337d2875f6b7d1b96e2f43708cae0d0d6c33947e42',
 'W5_low_cycle_certificate_v1.json':'d3316f5212c7709f17cc6e67badb9d0d74e9d18cd16b02c88672e63e32b98b0d',
 'W5_low_cycle_run_v1.log':'e4ee90b618d0a9cabb3ce1784db28d0047fda7ea0a609227c76514ae12c7be9d',
 'W5_complete_local_orbits_v1.py':'76ed7efd7f32544739af96eda506cb9f4e7a2ec79ba6472bb9c4776496869882',
 'W5_complete_local_orbits_runner_v1.py':'320dc915710742b27c02d530d4a4e426d28726b924e505f551c69a86d742ad40',
 'W5_complete_local_orbit_summary_v1.json':'7f46139a1c9900dab38d5eed0242393530fdaaf715f4c0d46966bde194610478',
 'W5_complete_local_orbit_members_v1.jsonl':'58afa559539bd12474763ed55289f9ae37c42b7daf0fbba6dde0b25e63a84fde',
 'W5_complete_local_orbits_certificate_v1.json':'d27926cea9fe9d1fb03f72b27b8728b78e70445654c98fc9ba5ba05b9e172089',
 'W5_complete_local_orbits_run_v1.log':'7a59d135c5625ff5c7a660a22b76c543cd72224b83ab8957efdf04e457b219f6',
}
inputs.update({'EVIDENCE/LOCAL_STRUCTURE/'+name:d for name,d in appendices.items()})

def digest(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

outputs = ['hostile_high_v1.bin','hostile_low_v1.bin','W4_high_cycle_witnesses_v2.jsonl','W4_high_cycle_summary_v2.json','W5_low_cycle_witnesses_v1.jsonl','W5_low_cycle_summary_v1.json','W5_complete_local_orbit_summary_v1.json','W5_complete_local_orbit_members_v1.jsonl','hostile_verification_v1.json','hostile_run_v1.log','hostile_certificate_v1.json']
for name in outputs:
    assert not (HERE/name).exists(), f'Refusing overwrite: {name}'
for path,sha in inputs.items():
    assert digest(ROOT/path) == sha, path
for own,original in [('hostile_high_source_v1.cpp','W4_high_cycle_classifier_v1.cpp'),('hostile_low_source_v1.cpp','W5_low_cycle_classifier_v1.cpp'),('hostile_orbit_source_v1.py','W5_complete_local_orbits_v1.py')]:
    assert (HERE/own).read_bytes() == (ORIGINAL/original).read_bytes()

started = time.monotonic()
record = {'status':'started','inputs':inputs,'own_input_hashes':{name:digest(HERE/name) for name in ['hostile_high_source_v1.cpp','hostile_low_source_v1.cpp','hostile_orbit_source_v1.py','hostile_verify_v1.py','hostile_runner_v1.py','hostile_plan_v1.md']},'stages':[],'all_subprocess_stdin':'DEVNULL','mathematical_role':'source-aware hostile replay; no proof-blind or cross-family status'}
try:
    with LOG.open('x') as log:
        def run(name,command,timeout):
            begin = time.monotonic()
            record['stages'].append({'name':name,'command':command,'timeout_seconds':timeout})
            log.write(name+'\n'); log.flush()
            subprocess.run(command,stdin=subprocess.DEVNULL,stdout=log,stderr=subprocess.STDOUT,timeout=timeout,check=True)
            record['stages'][-1]['elapsed_seconds'] = time.monotonic()-begin
        for side in ['high','low']:
            run('compile_'+side,[compiler,'-isysroot',sdk,'-std=c++17','-O3','-Wall','-Wextra','-UNDEBUG',str(HERE/f'hostile_{side}_source_v1.cpp'),'-o',str(HERE/f'hostile_{side}_v1.bin')],120)
        run('replay_high',[str(HERE/'hostile_high_v1.bin'),str(HERE/'W4_high_cycle_witnesses_v2.jsonl'),str(HERE/'W4_high_cycle_summary_v2.json')],120)
        run('replay_low',[str(HERE/'hostile_low_v1.bin'),str(HERE/'W5_low_cycle_witnesses_v1.jsonl'),str(HERE/'W5_low_cycle_summary_v1.json')],120)
        for name in ['W4_high_cycle_witnesses_v2.jsonl','W4_high_cycle_summary_v2.json','W5_low_cycle_witnesses_v1.jsonl','W5_low_cycle_summary_v1.json']:
            assert (HERE/name).read_bytes() == (ORIGINAL/name).read_bytes(), name
        record['classifier_outputs_byte_identical'] = True
        run('replay_orbits',[sys.executable,str(HERE/'hostile_orbit_source_v1.py')],120)
        name = 'W5_complete_local_orbit_members_v1.jsonl'
        assert (HERE/name).read_bytes() == (ORIGINAL/name).read_bytes()
        name = 'W5_complete_local_orbit_summary_v1.json'
        actual = json.loads((HERE/name).read_text())
        old = json.loads((ORIGINAL/name).read_text())
        for branch in ['W4','W5']:
            assert Path(actual['inputs'][branch]['path']).parent == HERE
            assert Path(old['inputs'][branch]['path']).parent == ORIGINAL
            actual['inputs'][branch]['path'] = old['inputs'][branch]['path']
        assert actual == old
        record['orbit_members_byte_identical'] = True
        record['orbit_summary_equal_except_expected_input_directory'] = True
        run('new_hostile_verifier',[sys.executable,str(HERE/'hostile_verify_v1.py')],600)
        verification = json.loads((HERE/'hostile_verification_v1.json').read_text())
        assert verification['status'] == 'complete'
        record['status'] = 'complete'
except Exception as error:
    record['status'] = 'failed'
    record['error'] = repr(error)
finally:
    record['total_seconds'] = time.monotonic()-started
    record['output_hashes'] = {name:digest(HERE/name) for name in outputs if name!='hostile_certificate_v1.json' and (HERE/name).exists()}
    with CERT.open('x') as out:
        out.write(json.dumps(record,indent=2,sort_keys=True)+'\n')
print(json.dumps(record,sort_keys=True),flush=True)
if record['status'] != 'complete':
    raise SystemExit(1)
