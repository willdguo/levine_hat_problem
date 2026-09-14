from fractions import Fraction
from itertools import product

pts = range(16)
freqs = range(1, 16)

def parity(n):
    return n.bit_count() & 1

def vals(mask):
    # Orientation bit b says that (a,b) is in class 0.
    h = []
    for x in pts:
        # Twice the centered class-0 count.
        h.append(sum(1 if parity(a & x) ^ ((mask >> (a-1)) & 1) else -1
                     for a in freqs))
    return h

best = None
witnesses = []
for mask in range(1 << 15):
    h2 = vals(mask)
    # Equal class signs give Y=0. Opposite signs give Y=+/- h2,
    # since class 1 is the tokenwise complement of class 0.
    total_delta2 = 0
    for sign in (1, -1):
        y2 = [sign*t for t in h2]
        M2 = max(y2)
        sm = 0
        for z in range(1, 16):
            sm += max((y2[x] + y2[x ^ z]) // 2 for x in pts)
        total_delta2 += sm - 7*M2
    # Delta2 is twice Delta; averaging over four sign states includes two zeros.
    expectation = Fraction(total_delta2, 8)
    if best is None or expectation < best:
        best, witnesses = expectation, [mask]
    elif expectation == best:
        witnesses.append(mask)

print("minimum_E_Delta", best)
print("witness_count", len(witnesses))
print("first_masks", witnesses[:20])
