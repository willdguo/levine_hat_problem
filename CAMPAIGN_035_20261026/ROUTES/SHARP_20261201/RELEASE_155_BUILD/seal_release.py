"""Bind the successful fresh replay, exact script payload and typeset files to one receipt."""
from pathlib import Path
from hashlib import sha256
from io import BytesIO
from zipfile import ZipFile
import base64
import json
import re
import subprocess

HERE=Path(__file__).resolve().parent
def digest(b):return sha256(b).hexdigest()
def main():
    tex=(HERE/'levine-bound.tex').read_bytes()
    pdf=(HERE/'levine-bound.pdf').read_bytes()
    payload=base64.b64decode(b''.join(ln[7:] for ln in tex.splitlines() if ln.startswith(b'%B64PY ')))
    assert digest(payload).encode() in next(ln for ln in tex.splitlines() if ln.startswith(b'%RUNPY: '))
    files=ZipFile(BytesIO(payload))
    fields=[(n,digest(files.read(n))) for n in files.namelist()]
    expected=json.loads(files.read('verified.json'))
    fresh=HERE/'replay-fresh-539.log';check=HERE/'replay-output-539.log'
    final_line='Full replay passed. Probability upper 539/1536 gap 7/7680'
    for log in (fresh,check):
        s=log.read_text()
        assert s.splitlines()[-1]==final_line
        assert 'Cycle tie rule (2, 4) at most 613/1536' in s and 'Cycle tie rule (4, 4) at most 19/48' in s
        assert 'Repricing product_standard.jsonl' in s and 'Repricing product_overlaps.jsonl' in s
    for stage in ('catalogue_quotients','catalogue_graphs','catalogue_gradients','catalogue_covers'):
        assert 'Computing '+stage in fresh.read_text()
    assert expected['cutoff']=='155/48' and expected['classes_above_cutoff']==14
    assert expected['additional_low_prices']==['239/76','205/64']
    pages=int(re.search(r'^Pages:\s*(\d+)$',subprocess.check_output(['pdfinfo',str(HERE/'levine-bound.pdf')],text=True),re.M)[1]);assert pages==7
    result=dict(target='7/20',upper='539/1536',gap='7/7680',score_ceiling='155/48',cutoff='155/48',source=expected['pin'],article_pages=pages,
                proof=digest(tex),pdf=digest(pdf),payload_sha256=digest(payload),payload_members=dict(fields),native_catalogue=expected,
                clean_receipt=fresh.name,clean_status='passed',clean_receipt_sha256=digest(fresh.read_bytes()),crosscheck=check.name,crosscheck_sha256=digest(check.read_bytes()))
    dest=HERE/'RELEASE.json';tmp=dest.with_suffix('.tmp');tmp.write_text(json.dumps(result,indent=2)+'\n');tmp.replace(dest)
    print('Sealed final combined native and analytical replay',digest(dest.read_bytes()))

if __name__=='__main__':main()
