"""Regenerate every graph record and check the unrestricted upper bound."""

from collections import Counter
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
from tempfile import TemporaryDirectory
import re
import subprocess
import sys


HERE = Path(__file__).resolve().parent
RANGES = ((0, 1663), (1664, 7615), (7616, 9000), (9001, 10156))


def run(*args, **kwargs):
    return subprocess.run([str(s) for s in args], check=True, **kwargs)


def verify(folder):
    names = ("quotient_catalogue", "raw_exteriors", "high_ranks", "five_buckets")
    def compile_one(name):
        run("c++", "-std=c++17", "-O3", HERE / f"{name}.cpp", "-o", folder / name)
    with ThreadPoolExecutor(max_workers=3) as pool:
        list(pool.map(compile_one, names))
    catalogue = folder / "quotients.txt"
    with catalogue.open("w") as out:
        run(folder / "quotient_catalogue", stdout=out, stderr=subprocess.PIPE)
    ranks = []
    for record in catalogue.read_text().splitlines():
        r, weight, *basis = map(int, record.split())
        assert r == len(basis)
        if r >= 8:
            assert 160 * weight >= 533 * (1 << r)
        ranks.append(r)
    assert ranks == sorted(ranks) and len(ranks) == 10445
    assert Counter(ranks) == {1:12, 2:130, 3:1522, 4:5952, 5:2541, 6:269, 7:18, 8:1}
    assert RANGES[0][0] == 0 and all(a[1]+1 == b[0] for a,b in zip(RANGES, RANGES[1:]))
    assert RANGES[-1][1]+1 == sum(r<=5 for r in ranks)
    print("10,445 quotient-space orbits generated. The unique rank-eight orbit clears the cutoff.", flush=True)

    def scan(bounds):
        first, last = bounds
        result = subprocess.run([str(folder/"raw_exteriors"), str(catalogue),
                                 str(HERE/"raw_weights.txt"), str(first), str(last), "15"],
                                capture_output=True, text=True)
        records = [tuple(map(int,line.split())) for line in result.stdout.splitlines()]
        match = re.search(r"unresolved (\d+)\s*\Z", result.stderr)
        if not match or int(match.group(1)) != len(records) or result.returncode != int(bool(records)):
            raise RuntimeError(f"Raw enumeration failed in {bounds}: {result.stderr[-300:]}")
        return records

    with ThreadPoolExecutor(max_workers=3) as pool:
        high = pool.submit(run, folder/"high_ranks", catalogue, capture_output=True, text=True)
        buckets = pool.submit(run, folder/"five_buckets", capture_output=True, text=True)
        scans = list(pool.map(scan, RANGES))
        high_out = high.result().stdout
        bucket_out = buckets.result().stdout
    assert high_out == "1669715 post-minor cut spaces, zero signed survivors\n"
    print(high_out, end="")
    observed = Counter(row for group in scans for row in group)
    assert len(scans[0]) == 104 and sum(map(len, scans[1:])) == 3
    comparison = folder / "residual_records.txt"
    comparison.write_text("".join(" ".join(map(str, row)) + "\n" for row in observed.elements()))
    sys.stdout.flush()
    run(sys.executable, "-I", "-B", HERE / "verify_shapes.py", comparison)
    print(bucket_out, end="", flush=True)
    run(sys.executable, "-I", "-B", HERE / "verify_triangle.py")
    run(sys.executable, "-I", "-B", HERE / "verify_original_triangles.py")
    run(sys.executable, "-I", "-B", HERE / "verify_projected.py")
    run(sys.executable, "-I", "-B", HERE / "verify_bound.py")


if __name__ == "__main__":
    with TemporaryDirectory() as temporary:
        verify(Path(temporary))
