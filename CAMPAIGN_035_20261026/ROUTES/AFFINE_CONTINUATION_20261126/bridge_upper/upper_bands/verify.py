"""Verify the signed threshold 62839999/100000000 for 173/200 <= M <= 89/100.

The outer driver supplies the experiments directory of the pinned affine
checkpoint and its newly reconstructed (raw, marks, outer, conditional,
asymmetric) profile tuple. None of the calculations below invokes a solver.
"""
from collections import Counter
from fractions import Fraction
from functools import lru_cache
import gzip
import importlib.util
import hashlib
import json
from pathlib import Path
import sys
from zipfile import ZipFile

HERE = Path(__file__).resolve().parent


def _helper(name):
    spec = importlib.util.spec_from_file_location("upper_band_" + name, HERE / (name + ".py"))
    module = importlib.util.module_from_spec(spec)
    previous = sys.dont_write_bytecode
    try:
        sys.dont_write_bytecode = True
        spec.loader.exec_module(module)
    finally:
        sys.dont_write_bytecode = previous
    return module


count_rows = _helper("count_rows")
density_rows = _helper("density_rows")
lex_rows = _helper("lex_rows")
matched_rows = _helper("matched_rows")

TARGET = Fraction(62839999, 100000000)
ARCHIVE_NAME = "r31_signed_upper_wing.json.gz"
ARCHIVE_SHA256 = "65e41ca37aff6b8bb42c07a7f685a7c2f91fd0faad8b0e1cc611c47d62b435a0"
SELECTION_SHA256 = "5b6c1b40c0be458ae2d5e0a80e105cf3deb894755b0ab1571fb7304cdce1ab24"
CERTIFICATE_SHA256 = "7995bcd33f67bec46e709b5b216829abe6a5ba556cd47d1301e4d0c488a4ecab"
COUNTS = {"paid": 285, "thin": 17, "archive": 95, "native": 14,
          "matched": 45, "rich": 255, "density": 136}


def _analytic(left, low_density, high_density):
    thin = Fraction(313, 500) + (high_density - Fraction(1, 2)) / 4
    paid = Fraction(17, 16) - (Fraction(left, 10000) + low_density) / 4
    method = "thin" if thin <= paid else "paid"
    return max(Fraction(5, 8), min(thin, paid)), method


def _rich_system(system, mode, m, n, p, q, base, np):
    if mode in (36, 40, 41):
        system = matched_rows.augment_native(system, mode, m, n, p, q, TARGET)
    else:
        assert mode == 25

    global_matrix, limits, blocks, *rest = system
    thinning = np.zeros((1, global_matrix.shape[1]), dtype=np.int64)
    thinning[0, 20] = base.COEFFICIENT
    for k in range(5):
        thinning[0, k] = base.lower_integer(-Fraction(k, 16))
    global_matrix = np.vstack((global_matrix, thinning))
    limits = np.r_[limits, base.upper_integer(Fraction(501, 1000))]

    if mode == 25:
        # In higher modes this physical row is already inside the matched system.
        with_paid = []
        for block in blocks:
            paid = np.zeros((1, block.shape[1]), dtype=np.int64)
            for k in range(5):
                paid[0, k] = base.lower_integer(min(
                    k*x + (4-k)*(1-x)/2 - Fraction(5, 2) for x in (m, n)))
                paid[0, 15+k] = -base.COEFFICIENT
            with_paid.append(np.vstack((block, paid)))
        blocks = with_paid

    system = (global_matrix, limits, blocks, *rest)
    system = count_rows.augment_native(system, p, q, m)
    return lex_rows.augment(system, m, n, p, q)


def verify(experiments, profiles):
    """Return the exact upper-band summary after checking the whole rectangle."""
    if not __debug__:
        raise RuntimeError("The pinned native verifier requires Python assertions.")
    path = Path(experiments).resolve(strict=True)
    if str(path) not in sys.path:
        sys.path.insert(0, str(path))
    import numpy as np
    import r26_adaptive_dense as native
    import r26_conditional_verify as base
    for module in (native, base, native.refined, native.cover):
        assert Path(module.__file__).resolve().parent == path
    raw, marks, outer, conditional, asymmetric = profiles

    archived_bytes = (path / ARCHIVE_NAME).read_bytes()
    assert hashlib.sha256(archived_bytes).hexdigest() == ARCHIVE_SHA256
    original = json.loads(gzip.decompress(archived_bytes))
    assert len(original) == 590
    bounds = {key: native.cover.rectangle(key) for key in original}
    native.cover.check_cover(bounds.values(), TARGET, 8650, 8900, allow_overlaps=True)

    @lru_cache(maxsize=3)
    def context(left, right, mode, width):
        m, n = Fraction(left, 10000), Fraction(right, 10000)
        return native.refined.prepare(raw, marks, outer, conditional, asymmetric,
                                      m, n, width, mode)

    maxima = []
    certificate_path = HERE / "certificates.zip"
    assert hashlib.sha256(certificate_path.read_bytes()).hexdigest() == CERTIFICATE_SHA256
    with ZipFile(certificate_path) as bundle:
        names = bundle.namelist()
        assert len(names) == len(set(names))
        meta = json.loads(bundle.read("leaves.json"))
        leaves = meta["leaves"]
        assert meta["selection_sha256"] == SELECTION_SHA256
        assert Fraction(meta["target"]) == TARGET
        expected_helpers = {"matched_rows.py", "count_rows.py", "lex_rows.py", "density_rows.py"}
        assert set(meta["helpers"]) == expected_helpers
        for filename, digest in meta["helpers"].items():
            assert hashlib.sha256((HERE / filename).read_bytes()).hexdigest() == digest
        assert Counter(item["method"] for item in leaves) == COUNTS
        expected = {"leaves.json"} | {"duals/"+item["dual"]+".json.gz"
                                      for item in leaves if "dual" in item}
        assert set(names) == expected

        rectangles = []
        for item in leaves:
            l, r = item["l"], item["r"]
            p, q = Fraction(item["p"]), Fraction(item["q"])
            ol, oright, op, oq = bounds[item["key"]]
            assert 8650 <= ol <= l < r <= oright <= 8900
            assert Fraction(1, 2) <= op <= p < q <= oq <= 1
            rectangles.append((l, r, p, q))
        native.cover.check_cover(rectangles, TARGET, 8650, 8900, allow_overlaps=True)

        for item, (l, r, p, q) in zip(leaves, rectangles):
            key, method = item["key"], item["method"]
            original_mode, original_width = original[key][0]
            mode = item.get("mode", original_mode)
            width = Fraction(item.get("width", original_width))
            assert ((mode, width) == (original_mode, Fraction(original_width)) or
                    (mode, width) == (36, Fraction(1, 250)))
            if method in ("thin", "paid"):
                assert "dual" not in item
                upper, analytic_method = _analytic(l, p, q)
                assert analytic_method == method
            else:
                m, n = Fraction(l, 10000), Fraction(r, 10000)
                prepared = context(l, r, mode, width)
                parts = native.refined.rows_at(prepared, outer, m, n, p, q, TARGET)
                system = native.refined.matrix(parts, m, n, p, q, TARGET)
                if method == "matched":
                    system = matched_rows.augment_native(system, mode, m, n, p, q, TARGET)
                elif method in ("rich", "density"):
                    system = _rich_system(system, mode, m, n, p, q, base, np)
                    if method == "density":
                        system = density_rows.augment(system, m, n, p, q, lex_rows)
                else:
                    assert method in ("native", "archive")
                if method == "archive":
                    assert "dual" not in item and original[key][1][0] == "dual"
                    dual = original[key][1][1]
                else:
                    digest = item["dual"]
                    data = bundle.read("duals/"+digest+".json.gz")
                    assert hashlib.sha256(data).hexdigest() == digest
                    dual = json.loads(gzip.decompress(data))
                upper = base.certify(system, dual)
            assert upper == Fraction(item["upper"]) <= TARGET, (key, l, r, p, q, upper)
            maxima.append(upper)

    return {"closed_domain": ["173/200", "89/100", "1/2", "1"],
            "target": str(TARGET), "max_upper": str(max(maxima)),
            "leaf_count": len(maxima), "counts": dict(COUNTS)}
