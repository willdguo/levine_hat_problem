from fractions import Fraction as F
from pathlib import Path
import gzip, json, sys
sys.path.insert(0, str(Path(sys.argv[1]).resolve()))
import r26_adaptive_dense as cert
import r26_conditional_verify as base
import r26_dense_asymmetric as asym
import r26_high_moments as geom

t = F(62849999, 10**8)
archives = [
    ("r31_signed_middle_upper", 8500, 8650, 854, True),
    ("r31_signed_upper_wing", 8650, 8900, 590, True),
    ("r29_signed_middle_wing", 8900, 9120, 182, False),
    ("r28_signed_dense_wing", 9120, 9440, 276, False),
]
profiles = (*base.global_lp.setup(), base.outer.profiles(),
            base.conditional.profiles(extended=True), asym.profiles())

def check(records):
    n, upper = cert.run(*profiles, False, records, premise=t,
                        limit=t, check_geometry=False)
    assert n == len(records) and upper <= t
    print(n, upper, flush=True)

for name, lo, hi, count, overlaps in archives:
    path = Path(sys.argv[1]) / (name + ".json.gz")
    records = json.loads(gzip.decompress(path.read_bytes()))
    records = {k: v for k, v in records.items()
               if geom.rectangle(k)[1] > lo and geom.rectangle(k)[0] < hi}
    assert len(records) == count
    geom.check_cover([geom.rectangle(k) for k in records], t, lo, hi,
                     allow_overlaps=overlaps)
    if lo == 8500:
        def needs_dual(key):
            l, r, p, q = geom.rectangle(key)
            return 1-F(l,20000)+F(5,8)+(1-p)/2 > 2*t
        records = {k: v for k, v in records.items() if needs_dual(k)}
        assert len(records) == 455
    check(records)

ends = [F(z, 16) for z in range(8, 14)]
extra = {f"9420/9441/{p}/{q}": records[f"9420/9440/{p}/{q}"]
         for p, q in zip(ends, ends[1:])}
check(extra)
assert F(20051, 32000) < t and F(100559, 160000) < t
