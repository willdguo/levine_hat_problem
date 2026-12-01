"""Export the frozen 201/320 central component. No solver or price evaluation."""
from fractions import Fraction
from pathlib import Path
from hashlib import sha256
from collections import Counter
import gzip
import json

HERE=Path(__file__).resolve().parent
DEST=HERE.parent/'central_bands'
ROUTE=HERE.parents[1]
SOURCE=ROUTE/'matched/third/proof_packet_201_320'
PIN='51b697fce5d26401c8dc0ab347434a75cc94a484'
SUMS='316ff9831632a452423ad4d258f32e0ebfbeb1fb64fb01be170e9236c65602b3'
RECEIPT='d772c90eda2be0ad7c1bc710e9b542b72b59b559b9aef503642ebc962cdd945e'

def digest(data):
    return sha256(data).hexdigest()

def emit(path,value):
    path.write_text(json.dumps(value,indent=2,sort_keys=True)+'\n')

def main():
    receipt_path=SOURCE.parent/'strict_replay_receipt.json'
    receipt_bytes=receipt_path.read_bytes()
    assert digest(receipt_bytes)==RECEIPT
    receipt=json.loads(receipt_bytes)
    assert receipt['source']==PIN and receipt['leaves']==602 and receipt['exit_code']==0 and receipt['closed_cover']
    assert Fraction(receipt['signed_premise'])==Fraction(receipt['signed_upper'])==Fraction(201,320)
    assert receipt['manifest_sha']==SUMS
    checksum_bytes=(SOURCE/'SHA256SUMS').read_bytes()
    assert digest(checksum_bytes)==SUMS
    pinned={}
    for line in checksum_bytes.decode().splitlines():
        expected,rel=line.split(None,1);src=ROUTE/rel
        assert digest(src.read_bytes())==expected,rel
        pinned[rel]=expected
    assert len(pinned)==20
    (DEST/'proof'/'core').mkdir(parents=True,exist_ok=True)
    (DEST/'rows').mkdir(exist_ok=True)
    emit(DEST/'proof'/'source_checksums.json',dict(source_sha256=SUMS,sha256sums=checksum_bytes.decode()))
    (DEST/'proof'/'strict_replay_receipt.json').write_bytes(receipt_bytes)
    for rel,out in ((SOURCE/'verify.py','proof/core/replay_core.py'),
                    (SOURCE/'central_201_320.json.gz','central_201_320.json.gz')):
        b=rel.read_bytes();expected=receipt['verifier_sha' if rel.suffix=='.py' else 'proof_sha']
        assert digest(b)==pinned[rel.relative_to(ROUTE).as_posix()]==expected
        (DEST/out).write_bytes(b)
    modules=['matched/matched_rows.py','matched/kernel_count_rows.py','dual_search/lex_counts.py',
             'matched/raw_rooted.py','matched/third/experimental/unsigned_pay.py',
             'far/middle_third/oriented_rows.py','wings/third/kernel_pair_charge.py']
    for source in modules:
        b=(ROUTE/source).read_bytes();assert digest(b)==pinned[source]
        (DEST/'rows'/Path(source).name).write_bytes(b)
    payload=json.loads(gzip.decompress((DEST/'central_201_320.json.gz').read_bytes()))
    leaves=payload['leaves'];bp=Counter(x['bits'] for x in leaves if x['method']!='paid')
    assert bp=={22:128,30:87}
    assert set(range(len(payload['duals'])))=={x['dual'] for x in leaves if 'dual'in x}
    assert set(range(len(payload['parts'])))=={i for z in payload['duals'] for i in z}
    names=['verify.py','proof/core/replay_core.py','proof/source_checksums.json','proof/strict_replay_receipt.json',
           'central_201_320.json.gz',*['rows/'+Path(z).name for z in modules]]
    result=dict(entry='verify.py',call='verify(experiments,profiles)',source=PIN,target='201/320',domain=['17/20','173/200','1/2','1'],
                counts=Counter(x['method'] for x in leaves),numeric_multiplier_bit_counts=bp,
                native_archive=payload['archive']+'.json.gz',native_archive_sha=payload['archive_sha'],
                inherited_profile_sha=receipt['source_profiles_sha256'],source_checksums_sha=SUMS,
                all_source_files_checked=len(pinned),strict_replay_receipt_sha=RECEIPT,
                files={name:digest((DEST/name).read_bytes()) for name in sorted(names)})
    emit(DEST/'MANIFEST.json',result)
    print('component SHA',digest((DEST/'MANIFEST.json').read_bytes()),'bytes',
          sum((DEST/name).stat().st_size for name in names+['MANIFEST.json']),flush=True)

if __name__=='__main__':main()
