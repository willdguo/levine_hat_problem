#!/usr/bin/env python3
"""Produce Lean verification targets for symmetry classes of numerical tickets.

Use only the standard library. This generator selects proposed price representatives.
The generated Lean assertions check the group, all redirects and every numerical
price used by a representative. The endpoint coverage proof is independent of the numerical ticket reduction.
"""
import argparse
from collections import deque
from pathlib import Path

from book_symmetry import LEAN, actions, catalogue, ledger, endpoints


def inverse(p):
    return tuple(p.index(i) for i in range(len(p)))


def compose(a, b):
    return tuple(tuple(q[j] for j in p) for p, q in zip(a, b))


def generators(group, compact):
    """Extend the subgroup by one generator, then record shortest words.

    The compact mode maximizes subgroup growth and breaks ties by word length.
    """
    index = {(a.hats, a.slots): i for i, a in enumerate(group)}
    ident = tuple(range(len(group[0].hats))), tuple(range(8))
    table = [[index[compose(a[:2], b[:2])] for b in group] for a in group]

    def walk(gens):
        words = {index[ident]: ()}
        queue = deque([index[ident]])
        while queue:
            i = queue.popleft()
            for j in gens:
                k = table[i][j]
                if k not in words:
                    words[k] = words[i] + (j,)
                    queue.append(k)
        return words

    chosen = []
    current = walk(chosen)
    while len(current) < len(group):
        trials = ((j, walk(chosen + [j])) for j in range(len(group)) if j not in current)
        if compact:
            j, current = max(trials, key=lambda t: (len(t[1]), -sum(map(len, t[1].values()))))
        else:
            j, current = next(trials)
        chosen.append(j)
    return chosen, current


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


def reduce(row, compact=False, retained=None):
    n, singles, joints = ledger(row, raw_tickets=True)
    if retained is not None:
        joints = {key: cell for key, cell in joints.items() if key in retained}
    group = actions(row)
    assert len(group) <= 256
    gens, words = generators(group, compact)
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


def grouped(items, name, width=None):
    """Name small subtrees so the elaborator need not process one enormous term."""
    if width is None or len(items) <= width:
        return "", tree(items)
    declarations = []

    def branch(values):
        if len(values) <= width:
            label = f"{name}{len(declarations)}"
            declarations.append(f"private def {label} : PriceSearch.PacketTree :=\n  {tree(values)}\n\n")
            return label
        mid = len(values) // 2
        return f".node {mid} ({branch(values[:mid])})\n    ({branch(values[mid:])})"

    root = branch(items)
    return "".join(declarations), root


def lean(row, group, gens, words, routes, fast=False):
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
    if fast:
        labels = []
        for a in group:
            digits = a.hats + tuple(range(len(a.hats), 16)) + a.slots
            labels.append(int(packet(digits, 4), 16))
        packed_words = tree([packet(labels[i:i+32], 96) for i in range(0, len(labels), 32)])
        data = "import Levine.BookPairFastTransfer\n" + data
        data += f"""
{intro}def orbitWords : PacketTree := {packed_words}

theorem dictionary : Fast.valid orbitPlan orbitWords {len(group)} = true :=
  by kernel_check_true

end {ns}
"""
    return intro, data, f"\nend {ns}\n"


def check_clauses(start, stop, chunk, fast=False, integer=False):
    add = "Fast.add dictionary" if fast else "Plan.add"
    claim = "orbitPlan.Approved base ledger"
    initial = "Plan.initial"
    if integer:
        claim, add, initial = "routing.Approved", "Packed.add", "Packed.initial"
    previous = f"start{start}"
    code = f"private theorem {previous} : {claim} {start} {start} := {initial}\n"
    for i in range(start, stop, chunk):
        j = min(stop, i + chunk)
        name = f"to{j}"
        code += (f"private theorem {name} : {claim} {start} {j} :=\n"
                 f"  {add} {j-i} {previous} (by kernel_check_true)\n")
        previous = name
    code += f"\ntheorem paid{start}to{stop} : {claim} {start} {stop} := {previous}\n"
    return code


def shared_model(row):
    """Some data modules refer to the already verified class score planes."""
    data = LEAN / "ResidualTransfers" / f"Data{row:04d}.lean"
    if "abbrev base := ClassNumbers." not in data.read_text():
        return ""
    statement = f"theorem verified{row:04d} :"
    for part in sorted((LEAN / "BookPairClassModels").glob("Part*.lean")):
        if statement in part.read_text():
            return f"import Levine.BookPairClassModels.{part.stem}\n"
    raise ValueError(f"no class proof for row {row}")


def finish(row, total, shared):
    opening = f"""
theorem verifiedPrices (i : Fin ledger.ticketCount) :
    Supported (catalogue {row}) (ledger.ticket i).terms (ledger.ticket i).price
      (ledger.ticket i).ceiling := by
"""
    if shared:
        proof = f"""  have model := ClassModels.verified{row:04d}
  refine Plan.paid (P := orbitPlan) model.2.2.2 ?_ i
  rw [model.1, ← model.2.2.1, show ledger.ticketCount = {total} from by decide +kernel]
"""
    else:
        proof = f"""  have model : Projected.Bounded (catalogue {row}) cap := by
    apply Projected.bounded_of_checked _ _ raw0 raw1 <;> decide +kernel
  refine Plan.paid (P := orbitPlan) model ?_ i
  rw [show Projected.baseline (catalogue {row}).count cap = base from by decide +kernel,
    show ledger.ticketCount = {total} from by decide +kernel]
"""
    return opening + proof + f"""  exact paid0to{total}

#print axioms verifiedPrices
"""


def raw_route(row, n, bound, data):
    """Repeat the literal arrays for the lighter import path.

    Fast.pack unifies this copy with the original route and dictionary.
    Changing a literal in only one place makes the final join fail.
    """
    routes = data.split("  routes := ", 1)[1].split("\n\nend ", 1)[0]
    words = data.split("def orbitWords : PacketTree := ", 1)[1].split("\n\ntheorem dictionary", 1)[0]
    axis = catalogue()[row // 16] >> (4 + 250 * (row % 16)) & 3
    ns = f"Levine.BookPair.ResidualTransfers.Row{row:04d}"
    return f"""import Levine.ResidualTransfers.Data{row:04d}
import Levine.BookPairPackedMachine

namespace {ns}

open PriceSearch
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

def routing : Packed.Route where
  n := {n}
  axis := {axis}
  base := base
  ledger := ledger
  bound := {bound}
  words := {words}
  routes := {routes}

end {ns}
"""


def main(argv=None, retained=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("row", type=int)
    output = parser.add_mutually_exclusive_group()
    output.add_argument("--out", type=Path, help="one standalone Lean test")
    output.add_argument("--directory", type=Path, help="generate reusable ResidualTransfers modules")
    parser.add_argument("--limit", type=int)
    parser.add_argument("--chunk", type=int)
    parser.add_argument("--fast", action="store_true", help="compare packed edge digits on joint transfers")
    parser.add_argument("--page-size", type=int, help="split price checks into small independent modules")
    parser.add_argument("--integer-pages", action="store_true",
                        help="use only integer imports for the joint pages after the first")
    parser.add_argument("--compact", action="store_true", help="prefer fewer generator checks")
    args = parser.parse_args(argv)
    n, group, gens, words, routes = reduce(args.row, args.compact, retained)
    if args.limit is not None and args.limit < 1:
        parser.error("expected a positive test length")
    if args.chunk is not None and args.chunk < 1:
        parser.error("expected a positive chunk length")
    if args.page_size is not None and (not args.directory or args.page_size < 1):
        parser.error("a positive --page-size requires --directory")
    if args.integer_pages and not (args.fast and args.page_size and
                                   8 * len(endpoints(n)) <= args.page_size < len(routes)):
        parser.error("--integer-pages requires --fast and at least two pages with all singletons on page one")
    if args.directory and args.limit:
        parser.error("use --limit only for a standalone test")
    if args.out is None and args.directory is None:
        return
    intro, data, closing = lean(args.row, group, gens, words, routes, args.fast)
    total = len(routes)
    stop = min(total, args.limit) if args.limit else total
    chunk = args.chunk or (64 if n <= 10 else 32 if n == 11 else 16)
    imports = ""
    if args.page_size and args.page_size < total:
        pages = []
        for i, start in enumerate(range(0, total, args.page_size)):
            end = min(start + args.page_size, total)
            name = f"OrbitWindow{args.row:04d}Part{i:03d}"
            pages.append((name, start, end))
            imports += f"import Levine.ResidualTransfers.{name}\n"

        def combine(lo, hi):
            if lo + 1 == hi:
                _, start, end = pages[lo]
                return f"paid{start}to{end}"
            mid = (lo + hi) // 2
            join = "Packed.join" if args.integer_pages else "Plan.join"
            return (f"({join} (mid := {pages[mid][1]}) {combine(lo, mid)}\n"
                    f"    {combine(mid, hi)})")

        if args.integer_pages:
            imports = "import Levine.BookPairPackedBridge\n" + imports
            mid = pages[0][2]
            tests = (f"private theorem rest : routing.Approved {mid} {total} :=\n"
                     f"  {combine(1, len(pages))}\n\n")
            conclusion = f"Plan.join (mid := {mid}) paid0to{mid} (Fast.pack dictionary rest)"
        else:
            tests = ""
            conclusion = combine(0, len(pages))
        tests += (f"theorem paid0to{total} : orbitPlan.Approved base ledger 0 {total} :=\n"
                  f"  {conclusion}\n")
    else:
        tests = check_clauses(0, stop, chunk, args.fast)
    shared = shared_model(args.row) if stop == total else ""
    if stop == total:
        tests += finish(args.row, total, shared)
    if args.out is not None:
        args.out.write_text(shared + "import Levine.BookPairProjectedSound\n" + data + "\n" + intro + tests + closing)
    else:
        name = f"OrbitData{args.row:04d}"
        args.directory.mkdir(parents=True, exist_ok=True)
        (args.directory / f"{name}.lean").write_text(data)
        if args.integer_pages:
            route = f"OrbitRoute{args.row:04d}"
            (args.directory / f"{route}.lean").write_text(raw_route(args.row, n, len(group), data))
        if imports:
            for module, start, end in pages:
                integer = args.integer_pages and start > 0
                source = route if integer else name
                head = intro.replace(" PriceSearch.Symmetry", "") if integer else intro
                (args.directory / f"{module}.lean").write_text(
                    f"import Levine.ResidualTransfers.{source}\n\n" + head +
                    check_clauses(start, end, chunk, args.fast, integer) + closing)
        (args.directory / f"OrbitPrices{args.row:04d}.lean").write_text(shared + imports +
            f"import Levine.ResidualTransfers.{name}\nimport Levine.BookPairProjectedSound\n\n" +
            intro + tests + closing)


if __name__ == "__main__":
    main()
