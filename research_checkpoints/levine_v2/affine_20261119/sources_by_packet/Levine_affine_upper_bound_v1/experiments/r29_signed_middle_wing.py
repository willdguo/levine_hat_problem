"""Replay the dense signed-score ceiling from coefficient 89/100 through 114/125."""
from fractions import Fraction
import gzip
import hashlib
import json
from pathlib import Path

import r26_adaptive_dense as replay
import r26_conditional_verify as base
import r26_dense_asymmetric as asymmetric


CERTIFICATE = Path(__file__).with_suffix('.json.gz')
DIGEST = 'd811feb58bf5bf20bb834216ed7beaf1c18ff5fb333830d7d4cda4a2fbb6382d'
TARGET = Fraction(1257, 2000)


def verify():
    data = CERTIFICATE.read_bytes()
    assert hashlib.sha256(data).hexdigest() == DIGEST
    records = json.loads(gzip.decompress(data))
    raw, marks = base.global_lp.setup()
    count, bound = replay.run(
        raw, marks, base.outer.profiles(), base.conditional.profiles(extended=True),
        asymmetric.profiles(), False, records, 8900, 9120, premise=TARGET, limit=TARGET,
    )
    assert count == 182 and bound == Fraction(88453414080555, 140737488355328)
    return count, bound


if __name__ == '__main__':
    print('Verified dense signed-score rectangles', *verify(), flush=True)
