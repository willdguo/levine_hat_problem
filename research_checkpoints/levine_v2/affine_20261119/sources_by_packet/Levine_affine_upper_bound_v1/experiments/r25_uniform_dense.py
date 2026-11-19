"""Verify the unrounded affine-hyperplane bound on the full critical interval."""
import argparse
from fractions import Fraction
from pathlib import Path

from r25_dense_signed_moments import run
from r25_inverse_dense_four import REGIMES as middle_regimes
from r25_signed_dense_upper import BOUND, REGIMES as upper_regimes


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--generate', action='store_true')
    args = parser.parse_args()
    active = tuple(middle_regimes) + tuple((*interval, BOUND) for interval in upper_regimes)
    run(args.generate, target=Fraction(16, 25),
        store=Path(__file__).with_name('r25_uniform_dense.json'),
        regimes=active, last=8800, minimum_tilt=Fraction(0))
