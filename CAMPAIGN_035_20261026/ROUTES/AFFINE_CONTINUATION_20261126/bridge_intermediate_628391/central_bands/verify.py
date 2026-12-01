"""Portable central-band certificate at an intermediate ceiling."""
from fractions import Fraction
import hashlib
import importlib.util
from pathlib import Path

DIRECTORY=Path(__file__).resolve().parent
PIN="51b697fce5d26401c8dc0ab347434a75cc94a484"
CORE="8a6ee3c1db12139af944ba1fe93812dc25f1d6f7a22766386a2f194c8db29f00"


def _replay(experiments,profiles,*,geometry_only=False,progress=None):
    if not __debug__:
        raise RuntimeError("Enable Python assertions for the exact verifier.")
    file=DIRECTORY/"replay_core.py"
    if hashlib.sha256(file.read_bytes()).hexdigest()!=CORE:
        raise ValueError("Central verifier source digest mismatch")
    spec=importlib.util.spec_from_file_location("central_intermediate_core",file)
    core=importlib.util.module_from_spec(spec)
    spec.loader.exec_module(core)
    modules={name:DIRECTORY/"rows"/(name+".py") for name in core.ROWS}
    return core.replay(Path(experiments),profiles,row_paths=modules,packet_path=DIRECTORY/"central_628391.json.gz",
                       geometry_only=geometry_only,progress=progress)


def verify(experiments,profiles,*,progress=None):
    if profiles is None or len(profiles)!=5:
        raise ValueError("Pass the five native profile objects from the verified checkpoint.")
    result=_replay(experiments,profiles,progress=progress)
    limit=Fraction(628391,1000000)
    assert result["signed_ceiling"]<=limit
    return {"pin":PIN,"target":str(limit),"pricing_premise":"201/320","domain":["17/20","173/200"],
            "bands":{"central":{"leaf_count":result["leaf_count"],"method_counts":result["method_counts"],
                                "largest_numeric":str(result["max_native_upper"]),
                                "largest_local":str(result["max_local_upper"]),
                                "signed_ceiling":str(result["signed_ceiling"])}}}
