"""Record the completed endpoint, its full clean proof transcript and distributed bytes."""
from pathlib import Path
from hashlib import sha256
from io import BytesIO
from zipfile import ZipFile
import json,base64,re,subprocess

ROOT=Path(__file__).resolve().parent
def H(data):return sha256(data).hexdigest()
def main():
    source=(ROOT/'levine-bound.tex').read_bytes()
    blob=base64.b64decode(b''.join(ln[7:] for ln in source.splitlines() if ln.startswith(b'%B64PY ')))
    assert H(blob).encode() in next(ln for ln in source.splitlines() if ln.startswith(b'%RUNPY: '))
    z=ZipFile(BytesIO(blob))
    expected={n:json.loads(z.read(n)) for n in ('high_expected.json','low_expected.json')}
    assert expected['low_expected.json']['triangle_supports']==59 and expected['high_expected.json']['surviving_physical_orientations']==0
    paths=['replay-fresh.log','replay-output.log']
    for p in paths:
        s=(ROOT/p).read_text()
        assert s.splitlines()[-1]=='Full replay passed. Probability upper 17113/48768 gap 221/243840'
        for line in ['Cycle tie rule (2, 4) at most 77861/195072','Cycle tie rule (4, 4) at most 77221/195072','Regenerating release_4921_standard.jsonl','Regenerating release_4921_overlaps.jsonl']:
            assert line in s
    text=(ROOT/paths[0]).read_text()
    assert 'Generating rank 1-5 physical census and all 59 triangle comparisons' in text and 'Generating rank 6-8 physical census' in text
    assert '13849333' in text and '7298174' in text and '77128' in text
    pgs=int(re.search(r'^Pages:\s*(\d+)\s*$',subprocess.check_output(['pdfinfo',str(ROOT/'levine-bound.pdf')],text=True),re.M).group(1))
    assert pgs==7
    result=dict(source='5e7b1d9b10fa7c5c2ac3071fe28c6593526b80b4',cutoff='4921/1524',signed_upper='4921/12192',upper='17113/48768',
                lower='7/20',gap='221/243840',pages=pgs,tex_sha256=H(source),pdf_sha256=H((ROOT/'levine-bound.pdf').read_bytes()),
                payload_sha256=H(blob),supplement_sha256={n:H(z.read(n)) for n in z.namelist()},native_censuses=expected,
                clean_receipt=paths[0],clean_status='passed',receipts_sha256={p:H((ROOT/p).read_bytes()) for p in paths})
    dst=ROOT/'RELEASE.json';tmp=dst.with_suffix('.tmp');tmp.write_text(json.dumps(result,indent=2)+'\n');tmp.replace(dst)
    print('Sealed',H(dst.read_bytes()))
if __name__=='__main__':main()
