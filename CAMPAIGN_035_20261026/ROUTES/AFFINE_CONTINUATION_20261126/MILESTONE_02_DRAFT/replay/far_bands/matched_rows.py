"""Add the conditional comparisons in CONDITIONAL_CUTS.md to the native eastern LP.

Supply the output of r26_refined_dense.matrix, its original detail level,
and exact Fraction endpoints. Call density_ceiling before building the
matrix if a rectangle might already be excluded by the density bound.
No solver or certificate discovery is invoked here.
"""

from fractions import Fraction as F
from itertools import product


def density_ceiling(m, target, kernel_loss=F(0)):
    """Upper bound for the density of all genuinely matched exterior pairs."""
    assert F(3, 4) <= m <= 1 and target >= F(5, 8) and kernel_loss >= 0
    return min(F(1), F(17, 4) - m - 4 * target - 2 * kernel_loss)


def rooted(z):
    assert F(1, 2) <= z <= 1
    if z <= F(3, 4):
        return 3 * (F(1, 16) + (z - F(1, 2)) ** 2)
    return 3 * (z - F(1, 2)) / 2


def unrestricted_structure(z):
    if z <= F(3, 4):
        return z * rooted(z)
    assert z <= 1
    return 3 * z**3 * (2 * z - 1) / (7 * z - 3)


def augment_native(system, detail, m, n, p, q, target, kernel_loss=F(0)):
    """Append three local and 36 cross-group rows, preserving native columns.

    kernel_loss must be a proved lower bound on d-K_* for the whole branch.
    The native detail levels below place the structural two- and three-high
    masses in the first two of their component-charge block's five columns.
    """
    import numpy as np
    from r26_conditional_verify import lower_integer, upper_integer

    assert detail in (32, 33, 34, 35, 36, 40, 41)
    assert F(3, 4) <= m <= n <= 1 and F(1, 2) <= p <= q <= 1
    assert all(isinstance(x, (F, int)) for x in (m, n, p, q, target, kernel_loss))
    rmax = density_ceiling(m, target, kernel_loss)
    if rmax < p:
        raise ValueError("density_ceiling is below the lower endpoint")
    qmax = min(q, rmax)
    high_constant = max(
        F(5, 8) - density * coef - (1 - density) * (1 - coef) / 2
        for density, coef in product((p, qmax), (m, n))
    )
    paid_load = [
        min(k * x + (4 - k) * (1 - x) / 2 - F(5, 2) for x in (m, n))
        for k in range(5)
    ]
    # Each row is stored as its c2,c3,c4 prices, L2,L3 prices, common
    # price on all A_k, and upper right-hand side.
    cross_rows = []
    for j in range(9):
        eta = F(j, 8)
        z = (1 - eta) * qmax + eta * rmax
        bound = rooted(z)
        exponents = tuple(eta ** (4 - k) for k in (2, 3, 4))
        cross_rows.append((exponents, 0, 0, 0, unrestricted_structure(z)))
        cross_rows.append((
            tuple(F(k, 4) * w for k, w in zip((2, 3, 4), exponents)),
            0, 0, 0, qmax * bound,
        ))
        cross_rows.append(((eta / 2, F(1, 4), 0), 0, 0, 0, (rmax - p) * bound))
        cross_rows.append(((eta, F(1, 2), 0), -eta, -1, -bound,
                           4 * bound * high_constant))

    g, b, blocks, tags, (old_cross, limits), auxiliary = system
    assert len(blocks) == len(old_cross)
    superhigh_width = 11 if detail in (40, 41) else 0
    new_blocks = []
    coupling = []
    for block, previous in zip(blocks, old_cross):
        width = block.shape[1]
        component = width - superhigh_width - 5
        assert component > 20 and previous.shape[1] == width
        local = np.zeros((3, width), dtype=np.int64)
        for k in range(5):
            local[0, k] = local[1, k] = lower_integer(paid_load[k])
            local[0, 15 + k] = local[1, 15 + k] = lower_integer(-1)
            local[1, 10 + k] = lower_integer(-1)
            local[2, k] = lower_integer(k - 4 * rmax)
        local[1, component] = lower_integer(1)
        local[1, component + 1] = lower_integer(F(1, 2))
        local[2, component] = lower_integer(2)
        local[2, component + 1] = lower_integer(1)
        new_blocks.append(np.vstack((block, local)))

        extra = np.zeros((len(cross_rows), width), dtype=np.int64)
        for i, (prices, low2, low3, high, _) in enumerate(cross_rows):
            for col, price in zip((component, component + 1, 20), prices):
                extra[i, col] = lower_integer(price)
            extra[i, 12] = lower_integer(low2)
            extra[i, 13] = lower_integer(low3)
            extra[i, 15:20] = lower_integer(high)
        coupling.append(np.vstack((previous, extra)))
    rhs = np.r_[limits, [upper_integer(row[-1]) for row in cross_rows]]
    return g, b, new_blocks, tags, (coupling, rhs), auxiliary
