"""The sealed milestone-02 rich system, with explicit helper and score arguments."""
from fractions import Fraction


def rich_system(system, mode, m, n, p, q, base, np, matched_rows, count_rows, lex_rows, target):
    if mode in (36, 40, 41):
        system = matched_rows.augment_native(system, mode, m, n, p, q, target)
    else:
        assert mode == 25

    global_matrix, limits, blocks, *rest = system
    thinning = np.zeros((1, global_matrix.shape[1]), dtype=np.int64)
    thinning[0, 20] = base.COEFFICIENT
    for k in range(5):
        thinning[0, k] = base.lower_integer(-Fraction(k, 16))
    global_matrix = np.vstack((global_matrix, thinning))
    limits = np.r_[limits, base.upper_integer(Fraction(501, 1000))]

    if mode == 25:
        # In higher modes this physical row is already inside the matched system.
        with_paid = []
        for block in blocks:
            paid = np.zeros((1, block.shape[1]), dtype=np.int64)
            for k in range(5):
                paid[0, k] = base.lower_integer(min(
                    k*x + (4-k)*(1-x)/2 - Fraction(5, 2) for x in (m, n)))
                paid[0, 15+k] = -base.COEFFICIENT
            with_paid.append(np.vstack((block, paid)))
        blocks = with_paid

    system = (global_matrix, limits, blocks, *rest)
    system = count_rows.augment_native(system, p, q, m)
    return lex_rows.augment(system, m, n, p, q)
