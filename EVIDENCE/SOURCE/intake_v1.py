"""Family SOURCE. Plan: PDF text/metadata extraction <15s, each subprocess timeout 20s; one-page render <10s, timeout 20s. This is read-only source intake, not a mathematical computation."""
from pathlib import Path
import subprocess, hashlib, json

root = Path(__file__).resolve().parents[2]
out = root / 'EVIDENCE' / 'SOURCE'
records = []
with (out / 'intake_v1.log').open('w') as log:
    for key, rel in [('weak', 'proof_weak.pdf'), ('original', 'PROOF_WEAK/source/levine_hat_improved_upper.pdf')]:
        source = root / rel
        records.append({'source': rel, 'sha256': hashlib.sha256(source.read_bytes()).hexdigest()})
        info = subprocess.run(['pdfinfo', str(source)], capture_output=True, text=True, timeout=20, check=True)
        (out / f'{key}_metadata_v1.txt').write_text(info.stdout)
        text_run = subprocess.run(['pdftotext', '-layout', str(source), str(out / f'{key}_text_v1.txt')], capture_output=True, text=True, timeout=20, check=True)
        log.write(f'{key}: metadata and text extraction passed\n')
    render = subprocess.run(['pdftoppm', '-f', '1', '-singlefile', '-scale-to', '1400', '-png', str(root / 'proof_weak.pdf'), str(out / 'weak_page1_v1')], capture_output=True, text=True, timeout=20, check=True)
    log.write('weak first-page render passed\n')
(out / 'source_manifest_v1.json').write_text(json.dumps(records, indent=2) + '\n')
