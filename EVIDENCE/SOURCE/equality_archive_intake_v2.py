"""Bounded archive/text intake only; never imports or executes supplied proof code."""
from pathlib import Path
import hashlib
import json
import re
import signal
import tarfile
import time

BASE = Path('/Users/williamguo/Documents/codex/Levine Hat Problem')
OUT = BASE / 'EVIDENCE/SOURCE/equality_archive_intake_v2'
LOG = BASE / 'EVIDENCE/SOURCE/equality_archive_intake_v2.log'
START = time.monotonic()
TIMEOUT_SECONDS = 45
MAX_MEMBER_BYTES = 2_000_000
MAX_TOTAL_TEXT_BYTES = 10_000_000
SUFFIXES = {'.md', '.cpp', '.py', '.out', '.cert', '.witness', '.log', '.txt', '.json', '.tex', '.sha256', '.tsv', '.sh'}
PATTERN = re.compile(r'171|equality|equal_target|witness|attain|terminal|partition|prefix', re.I)

def timeout(*_):
    raise TimeoutError('source intake reached 45-second timeout')

signal.signal(signal.SIGALRM, timeout)
signal.alarm(TIMEOUT_SECONDS)
OUT.mkdir(exist_ok=False)
manifest = []
matches = []
listing = []
total_bytes = 0

def consume(origin, data, extracted=None):
    global total_bytes
    if len(data) > MAX_MEMBER_BYTES:
        raise ValueError(f'oversize text input: {origin}')
    total_bytes += len(data)
    if total_bytes > MAX_TOTAL_TEXT_BYTES:
        raise ValueError('total text intake exceeded cap')
    decoded = data.decode('utf-8')
    manifest.append({'input': origin, 'bytes': len(data), 'sha256': hashlib.sha256(data).hexdigest(), 'lines': len(decoded.splitlines()), 'extracted': extracted})
    for number, line in enumerate(decoded.splitlines(), 1):
        if PATTERN.search(line):
            matches.append(f'{origin}:{number}:{line}')
    return decoded

with LOG.open('w') as log:
    try:
        print(f'operation=source text intake; timeout_seconds={TIMEOUT_SECONDS}; max_member_bytes={MAX_MEMBER_BYTES}; max_total_text_bytes={MAX_TOTAL_TEXT_BYTES}', file=log, flush=True)
        explicit = [BASE / 'STATEMENT.md', BASE / 'EVIDENCE/SOURCE/original_text_v1.txt', BASE / 'EVIDENCE/SOURCE/weak_text_v1.txt']
        bundled = [p for p in sorted((BASE / 'PROOF_WEAK').rglob('*')) if p.is_file() and 'audits' not in p.parts and p.suffix in SUFFIXES]
        for path in explicit + bundled:
            consume(str(path.relative_to(BASE)), path.read_bytes())
        archives = sorted((BASE / 'PROOF_WEAK').rglob('*.tar'))
        for archive in archives:
            archive_origin = str(archive.relative_to(BASE))
            raw = archive.read_bytes()
            listing.append({'archive': archive_origin, 'archive_bytes': len(raw), 'archive_sha256': hashlib.sha256(raw).hexdigest()})
            with tarfile.open(archive, mode='r:') as tf:
                for index, member in enumerate(tf.getmembers()):
                    row = {'archive': archive_origin, 'member': member.name, 'bytes': member.size, 'type': str(member.type), 'content_read': False}
                    listing.append(row)
                    # Archive paths never control output paths. Only bounded, regular text members are read.
                    if not member.isfile() or Path(member.name).suffix not in SUFFIXES or 'audits' in Path(member.name).parts:
                        continue
                    if member.size > MAX_MEMBER_BYTES:
                        row['exclusion_reason'] = 'metadata only: exceeds 2,000,000-byte per-member text cap'
                        continue
                    data = tf.extractfile(member).read(MAX_MEMBER_BYTES + 1)
                    origin = archive_origin + '::' + member.name
                    dest = OUT / f'{archive.parent.name}__{index:04d}__{Path(member.name).name}'
                    decoded = consume(origin, data, str(dest.relative_to(BASE)))
                    dest.write_text(decoded)
                    row['content_read'] = True
        (OUT / 'input_manifest.json').write_text(json.dumps(manifest, indent=2) + '\n')
        (OUT / 'archive_listing.json').write_text(json.dumps(listing, indent=2) + '\n')
        (OUT / 'keyword_matches.txt').write_text('\n'.join(matches) + '\n')
        print(f'status=complete; files_and_members={len(manifest)}; total_text_bytes={total_bytes}; keyword_matches={len(matches)}; runtime_seconds={time.monotonic()-START:.6f}', file=log, flush=True)
    except BaseException as exc:
        print(f'status=failed; exception={exc!r}; runtime_seconds={time.monotonic()-START:.6f}', file=log, flush=True)
        raise
    finally:
        signal.alarm(0)

print(LOG.read_text(), end='')
