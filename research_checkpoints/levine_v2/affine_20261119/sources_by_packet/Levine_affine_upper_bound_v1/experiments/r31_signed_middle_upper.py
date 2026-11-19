"""Verify all exterior densities for the signed-score ceiling on 0.84 <= M <= 0.865."""
from fractions import Fraction
import gzip
import hashlib
import json
from pathlib import Path

import r26_adaptive_dense as replay
import r26_conditional_verify as base
import r26_dense_asymmetric as asymmetric


CERTIFICATE = Path(__file__).with_suffix('.json.gz')
DIGEST = '72ac7d2f14dc28349ab6a3879846e752742c0af9d319a8b1c3e54979f1c6c491'
TARGET = Fraction(1257, 2000)


def verify():
    data = CERTIFICATE.read_bytes()
    assert hashlib.sha256(data).hexdigest() == DIGEST
    records = json.loads(gzip.decompress(data))
    raw, marks = base.global_lp.setup()
    count, bound = replay.run(
        raw, marks, base.outer.profiles(), base.conditional.profiles(extended=True),
        asymmetric.profiles(), False, records, 8400, 8650, premise=TARGET, limit=TARGET,
        allow_overlaps=True,
    )
    assert count == 1536 and bound == Fraction(44226744265021, 70368744177664)
    return count, bound


if __name__ == '__main__':
    print('Verified dense signed-score rectangles', *verify(), flush=True)
