"""Bounded syntax/provenance/checksum validation; no mathematical execution."""
import ast
import hashlib
import json
from pathlib import Path
import time

ROOT = Path(__file__).resolve().parents[3]
OUT = ROOT / 'PROOF/reproducibility'
WORK = Path(__file__).resolve().parent
start = time.monotonic()
inventory = json.loads((OUT / 'provenance/INVENTORY.json').read_text())
for record in inventory['files']:
    data = (OUT / record['path']).read_bytes()
    assert len(data) == record['bytes']
    assert hashlib.sha256(data).hexdigest() == record['sha256']
for path in OUT.rglob('*.py'):
    ast.parse(path.read_text(), filename=str(path.relative_to(OUT)))
expected = {r['path'] for r in inventory['files']} | {r['path'] for r in inventory['administrative_files']}
actual = {p.relative_to(OUT).as_posix() for p in OUT.rglob('*') if p.is_file()}
assert actual == expected - {'SHA256SUMS.txt'}, (actual ^ expected)
for p in OUT.rglob('*'):
    assert not p.is_symlink(), p
    assert not p.name.endswith(('.bin', '.tar', '.pyc')), p
manifest = ''.join(hashlib.sha256((OUT / name).read_bytes()).hexdigest() + '  ' + name + '\n' for name in sorted(actual))
with (OUT / 'SHA256SUMS.txt').open('x') as f:
    f.write(manifest)
result = dict(status='ADMINISTRATIVE_CHECKS_PASSED', file_count=len(expected),
              total_bytes=sum(p.stat().st_size for p in OUT.rglob('*') if p.is_file()),
              syntax_only=True, mathematical_replays_executed=False,
              elapsed_seconds=time.monotonic()-start)
with (WORK / 'evidence_seal_result_v1.json').open('x') as f:
    json.dump(result, f, indent=2, sort_keys=True)
    f.write('\n')
print(json.dumps(result, indent=2, sort_keys=True))
