"""Proof-only central band, 17/20 <= M <= 173/200, at signed score 201/320."""
from fractions import Fraction
from hashlib import sha256
import importlib.util
import json
from pathlib import Path

DIRECTORY=Path(__file__).resolve().parent
PIN='51b697fce5d26401c8dc0ab347434a75cc94a484'
CORE_SHA='1cd4b27aa16f24e0a8b5b5a30f5a1c2e4b0770c93521975e7729da90a902da48'
RECEIPT_SHA='d772c90eda2be0ad7c1bc710e9b542b72b59b559b9aef503642ebc962cdd945e'
SUMS_SHA='316ff9831632a452423ad4d258f32e0ebfbeb1fb64fb01be170e9236c65602b3'
TARGET=Fraction(201,320)

def pinned(path,expected):
    data=path.read_bytes()
    if sha256(data).hexdigest()!=expected:
        raise ValueError(f"SHA-256 mismatch for central proof file {path.name}")
    return data

def verify(experiments,profiles):
    """Use the pinned experiments directory and the five native baseline profiles."""
    if not __debug__:
        raise RuntimeError("The native exact checker requires Python assertions.")
    if profiles is None or len(profiles)!=5:
        raise ValueError("Supply the five checkpoint profiles.")
    proof=DIRECTORY/'proof'
    receipt=json.loads(pinned(proof/'strict_replay_receipt.json',RECEIPT_SHA))
    assert receipt['source']==PIN and receipt['leaves']==602 and receipt['exit_code']==0 and receipt['closed_cover']
    assert receipt['verifier_sha']==CORE_SHA and receipt['manifest_sha']==SUMS_SHA
    assert Fraction(receipt['signed_premise'])==Fraction(receipt['signed_upper'])==TARGET
    sums=json.loads((proof/'source_checksums.json').read_bytes())
    assert sums['source_sha256']==SUMS_SHA and sha256(sums['sha256sums'].encode()).hexdigest()==SUMS_SHA
    core_path=proof/'core'/'replay_core.py'
    pinned(core_path,CORE_SHA)
    spec=importlib.util.spec_from_file_location('packed_central_201_320_core',core_path)
    core=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(core)
    assert (core.PACKET_SHA,core.PROFILE_SHA)==(receipt['proof_sha'],receipt['source_profiles_sha256'])
    row_paths={name:DIRECTORY/'rows'/(name+'.py') for name in core.ROWS}
    result=core.replay(Path(experiments),profiles,row_paths=row_paths,packet_path=DIRECTORY/'central_201_320.json.gz')
    assert result['leaf_count']==receipt['leaves'] and result['signed_ceiling']==TARGET
    assert result['max_local_upper']==Fraction(receipt['max_exact_comparison'])
    return dict(pin=PIN,target=str(TARGET),domain=['17/20','173/200'],bands={
        'central':dict(leaf_count=result['leaf_count'],method_counts=result['method_counts'],
                       largest_numeric=str(result['max_native_upper']),largest_local=str(result['max_local_upper']))})
