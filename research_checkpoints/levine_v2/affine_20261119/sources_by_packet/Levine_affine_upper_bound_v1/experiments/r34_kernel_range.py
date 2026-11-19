"""Verify the minimum-kernel obstruction U - lambda < 2M - 3/2 for 3/4 <= M <= 1."""
import gzip
import hashlib
import json
from fractions import Fraction as F
from pathlib import Path

import r26_dense_signed_marks as signed
import r27_sparse_marked_line as marked
import r29_maximum_line_hyperplanes as history
import r31_kernel_minimum as kernel
import r33_kernel_equality as parity
import r33_kernel_signed as oriented


REGION = (F(3, 4), F(1), F(-1), F(1), F(1, 10))
DIGEST = 'b9476fa41f02963cba8ff6dac3de79e78899c4199ea023a19038e4f65264285b'


def verify(flags=None, charts=None):
    for source, cap in ((signed.SIGNED, signed.SIGNED_CAP), (signed.CENTERED, signed.CENTER_CAP)):
        signed.verify(source, F(177, 200), F(1), cap)

    if flags is None:
        flags = history.Profiles()
    if charts is None:
        _, ids, charts = marked.types_and_charts()
    else:
        ids = flags.source.idx
    with gzip.open(Path(parity.__file__).with_suffix('.json.gz'), 'rt') as stream:
        base = json.load(stream)['all']
    data = Path(__file__).with_suffix('.json.gz').read_bytes()
    assert hashlib.sha256(data).hexdigest() == DIGEST
    replacements = json.loads(gzip.decompress(data))
    used = 0
    for j in (1, 2):
        ordinary = set(map(int, ids[j][17])) - parity.EXCEPTIONS[j]
        records = dict(base[str(j)])
        assert set(map(int, records)) == ordinary
        assert set(replacements[str(j)]) <= records.keys()
        records.update(replacements[str(j)])
        for i in sorted(ordinary):
            chart = charts[j][i]
            caps = [cap for k, cap in enumerate((signed.SIGNED_CAP, signed.CENTER_CAP))
                    if i in flags.marks[j, k]]
            bound = parity.support(chart, kernel.system(chart, caps), REGION, records[str(i)])
            assert bound <= F(5, 2), (j, i, bound)
            used += 1
    assert used == 1802
    assert parity.verify_separator(flags, charts) == 24
    assert oriented.verify(flags, charts, domain=REGION) == (1271, 1024, 9)
    return used


if __name__ == '__main__':
    print('Verified all-coefficient local comparisons on', verify(), 'ordinary flags.')
