"""Bounded editorial fix: preserve spaces in two printed shell commands.
Expected runtime under one second; no mathematical computation.
"""
from pathlib import Path
import hashlib, json, signal
signal.alarm(10)
root = Path(__file__).resolve().parents[2]
target = root / 'PROOF/sections/computation.tex'
old = target.read_bytes()
before = root / 'EVIDENCE/PUBLICATION_v1/work/computation_before_polish_v1.tex'
with before.open('xb') as f:
    f.write(old)
text = old.decode()
changes = [
    (r'\path{python3 reproducibility/replay.py verify}', r'\texttt{python3 reproducibility/replay.py verify}'),
    (r'\path{python3 build.py}', r'\texttt{python3 build.py}'),
]
for a,b in changes:
    assert text.count(a) == 1
    text = text.replace(a,b)
new = text.encode()
target.write_bytes(new)
record = {'scope': 'Typography only; no mathematical changes',
          'before_sha256': hashlib.sha256(old).hexdigest(),
          'after_sha256': hashlib.sha256(new).hexdigest(),
          'replacements': changes}
with (before.parent/'computation_polish_v1.json').open('x') as f:
    json.dump(record,f,indent=2)
    f.write('\n')
print(json.dumps(record,indent=2))
