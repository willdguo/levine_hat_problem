"""Verify all exterior densities for the signed-score ceiling on 0.865 <= M <= 0.89."""
from fractions import Fraction
import gzip
import hashlib
import json
from pathlib import Path

import r26_adaptive_dense as replay
import r26_conditional_verify as base
import r26_dense_asymmetric as asymmetric


CERTIFICATE = Path(__file__).with_suffix('.json.gz')
DIGEST = '65e41ca37aff6b8bb42c07a7f685a7c2f91fd0faad8b0e1cc611c47d62b435a0'
TARGET = Fraction(1257, 2000)


def verify():
    data = CERTIFICATE.read_bytes()
    assert hashlib.sha256(data).hexdigest() == DIGEST
    records = json.loads(gzip.decompress(data))
    raw, marks = base.global_lp.setup()
    count, bound = replay.run(
        raw, marks, base.outer.profiles(), base.conditional.profiles(extended=True),
        asymmetric.profiles(), False, records, 8650, 8900, premise=TARGET, limit=TARGET,
        allow_overlaps=True,
    )
    assert count == 590 and bound == Fraction(88453499478771, 140737488355328)
    return count, bound


if __name__ == '__main__':
    print('Verified dense signed-score rectangles', *verify(), flush=True)
