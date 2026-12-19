#!/usr/bin/env python3
"""Produce Lean verification targets for symmetry classes of numerical tickets.

Use only the standard library. This generator selects proposed price representatives.
The generated Lean assertions check the group, all redirects and every numerical
price used by a representative. The original endpoint coverage proof is unchanged.
"""
import argparse
from collections import deque
from pathlib import Path

from book_symmetry import actions, ledger, endpoints


def inverse(p):
    return tuple(p.index(i) for i in range(len(p)))


def compose(a, b):
    return tuple(tuple(q[j] for j in p) for p, q in zip(a, b))


def generators(group):
    """Select a few generators, then record shortest words using them."""
    index = {(a.hats, a.slots): i for i, a in enumerate(group)}
    ident = tuple(range(len(group[0].hats))), tuple(range(8))
    gens = []
    while True:
        words = {index[ident]: ()}
        queue = deque([index[ident]])
        while queue:
            i = queue.popleft()
            for j in gens:
                k = index[compose(group[i][:2], group[j][:2])]
                if k not in words:
                    words[k] = words[i] + (j,)
                    queue.append(k)
        if len(words) == len(group):
            return gens, words
        gens.append(next(i for i in range(len(group)) if i not in words))


def decode(edges):
    digits = []
    while edges > 1:
        digits.append(edges % 2048)
        edges >>= 11
    assert edges == 1
    return tuple(sorted(digits))


def encode(action):
    hats = action.hats + tuple(range(len(action.hats), 16))
    return [256 * action.slots[d >> 8] + 16 * hats[d // 16 % 16] + hats[d % 16]
            for d in range(2048)]


def reduce(row):
    n, singles, joints = ledger(row, raw_tickets=True)
    group = actions(row)
    assert len(group) <= 256
    gens, words = generators(group)
    index = {(a.hats, a.slots): i for i, a in enumerate(group)}
    rev = [index[inverse(a.hats), inverse(a.slots)] for a in group]
    tables = [encode(a) for a in group]
    # Earliest representative wins. Later entries refer only to such representatives.
    singleton = [(256 * u + 16 * a + b,) for u in range(8) for a, b in endpoints(n)]
    source = list(zip(singleton, singles)) + [(decode(k), p) for k, p in joints.items()]
    assert len(source) < 2 ** 18
    by_key = {}
    for i, item in enumerate(source):
        by_key.setdefault(item, []).append(i)
    routes = [0] * len(source)
    order = sorted(range(len(group)), key=lambda i: len(words[rev[i]]))
    for i, (terms, price) in enumerate(source):
        if routes[i]:
            continue
        for k in order:
            table = tables[k]
            dest = tuple(sorted(table[t] for t in terms))
            for j in by_key.get((dest, price), ()):
                if j > i and not routes[j]:
                    routes[j] = 1 + 256 * i + rev[k]
    assert max(routes) < 2 ** 26
    needed = {((r - 1) % 256) for r in routes if r}
    print(f"{row:4d}  |G|={len(group)}  generators={len(gens)}  used={len(needed)}"
          f"  single={routes[:len(singles)].count(0)}/{len(singles)}"
          f"  joint={routes[len(singles):].count(0)}/{len(joints)}", flush=True)
    return n, group, gens, words, routes


def packet(items, bits):
    return hex(sum(a << (i * bits) for i, a in enumerate(items)))


def packed(p):
    return f"packed {len(p) - 1} {packet(p, 4)} {packet(inverse(p), 4)} (by decide +kernel) (by decide +kernel)"


def tree(items):
    if len(items) == 1:
        return f".leaf {items[0]}"
    mid = len(items) // 2
    return f".node {mid} ({tree(items[:mid])})\n    ({tree(items[mid:])})"


def lean(row, group, gens, words, routes):
    ns = f"Levine.BookPair.ResidualTransfers.Row{row:04d}"
    intro = f"""namespace {ns}
open PriceSearch PriceSearch.Symmetry
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

"""
    data = f"""import Levine.ResidualTransfers.Data{row:04d}
import Levine.BookPairTicketBatch
import Levine.BookPairSymmetryGroup
import Levine.BookPairCatalogue

/-! Exact ticket symmetries for catalogue row {row}. -/
{intro}"""
    for i in gens:
        a = group[i]
        data += f"""private def action{i} : Action (catalogue {row}) where
  hats := {packed(a.hats)}
  slots := {packed(a.slots)}
  states i := Fin.ofNat 32 ((({packet(a.states, 5)} : ℕ) >>> (5*i.val)) % 32)

private theorem ok{i} : action{i}.check = true := by kernel_check_true

"""
    checked = f"{{a : Action (catalogue {row}) // a.check = true}}"
    rev = {w: i for i, w in words.items()}
    for i, word in sorted(words.items(), key=lambda item: len(item[1])):
        if not word:
            body = f"Action.identity (catalogue {row})"
        elif len(word) == 1:
            body = f"⟨action{i}, ok{i}⟩"
        else:
            body = f"Action.multiply item{rev[word[:-1]]} item{word[-1]}"
        data += f"private def item{i} : {checked} := {body}\n"
    names = [f"item{i}" for i in range(len(group))]
    packets = [packet(routes[i:i+128], 26) for i in range(0, len(routes), 128)]
    data += f"""
def orbitPlan : Plan (catalogue {row}) where
  actions := #[{", ".join(names)}]
  routes := {tree(packets)}

end {ns}
"""
    return intro, data, f"\nend {ns}\n"


def check_clauses(start, stop, chunk):
    claim = "orbitPlan.Approved base ledger"
    previous = f"start{start}"
    code = f"private theorem {previous} : {claim} {start} {start} := Plan.initial\n"
    for i in range(start, stop, chunk):
        j = min(stop, i + chunk)
        name = f"to{j}"
        code += (f"private theorem {name} : {claim} {start} {j} :=\n"
                 f"  Plan.add {j-i} {previous} (by kernel_check_true)\n")
        previous = name
    code += f"\ntheorem paid{start}to{stop} : {claim} {start} {stop} := {previous}\n"
    return code


def finish(row, total):
    return f"""
theorem verifiedPrices (i : Fin ledger.ticketCount) :
    Supported (catalogue {row}) (ledger.ticket i).terms (ledger.ticket i).price
      (ledger.ticket i).ceiling := by
  have model : Projected.Bounded (catalogue {row}) cap := by
    apply Projected.bounded_of_checked _ _ raw0 raw1 <;> decide +kernel
  refine Plan.paid (P := orbitPlan) model ?_ i
  rw [show Projected.baseline (catalogue {row}).count cap = base from by decide +kernel,
    show ledger.ticketCount = {total} from by decide +kernel]
  exact paid0to{total}

#print axioms verifiedPrices
"""


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("row", type=int)
    output = parser.add_mutually_exclusive_group()
    output.add_argument("--out", type=Path, help="one standalone Lean test")
    output.add_argument("--directory", type=Path, help="generate reusable ResidualTransfers modules")
    parser.add_argument("--limit", type=int)
    parser.add_argument("--chunk", type=int)
    args = parser.parse_args()
    n, group, gens, words, routes = reduce(args.row)
    if args.limit is not None and args.limit < 1:
        parser.error("expected a positive test length")
    if args.chunk is not None and args.chunk < 1:
        parser.error("expected a positive chunk length")
    if args.directory and args.limit:
        parser.error("use --limit only for a standalone test")
    if args.out is None and args.directory is None:
        return
    intro, data, closing = lean(args.row, group, gens, words, routes)
    total = len(routes)
    stop = min(total, args.limit) if args.limit else total
    chunk = args.chunk or (64 if n <= 10 else 32 if n == 11 else 16)
    tests = check_clauses(0, stop, chunk)
    if stop == total:
        tests += finish(args.row, total)
    if args.out is not None:
        args.out.write_text("import Levine.BookPairProjectedSound\n" + data + "\n" + intro + tests + closing)
    else:
        name = f"OrbitData{args.row:04d}"
        args.directory.mkdir(parents=True, exist_ok=True)
        (args.directory / f"{name}.lean").write_text(data)
        (args.directory / f"OrbitPrices{args.row:04d}.lean").write_text(
            f"import Levine.ResidualTransfers.{name}\nimport Levine.BookPairProjectedSound\n\n" +
            intro + tests + closing)


if __name__ == "__main__":
    main()
