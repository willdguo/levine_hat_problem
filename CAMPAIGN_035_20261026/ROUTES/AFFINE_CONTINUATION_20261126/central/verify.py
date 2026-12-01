"""Replay the unpaid central coefficient slabs at the new signed threshold."""
import fcntl
import gzip
import hashlib
import json
import os
from datetime import datetime, timezone
from fractions import Fraction
from multiprocessing import get_context
from pathlib import Path
import platform
import subprocess
import sys
import tempfile
import time

SOURCE = "51b697fce5d26401c8dc0ab347434a75cc94a484"
CHECKPOINT = "research_checkpoints/levine_v2/affine_20261119"
MANIFEST_SHA = "109e299149be35d64968617a02e2919507fc5816ee4d4ceb9f8685d8574754d0"
TARGET = Fraction(62849999, 100000000)
DEST = Path(__file__).resolve().parent
RECEIPTS = DEST / "receipts"
F = Fraction


def digest(data):
    return hashlib.sha256(data).hexdigest()


def timestamp():
    return datetime.now(timezone.utc).isoformat(timespec="seconds")


def record_event(message):
    line = f"{timestamp()} {message}"
    print(line, flush=True)
    with (DEST / "progress.log").open("a") as stream:
        print(line, file=stream, flush=True)
        os.fsync(stream.fileno())


def atomic_json(path, data):
    with tempfile.NamedTemporaryFile(mode="w", dir=path.parent, delete=False) as stream:
        json.dump(data, stream, indent=2, sort_keys=True)
        stream.write("\n")
        stream.flush()
        os.fsync(stream.fileno())
        tmp = stream.name
    os.replace(tmp, path)


def extract(checkout):
    repo = subprocess.check_output(["git", "rev-parse", "--show-toplevel"],
                                   cwd=DEST, text=True).strip()
    with tempfile.TemporaryFile() as archive:
        subprocess.run(["git", "archive", SOURCE, CHECKPOINT], stdout=archive,
                       cwd=repo, check=True)
        archive.seek(0)
        subprocess.run(["tar", "-xf", "-", "-C", str(checkout)], stdin=archive, check=True)
    root = checkout / CHECKPOINT
    manifest = (root / "SHA256SUMS.json").read_bytes()
    assert digest(manifest) == MANIFEST_SHA
    names = json.loads(manifest)
    for name, expected in names.items():
        assert digest((root / name).read_bytes()) == expected, name
    return root / "sources_by_packet/Levine_affine_upper_bound_v1/experiments", len(names)


def worker(slab):
    rows = groups[slab]
    start = time.monotonic()
    count, bound = replay.run(raw, marks, outer, cond, asym, False, rows,
                              premise=TARGET, limit=TARGET, check_geometry=False)
    assert count == len(rows) and 0 <= bound <= TARGET
    return slab, str(bound), round(time.monotonic() - start, 2)


def main():
    global groups, replay, raw, marks, outer, cond, asym
    if not __debug__:
        raise RuntimeError("The native verifier requires Python assertions.")
    for name in ("OPENBLAS_NUM_THREADS", "VECLIB_MAXIMUM_THREADS", "OMP_NUM_THREADS"):
        os.environ[name] = "1"
    RECEIPTS.mkdir(exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="levine-central-source-") as tmp:
        ex, file_count = extract(Path(tmp))
        sys.path.insert(0, str(ex))
        import numpy
        import r26_adaptive_dense as replay
        import r26_conditional_verify as base
        import r26_dense_asymmetric as asymmetric
        import r31_signed_middle_upper as packet
        from r26_high_moments import rectangle, check_cover

        compressed = packet.CERTIFICATE.read_bytes()
        assert digest(compressed) == packet.DIGEST
        rows = json.loads(gzip.decompress(compressed))
        assert len(rows) == 1536
        cells = [rectangle(key) for key in rows]
        check_cover(cells, TARGET, 8500, 8650, allow_overlaps=True)
        analytic = []
        groups = {}
        for key, proof in rows.items():
            left, right, p, q = rectangle(key)
            if right <= 8500:
                continue
            m = F(left, 10000)
            paid = (1 - m/2 + F(5, 8) + (1-p)/2)/2
            if paid <= TARGET:
                analytic.append(key)
            else:
                groups.setdefault((left, right), {})[key] = proof
        assert len(groups) == 22 and len(analytic) == 399
        assert sum(map(len, groups.values())) == 455
        covered = analytic + [k for group in groups.values() for k in group]
        check_cover([rectangle(k) for k in covered], TARGET, 8500, 8650,
                    allow_overlaps=True)
        base_id = dict(source_git_commit=SOURCE, source_manifest_sha256=MANIFEST_SHA,
                       certificate_sha256=packet.DIGEST, runner_sha256=digest(Path(__file__).read_bytes()),
                       signed_premise=str(TARGET), signed_limit=str(TARGET))
        def metadata(slab):
            keys = sorted(groups[slab])
            return dict(**base_id, slab_endpoints_per_10000=list(slab), keys=keys,
                        native_count=len(keys))

        def path(slab):
            return RECEIPTS / f"{slab[0]}_{slab[1]}.json"

        def read(slab):
            row = json.loads(path(slab).read_text())
            for name, value in metadata(slab).items():
                assert row[name] == value, (slab, name)
            bound = F(row["largest_native_upper"])
            assert 0 <= bound <= TARGET, slab
            return bound

        completed = {slab: read(slab) for slab in groups if path(slab).exists()}
        remaining = sorted(set(groups)-set(completed), key=lambda s: -len(groups[s]))
        record_event(f"Pinned {file_count} source files. Covered 854 cells, including 399 paid. "
                     f"Validated {len(completed)} stored slab receipts. "
                     f"Remaining {len(remaining)} native slabs.")
        if remaining:
            raw, marks = base.global_lp.setup()
            cond = base.conditional.profiles(extended=True)
            outer = base.outer.profiles()
            asym = asymmetric.profiles()
            record_event("Rebuilt all native profiles from the pinned source. Starting two workers.")
            with get_context("fork").Pool(2) as pool:
                for slab, bound, seconds in pool.imap_unordered(worker, remaining):
                    data = dict(**metadata(slab), largest_native_upper=bound, utc=timestamp(),
                                seconds=seconds, python=platform.python_version(), numpy=numpy.__version__)
                    atomic_json(path(slab), data)
                    completed[slab] = read(slab)
                    count = sum(len(groups[s]) for s in completed)
                    record_event(f"{slab}, {len(groups[slab])} native cells, upper {bound}, "
                                 f"{count}/455 complete.")
        assert len(completed) == 22 and sum(len(groups[s]) for s in completed) == 455
        bounds = {slab: read(slab) for slab in groups}
        summary = dict(**base_id, source_manifest_entries=file_count, range=["17/20","173/200"],
                       density_range=["1/2","1"], native_cell_count=455, native_slab_count=22,
                       paid_cell_count=399, largest_native_upper=str(max(bounds.values())),
                       paid_keys=sorted(analytic), receipts_sha256={
                           path(s).name: digest(path(s).read_bytes()) for s in groups})
        atomic_json(DEST / "summary.json", summary)
        record_event(f"All 22 slabs verified. Largest unpaid upper {max(bounds.values())}.")


if __name__ == "__main__":
    with (DEST / "progress.log").open("a") as lock:
        fcntl.flock(lock, fcntl.LOCK_EX | fcntl.LOCK_NB)
        main()
