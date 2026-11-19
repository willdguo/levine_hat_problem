"""Exact rank-four parity certificate with the two signed exceptions."""

from functools import lru_cache
from fractions import Fraction as F
from pathlib import Path
from tempfile import TemporaryDirectory
import json
import subprocess


ROOT = Path(__file__).resolve().parent
COORDINATES = [i for i in range(1, 16) if i & (i - 1)]
SIMPLEX = [sum(1 << (i-1) for i in range(1, 16) if (i & v).bit_count() % 2)
           for v in range(16)]


def span(basis):
    result = [0]
    for v in basis:
        result += [x ^ v for x in result]
    return result


def lift(syndrome):
    return sum(1 << (i-1) for j, i in enumerate(COORDINATES) if syndrome & (1 << j))


def physical(basis):
    # An actual vertex incidence word belongs to D+K. Each of the 15
    # edges has two endpoints, so every position has coverage exactly two.
    space = span(basis)
    words = [(lift(s) ^ w, s) for s in space for w in SIMPLEX if lift(s) ^ w]
    rows = [[item for item in words if item[0] & (1 << j)] for j in range(15)]
    full = (1 << 15) - 1

    @lru_cache(None)
    def possible(covered, saturated, generated):
        if saturated == full:
            return len(generated) == len(space)
        available = ([w for w in row if not (w[0] & saturated)]
                     for j, row in enumerate(rows) if not (saturated & (1 << j)))
        for word, syndrome in min(available, key=len):
            enlarged = generated
            if syndrome not in generated:
                enlarged = tuple(sorted((*generated, *(v ^ syndrome for v in generated))))
            if possible(covered | word, saturated | (covered & word), enlarged):
                return True
        return False

    return possible(0, 0, (0,))


def check_multiplier(basis, certificate):
    denominator, *weights = certificate
    assert len(weights) == 15 and denominator > 0 and min(weights) >= 0
    space = span(basis)
    total = 0
    for syndrome in space:
        maximum = max(sum((denominator - z) * (1 - 2 * ((word >> j) & 1))
                          for j, z in enumerate(weights))
                      for word in (lift(syndrome) ^ row for row in SIMPLEX))
        total += maximum
    constant = F(total, 15 * denominator * len(space))
    slope = F(sum(weights), 15 * denominator)
    for m in (F(69, 100), F(37, 50)):
        assert constant + slope*m <= F(1, 3) + 4*m/9


def main():
    certificates = json.loads((ROOT / 'r24_flat_certificates.json').read_text())
    with TemporaryDirectory() as directory:
        binary = Path(directory) / 'rank4'
        subprocess.run(['c++', '-std=c++17', '-O3', str(ROOT / 'r24_flat_rank4.cpp'),
                        '-o', str(binary)], check=True)
        output = subprocess.run([str(binary)], check=True, stdout=subprocess.PIPE,
                                text=True).stdout
    seen = set()
    signed = set()
    for line in output.splitlines():
        rank, weight, *basis = map(int, line.split())
        assert rank == len(basis)
        space = span(basis)
        assert len(set(space)) == 2**rank
        actual = sum(min((lift(v) ^ d).bit_count() for d in SIMPLEX) for v in space)
        assert actual == weight and 10*weight <= 27*len(space)
        key = ','.join(map(str, basis))
        assert key not in seen
        seen.add(key)
        certificate = certificates[key]
        if certificate == 'no-cover':
            assert not physical(basis)
        elif certificate == 'signed':
            signed.add(tuple(basis))
        else:
            assert len(certificate) == 1
            check_multiplier(basis, certificate[0])
    assert set(certificates) == seen
    assert signed == {(93,), (1, 92)}
    print('Certified the parity cover of all 212 orbits up to the two signed cases.')
    print('The signed cases are checked in r24_signed_rank4.py.')


if __name__ == '__main__':
    main()
