"""Exact extra rows for the 157/250 central graph-mode comparison."""

from fractions import Fraction as F
from functools import lru_cache
import hashlib
import importlib.util
from pathlib import Path
import sys

ROUTE = Path(__file__).resolve().parents[2]
TARGET = F(157, 250)
PREVIOUS_CEILING = F(201, 320)
EPSILON = F(1, 10**8)
LEVELS = ('pd', 'matched-cut', 'raw-signed', 'window', 'window-only', 'wedge-only')

SOURCES = {
    'joint': ('far/middle_third/oriented_rows.py', 'b48f4ea8057d3f893fbcdccedfe1c126ba8bb015557d3289d539f7f4f1f5cb57'),
    'pd': ('far/third_upper_delegated/pd_kernel.py', '09c4e99a32fa9089ec95388191783ceec6a0a87a6826ddaf9fa04e07b792fa11'),
    'cuts': ('far/third_upper_delegated/matched_cut_rows.py', '9f88a27f087b1c70a83b34af4c4e2e58c575af34c913094d2c9fe9b10472098a'),
    'raw': ('far/third_upper_delegated/raw_signed_cut.py', 'b88ced1e1514d8b02bd397271c5027991e6c06fc2f2eae8949f05a622addca6a'),
    'count': ('matched/kernel_count_rows.py', '769727da77df6efcaf658fe5c7fcdbd886032b210863c31b4a41153f30906b3f'),
    'window': ('far/third_upper_delegated/common_score.py', '564a2a0d0b9a956c4f6b13baacd6fdd2145438a00db6f5d112db86f3df63726d'),
    'local': ('matched/third/experimental/common_local.py', 'e618c4779df3bc4404a4a396a9110c6de1d27c38de2fb478e4d32e6872afd823'),
    'kernel_graph': ('matched/third/experimental/kernel_graph.py', '70202b021322e6f9b2e8b2003df25f93a930a445ed8064c9655d8ab22934f0ff'),
    'wedge': ('matched/third/experimental/marked_wedges.py', 'ba501b5f567264f18375219824b5f10175fc91b14d15ee3db53824fa124c4c0b'),
}


@lru_cache(None)
def source(name):
    path, digest = SOURCES[name]
    path = ROUTE / path
    assert hashlib.sha256(path.read_bytes()).hexdigest() == digest, path
    spec = importlib.util.spec_from_file_location('central628_' + name, path)
    module = importlib.util.module_from_spec(spec)
    if name != 'wedge':
        spec.loader.exec_module(module)
    else:
        # This one transitive import has an unqualified name in its source.
        old = sys.modules.get('kernel_graph')
        sys.modules['kernel_graph'] = source('kernel_graph')
        try:
            spec.loader.exec_module(module)
        finally:
            if old is None:
                del sys.modules['kernel_graph']
            else:
                sys.modules['kernel_graph'] = old
    return module


@lru_cache(maxsize=32)
def physical_rows(mode, m, n, width, raw):
    """The same coefficient slab has one local table, repeated for every inner group."""
    import numpy as np
    empty = np.empty((0, width), dtype=np.int64)
    system = (None, None, [empty])
    result = source('cuts').augment(system, mode, m, n, source('joint'))
    if raw:
        result = source('raw').augment(result, mode, m, n, source('joint'))
    return result[2][0]


def augment(system, mode, m, n, p, q, *, level='window', wedges=(), previous_ceiling=False):
    """Append rows to model.matrix(box, 'oriented', mode, width), leaving old row indices fixed.

    m,n,p,q are rationals. wedges is an ordered iterable of triples
    (relation, price_on_mark, price_on_complement) with rational prices.
    """
    import numpy as np
    assert __debug__ and mode in (40, 41) and level in LEVELS
    assert F(3, 4) <= m <= n <= 1 and F(1, 2) <= p <= q <= 1
    if level not in ('window-only', 'wedge-only'):
        system = source('pd').augment(system, m, n, p, q, source('count'))
    if level in ('matched-cut', 'raw-signed', 'window'):
        g, b, blocks, *rest = system
        width = blocks[0].shape[1]
        assert width - 21 > 20 and all(block.shape[1] == width for block in blocks)
        addition = physical_rows(mode, m, n, width, level != 'matched-cut')
        system = (g, b, [np.vstack((block, addition)) for block in blocks], *rest)
    if level in ('window', 'window-only'):
        epsilon = EPSILON
        if previous_ceiling:
            assert F(17, 20) <= m <= n <= F(173, 200)
            epsilon = PREVIOUS_CEILING - TARGET
        system = source('window').augment(system, m, n, TARGET, epsilon, source('local'))
    if wedges:
        system = source('wedge').augment(system, mode, n, wedges)
    return system
