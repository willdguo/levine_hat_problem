"""Portable proof-only component for the central coefficient band."""
from fractions import Fraction
import hashlib
import importlib.util
from pathlib import Path

DIRECTORY = Path(__file__).resolve().parent
PIN = "51b697fce5d26401c8dc0ab347434a75cc94a484"
CORE_SHA256 = "0b43c2e0cc516d9e0d7e703cc86d1934957e52903f4c3e278e9051405fd37657"


def _replay(experiments, profiles, *, geometry_only=False):
    if not __debug__:
        raise RuntimeError("The exact verifier requires Python assertions.")
    core_path = DIRECTORY / "replay_core.py"
    if hashlib.sha256(core_path.read_bytes()).hexdigest() != CORE_SHA256:
        raise ValueError("Central verifier source digest mismatch")
    spec = importlib.util.spec_from_file_location("packed_central_core", core_path)
    core = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(core)
    row_paths = {name: DIRECTORY / "rows" / (name + ".py") for name in core.ROWS}
    return core.replay(Path(experiments), profiles, row_paths=row_paths,
                       packet_path=DIRECTORY / "central_bridge.json.gz",
                       geometry_only=geometry_only)


def verify(experiments, profiles):
    """Reprice every selected dual and check the closed M and density cover."""
    if profiles is None or len(profiles) != 5:
        raise ValueError("Pass the five profiles prepared by the checkpoint verifier.")
    result = _replay(experiments, profiles)
    assert result["signed_ceiling"] == Fraction(62839999, 100000000)
    return {
        "pin": PIN,
        "target": str(result["signed_ceiling"]),
        "domain": ["17/20", "173/200"],
        "bands": {
            "central": {
                "leaf_count": result["leaf_count"],
                "method_counts": result["method_counts"],
                "largest_numeric": str(result["max_native_upper"]),
                "largest_local": str(result["max_local_upper"]),
            }
        },
    }
