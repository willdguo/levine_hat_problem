"""Reproduce the sharp five-output upper bound and its ordinary-game witness."""

from fractions import Fraction
from itertools import product
from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess

from r24_flat_verify import SIMPLEX, lift, span
from verify_hint_barriers import S5


def check_rank_six(orbits):
    weights = [min((lift(s) ^ d).bit_count() for d in SIMPLEX) for s in range(2048)]
    minima = []
    for line in orbits.splitlines():
        rank, _, *basis = map(int, line.split())
        if rank != 5:
            continue
        space = set(span(basis))
        total = sum(weights[s] for s in space)
        minima.append(min(total + sum(weights[s ^ v] for s in space)
                          for v in range(2048) if v not in space))
    assert minima == [186, 188, 176, 176, 186, 176, 176]
    assert min(minima) == 64 * 11 // 4


def check_witness():
    # Equal choices at the two monochromatic words give the inactive root.
    rule = [v - 1 for v in S5]
    rule[-1] = rule[0]
    words = list(product((-1, 1), repeat=5))
    total = sum(x[rule[j]] * y[rule[i]]
                for i, x in enumerate(words) for j, y in enumerate(words))
    correlation = Fraction(total, 32**2)
    collisions = Fraction(sum(rule[i] == rule[31-i] for i in range(32)), 32)
    assert correlation == Fraction(51, 128) and collisions == Fraction(1, 16)
    assert correlation + Fraction(2, 5) * collisions**2 == Fraction(2, 5)
    print("The five-hat witness attains correlation 51/128 and win probability 179/512.")


def main():
    sources = Path(__file__).resolve().parent
    with TemporaryDirectory() as work:
        def build(name):
            binary = Path(work) / name
            subprocess.run(["c++", "-O3", "-std=c++17", str(sources / (name + ".cpp")),
                            "-o", str(binary)], check=True)
            return binary

        orbits = subprocess.run([build("r24_flat_rank4")], text=True, capture_output=True,
                                check=True).stdout
        check_rank_six(orbits)
        subprocess.run([build("r25_signed_five")], input=orbits, text=True, check=True)
    check_witness()


if __name__ == "__main__":
    main()
