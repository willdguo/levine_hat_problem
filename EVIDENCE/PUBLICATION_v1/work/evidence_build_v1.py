"""Administrative byte-preserving evidence selection. No mathematical execution."""
from pathlib import Path, PurePosixPath
import hashlib
import json
import re
import tarfile
import time

ROOT = Path(__file__).resolve().parents[3]
BASE = ROOT / 'EVIDENCE/FINAL_READER/FINAL_v1'
OUT = ROOT / 'PROOF/reproducibility'
STAGE = Path(__file__).resolve().parent

def sha(data):
    return hashlib.sha256(data).hexdigest()

def put(path, data):
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('xb') as f:
        f.write(data)

records = []
def copy(relative, dest, stage, role):
    source = BASE / relative
    assert source.is_file() and not source.is_symlink(), source
    data = source.read_bytes()
    put(OUT / dest, data)
    records.append(dict(path=dest, stage=stage, role=role, bytes=len(data), sha256=sha(data),
                        origin='EVIDENCE/FINAL_READER/FINAL_v1/' + relative,
                        byte_preserved=True))

start = time.monotonic()
OUT.mkdir(parents=True, exist_ok=True)
for stage, source_dir, files in [
    ('local', 'EVIDENCE/LOCAL_STRUCTURE', [
        'W4_high_cycle_classifier_v1.cpp', 'W4_high_cycle_runner_v2.py',
        'W4_high_cycle_execution_plan_v1.md', 'W4_high_cycle_execution_plan_v2.md',
        'W5_low_cycle_classifier_v1.cpp', 'W5_low_cycle_runner_v1.py', 'W5_low_cycle_execution_plan_v1.md',
        'W5_complete_local_orbits_v1.py', 'W5_complete_local_orbits_runner_v1.py', 'W5_complete_local_orbits_plan_v1.md']),
    ('nine', 'EVIDENCE/PREFIX_EXTENSION', [
        'W3_nine_seed_extension_v1.cpp', 'W3_nine_seed_runner_v1.py', 'W3_nine_seed_execution_plan_v1.md']),
    ('nonseparated', 'PROOF_WEAK/propositions/P-SLE14-001/evidence', [
        'universal_checker_v6.cpp', 'RUN_PLAN_v6.md']),
]:
    for name in files:
        copy(source_dir + '/' + name, 'sources/' + stage + '/' + name, stage,
             'original run plan' if name.endswith('.md') else 'original executable source or runner')

local_refs = [
    'W4_high_cycle_witnesses_v2.jsonl', 'W4_high_cycle_summary_v2.json', 'W4_high_cycle_certificate_v2.json', 'W4_high_cycle_run_v2.log',
    'W5_low_cycle_witnesses_v1.jsonl', 'W5_low_cycle_summary_v1.json', 'W5_low_cycle_certificate_v1.json', 'W5_low_cycle_run_v1.log',
    'W5_complete_local_orbit_members_v1.jsonl', 'W5_complete_local_orbit_summary_v1.json',
    'W5_complete_local_orbits_certificate_v1.json', 'W5_complete_local_orbits_run_v1.log']
for stage, source_dir, names in [
    ('local', 'EVIDENCE/LOCAL_STRUCTURE', local_refs),
    ('nine', 'EVIDENCE/PREFIX_EXTENSION/W3_nine_seed_full_v1', ['output.jsonl', 'summary.json', 'certificate.json', 'math.log', 'compile.log']),
    ('nonseparated', 'PROOF_WEAK/propositions/P-SLE14-001/evidence', ['reference.out', 'reference.log']),
]:
    for name in names:
        copy(source_dir + '/' + name, 'references/' + stage + '/' + name, stage, 'original completed output or certificate')

selected_dir = 'PROOF_WEAK/propositions/P-SELECTED-ONE-001'
archive_path = BASE / selected_dir / 'EVIDENCE_ARCHIVE_v2.tar'
manifest_path = BASE / selected_dir / 'EVIDENCE_ARCHIVE_CONTENTS_v2.sha256'
expected = {}
for line in manifest_path.read_text().splitlines():
    digest, name = line.split(maxsplit=1)
    expected[name] = digest
selected_sources = [
    'wave19_catalog_probe_v3.cpp', 'wave19_uniform_edge_cover_v2.cpp', 'wave19_uniform_edge_cover_v3_filter.pl',
    'wave19_independent_outer_check_v1.cpp', 'wave19_independent_outer_check_v2_filter.pl',
    'wave7_four_sharp_skeleton_v1.cpp', 'wave6_five_sharp_skeleton_v1.cpp', 'wave6_six_sharp_skeleton_v1.cpp',
    'wave5_seven_sharp_skeleton_v2.cpp', 'wave5_seven_sharp_skeleton_v1.cpp']
selected_refs = [
    'wave19_catalog_probe_v1.out', 'wave19_catalog_probe_v1.log', 'wave19_catalog_probe_v1.cert',
    'wave19_uniform_edge_cover_v3.out', 'wave19_uniform_edge_cover_v3.log', 'wave19_uniform_edge_cover_v3.cert',
    'wave19_uniform_edge_cover_v3.witness', 'wave19_uniform_edge_cover_v3.per_skeleton.cert',
    'wave19_independent_outer_check_v2.out', 'wave19_independent_outer_check_v2.log', 'wave19_independent_outer_check_v2.cert']
with tarfile.open(archive_path) as tf:
    all_names = [m.name for m in tf.getmembers()]
    assert len(all_names) == len(set(all_names)), 'duplicate archive member'
    for name in selected_sources + selected_refs:
        member_name = 'EVIDENCE/R-WALSH-MAX/' + name
        member = tf.getmember(member_name)
        safe = PurePosixPath(member.name)
        assert member.isfile() and not safe.is_absolute() and '..' not in safe.parts
        assert member.size < 1024 * 1024
        data = tf.extractfile(member).read()
        assert sha(data) == expected[member_name], member_name
        is_source = name in selected_sources
        if name.endswith('.cpp'):
            for include in re.findall(rb'^\s*#include\s+"([^"]+)"', data, re.M):
                assert include.decode() in selected_sources, include
        dest = ('sources' if is_source else 'references') + '/selected/' + name
        put(OUT / dest, data)
        records.append(dict(path=dest, stage='selected', role='active source/include/filter' if is_source else 'decisive deterministic output or certificate',
                            bytes=len(data), sha256=sha(data), byte_preserved=True,
                            origin='EVIDENCE/FINAL_READER/FINAL_v1/' + selected_dir + '/EVIDENCE_ARCHIVE_v2.tar',
                            archive_member=member_name, original_member_sha256=expected[member_name]))

# This byte-preserved protocol is provenance only: its historical archive is deliberately not shipped.
copy(selected_dir + '/REPLAY_v2.sh', 'provenance/original_selected_REPLAY_v2.sh', 'selected', 'original acceptance protocol; use replay.py instead')

inventory = {
    'purpose': 'Minimal byte-preserved computational closure of the final manuscript; packaging does not advance mathematical status.',
    'archive_provenance': {
        'origin': 'EVIDENCE/FINAL_READER/FINAL_v1/' + selected_dir + '/EVIDENCE_ARCHIVE_v2.tar',
        'sha256': sha(archive_path.read_bytes()),
        'original_member_manifest_sha256': sha(manifest_path.read_bytes()),
        'selected_regular_members': len(selected_sources) + len(selected_refs),
        'full_archive_included': False,
        'selection_basis': 'The three active translation units, their complete quoted include chain, both source-generating filters, and precisely the eleven deterministic outputs checked by original REPLAY_v2.sh.',
    },
    'files': sorted(records, key=lambda r: r['path']),
    'administrative_files': [
        {'path': 'replay.py', 'stage': 'all', 'role': 'portable compiler/path administration and exact payload comparison'},
        {'path': 'README.md', 'stage': 'all', 'role': 'replay instructions and coverage boundaries'},
        {'path': 'provenance/INVENTORY.json', 'stage': 'all', 'role': 'this inventory; self-hash supplied by SHA256SUMS.txt'},
        {'path': 'SHA256SUMS.txt', 'stage': 'all', 'role': 'all files except this manifest itself'},
    ],
    'original_preservation': 'Original source, runner, plan, output, and certificate bytes are unchanged. Historical absolute paths and status words remain as provenance, not new portability or audit claims.',
}
put(OUT / 'provenance/INVENTORY.json', (json.dumps(inventory, indent=2, sort_keys=True) + '\n').encode())
result = dict(operation='administrative_evidence_selection', status='complete', copied_files=len(records),
              copied_bytes=sum(r['bytes'] for r in records), elapsed_seconds=time.monotonic()-start,
              mathematical_programs_executed=False, selected_archive_members=21,
              output='PROOF/reproducibility')
put(STAGE / 'evidence_build_result_v1.json', (json.dumps(result, indent=2, sort_keys=True)+'\n').encode())
print(json.dumps(result, indent=2, sort_keys=True))
