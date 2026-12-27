"""Produce Walsh price trees with binary graph obstructions at unpaid leaves.

The eliminator works over F₂. A row consists of the constant bit followed
by the first-endpoint bits of the fifteen edges in each chosen cut.
Only the final XOR certificates are sent to Lean.
"""
from argparse import ArgumentParser
from collections import defaultdict
from itertools import combinations
from functools import lru_cache

from adaptive_walsh import OUT, caps, choose, cuts, data, packed
from pivot_walsh import plan_tree
import polar


@lru_cache(maxsize=4)
def _linear(words):
    """Check that XORs of addresses give XORs of cut rows."""
    n = len(words)
    return (n and not (n & (n-1)) and words[0] == 0 and
            all(words[i] == words[i & -i] ^ words[i & (i-1)] for i in range(1, n)))


def kernel_basis(size, normals):
    """Enumerate the first independent addresses for a power-of-two array.

    Eliminate the least significant set bit of each independent normal.
    Each free bit determines the next independent address. Solving for the
    lower pivot bits gives precisely the first address with this free bit.
    Higher addresses with the same leading bit are already in the span.
    """
    rows = {}
    for n in normals:
        n = int(n) & (size - 1)
        while n:
            pivot = n & -n
            if pivot not in rows:
                rows[pivot] = n
                break
            n ^= rows[pivot]
    pivots = sorted(rows.items(), reverse=True)
    for i in range(size.bit_length() - 1):
        a = 1 << i
        if a in rows:
            continue
        for pivot, n in pivots:
            if (a & n).bit_count() & 1:
                a |= pivot
        yield a


def conflict(words, normals):
    """Eliminate endpoint bits and return a linear combination giving 0 = 1."""
    if _linear(tuple(words)):
        cuts = (words[a] for a in kernel_basis(len(words), normals))
    else:
        cuts = (x for i, x in enumerate(words)
                if all((i & v).bit_count() % 2 == 0 for v in normals))
    rows, cycles = polar.standard(cuts)
    equations = []
    echelon = {}
    for i, j in combinations(range(len(rows)), 2):
        a, b = rows[i], rows[j]
        for h in cycles:
            term = ((a & b & h).bit_count() % 2 |
                    (b & h) << (1 + 15*i) | (a & h) << (1 + 15*j))
            history = 1 << len(equations)
            equations.append((i, j, h))
            while term > 1:
                lead = term.bit_length() - 1
                if lead not in echelon:
                    echelon[lead] = term, history
                    break
                x, y = echelon[lead]
                term ^= x
                history ^= y
            if term == 1:
                # For the same two cuts, the XOR of cycles is again a cycle.
                merged = defaultdict(int)
                for t, (l, r, z) in enumerate(equations):
                    if history >> t & 1:
                        merged[l, r] ^= z
                eqs = [(l, r, z) for (l, r), z in merged.items() if z]
                used = sorted({u for l, r, _ in eqs for u in (l, r)})
                ids = [words.index(rows[t]) for t in used]
                system = [(used.index(l), used.index(r), z) for l, r, z in eqs]
                return ids, system
    return None


def render(pair):
    ids, eqs = pair
    witnesses = ", ".join(f"⟨{i}, {j}, {h}⟩" for i, j, h in eqs)
    return f"⟨{len(ids)}, !{ids}, [{witnesses}]⟩"


def emit(rows, weights, r, k, out=OUT, signed=False):
    cost, basis, masks = rows[r, k]
    raw = cuts(basis)
    words = list(map(int, raw))
    top = caps(raw, weights)
    exceptions = {}
    witnesses = {}

    def handle(dual):
        pair = conflict(words, dual)
        if pair is not None:
            st = (".impossible " if signed else "") + render(pair)
        elif signed:
            mask = sum(1 << i for i in range(len(words))
                       if all((i & v).bit_count() % 2 == 0 for v in dual))
            evidence = polar.groups(words, mask)
            if evidence is None:
                raise ValueError(f"chart {r}/{k} has no signed certificate for {dual}")
            st = ".loss " + evidence
        else:
            raise ValueError(f"chart {r}/{k} requires a signed test on {dual}")
        exceptions[dual] = witnesses.setdefault(st, len(witnesses))

    ids = choose(top, weights, masks, on_missing=handle) or [0]
    code = plan_tree(top[:, ids], weights[ids], masks, exceptions)
    used = sorted({j for j in code if j < 256})
    ids = [ids[j] for j in used]
    code = [used.index(j) if j < 256 else j for j in code]
    blocks = ",\n  ".join(packed(code[i:i+256], 32) for i in range(0, len(code), 256))
    certs = ",\n  ".join(f"⟨{packed(weights[j], 16)}, {packed(top[:, j], 32)}⟩" for j in ids)
    checks = ",\n  ".join(witnesses)
    kind = "SignedPivot" if signed else "Polar"
    name = f"{kind}{r}_{k}"
    module = "ChartWalshSigned" if signed else "ChartWalshPolar"
    evidence = "Evidence" if signed else "Obstruction"
    check = "signedCheck" if signed else "reject"
    sound = "signed_safe" if signed else "reject_safe"
    print(name, len(ids), len(witnesses), len(code), flush=True)
    text = f"""import Levine.{module}
import Levine.Quotient.Archive.Dims{r}

namespace Levine.ChartWalshPrice.{name}
open Adaptive SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨{cost}, [
  {certs}]⟩

private def obstacles : Array (Pivot.{evidence} {r}) := #[
  {checks}]

private def hints : Guide := #[
  {blocks}]

private theorem valid_prices : fastValid {r} {k} plan = true := by kernel_check_true
private theorem all_lifts : Pivot.Spaces.check {r} plan (Pivot.{check} {k} obstacles) hints = true :=
  by kernel_check_true

theorem checked : PhysicalChartRanks.Checked (Archive.basis {r} {k}) :=
  Pivot.Spaces.checked (Archive.dims{r} {k} (by decide) (by decide))
    patterns{r} plan (Pivot.{check} {k} obstacles) hints valid_prices
    (Pivot.{sound} patterns{r} obstacles) all_lifts

end Levine.ChartWalshPrice.{name}
"""
    (out / (name + ".lean")).write_text(text)


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("keys", nargs="+", metavar="rank/index")
    parser.add_argument("--signed", action="store_true")
    args = parser.parse_args()
    rows, weights = data()
    for key in args.keys:
        emit(rows, weights, *map(int, key.split("/")), signed=args.signed)
