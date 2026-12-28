"""Cache identity for a single rank-five certificate, independent of other jobs."""
from hashlib import sha256
import json

GENERATORS = ('rank5_parallel.py', 'mask_values.py', 'page_chunks.py', 'proper_six.py')
HELPERS = ('ChartWalshFiveMasks.lean', 'ChartWalshProperSix.lean')


def identifier(record, generators, helpers, guide):
    fields = {k: v for k, v in record.items() if k not in ('budget', 'cache')}
    h = sha256(b'leanprover/lean4:v4.24.0\0')
    h.update(json.dumps(fields, sort_keys=True, separators=(',', ':')).encode())
    for path in [generators / name for name in GENERATORS] + [helpers / name for name in HELPERS] + [guide]:
        h.update(b'\0' + path.name.encode() + b'\0' + sha256(path.read_bytes()).digest())
    return f"levine-retry-v2-{record['key']}-{h.hexdigest()[:16]}"
