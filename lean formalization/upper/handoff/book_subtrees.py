#!/usr/bin/env python3
"""Plan reusable symmetry subtrees of a stored price ledger.

Every indicated prefix is either replayed by the Lean checker or obtained
by a checked transformation from a solved prefix. Python controls the
order in which the proofs are attempted and the size of each replay.
"""
import argparse
from collections import defaultdict
from dataclasses import dataclass
from functools import cache
from pathlib import Path

from book_symmetry import TARGET, actions, expand, ledger


@dataclass
class Node:
    pre: tuple
    m: int
    todo: int
    spent: int
    size: int
    keep: int
    children: list
    moves: list


def tree(row, minimum):
    n, root, fees, tails, cells = ledger(row)
    group = actions(row)

    @cache
    def image(i, a, b):
        hats = group[i].hats
        return hats[a] if a < n else a, hats[b] if b < n else b

    def descend(u, todo, spent, m, prefix, power, stabilizer, edges):
        if spent + tails[todo] <= TARGET:
            return Node(edges, m, todo, spent, 1, 1, [], [])
        assert todo & (1 << u)
        rest = todo ^ (1 << u)
        cutoff = TARGET - tails[rest] - spent
        fixed = [i for i in stabilizer if group[i].slots[u] == u]
        orbits = defaultdict(list)
        total = 1
        for (cost, slot), name in fees[u]:
            if cost <= cutoff:
                break
            for a, b, count in expand(n, m, name):
                key = prefix + power * (2047 + 256 * u + 16 * a + b)
                cap, nxt = (cost, slot) if power == 1 else cells[key]
                images = [image(i, a, b) for i in fixed]
                stay = [i for i, t in zip(fixed, images) if t == (a, b)]
                child = descend(nxt, rest, cap, count, key, power * 2048, stay,
                                edges + ((u, a, b),))
                total += child.size
                orbits[min(images)].append(child)
        children, moves = [], []
        kept = 1
        for siblings in orbits.values():
            best = min(siblings, key=lambda t: (t.keep, t.size, t.pre))
            for child in siblings:
                if child is best or child.size < minimum:
                    children.append(child)
                    kept += child.keep
                else:
                    a, b = child.pre[-1][1:]
                    i = next(i for i in fixed if image(i, a, b) == best.pre[-1][1:])
                    assert best.m == child.m
                    moves.append((i, child.pre, best.pre))
                    kept += 1
        return Node(edges, m, todo, spent, total, kept, children, moves)

    return descend(root, 255, 0, n, 1, 1, range(len(group)), ())


def regroup(row, root, minimum):
    """Reuse a solved prefix even if its parent visited the slots differently.

    Group by the multiset of renamed edges and the number of hats in use.
    Search the entire original tree for a representative of each large branch.
    A tiny branch can represent a large one. Targets have the same depth as
    their sources, and their own children have strictly greater depth.
    """
    from book_orbits import compose, encode, inverse

    group = actions(row)
    tables = [encode(g) for g in group]
    index = {g[:2]: i for i, g in enumerate(group)}
    names = defaultdict(list)
    large = []

    def record(node):
        terms = tuple(sorted(256*u + 16*a + b for u, a, b in node.pre))
        names[node.m, terms].append(node)
        if node.size >= minimum:
            large.append((node, terms))
        for child in node.children:
            record(child)

    record(root)
    classes = []
    origin = {}
    for node, terms in large:
        if node.pre in origin:
            continue
        members = []
        for i, table in enumerate(tables):
            image = tuple(sorted(table[t] for t in terms))
            for target in names.get((node.m, image), ()):
                if target.pre not in origin:
                    members.append(target)
                    origin[target.pre] = len(classes), i
        classes.append(members)

    @cache
    def choose(k):
        def cost(node):
            total = 1
            known = set()
            for child in node.children:
                if child.size < minimum:
                    total += child.size
                else:
                    group_id = origin[child.pre][0]
                    total += 1 if group_id in known else choose(group_id)[0]
                    known.add(group_id)
            return total, node.size, node.pre

        best = min(classes[k], key=cost)
        return cost(best)[0], best

    dependencies = {}
    selected = {}

    def trim(node):
        if node.pre in selected:
            return selected[node.pre]
        if node.size < minimum:
            return node
        children, moves = [], []
        for child in node.children:
            if child.size < minimum:
                children.append(child)
                continue
            k, src = origin[child.pre]
            best = choose(k)[1]
            if child is best:
                children.append(trim(child))
            else:
                dst = origin[best.pre][1]
                back = tuple(inverse(p) for p in group[src][:2])
                action = index[compose(back, group[dst][:2])]
                dependencies[best.pre] = trim(best)
                moves.append((action, child.pre, best.pre))
        keep = 1 + len(moves) + sum(c.keep for c in children)
        value = Node(node.pre, node.m, node.todo, node.spent, node.size, keep, children, moves)
        selected[node.pre] = value
        return value

    result = trim(root)
    counted = set()

    def count(node):
        if node.pre in counted:
            return 0
        counted.add(node.pre)
        return (1 + sum(count(c) for c in node.children)
                + sum(1 + count(dependencies[target]) for _, _, target in node.moves))

    return result, dependencies, count(result)


def guidance(row, root, dependencies, path, retained_keys=None, group_size=None):
    """Give the checker a proposed ticket and child address per expensive extension."""
    import re
    from book_orbits import grouped
    from book_symmetry import LEAN, endpoints

    n, root_slot, fees, tails, cells = ledger(row)
    edges = endpoints(n)
    width = len(edges)
    single_index = {t: i for i, t in enumerate(edges)}
    active = (k for k in cells if retained_keys is None or k in retained_keys)
    joint_index = {tag: i for i, tag in enumerate(active, 8 * width)}
    by_edge = [{edge: data for data, edge in slot} for slot in fees]
    text = (LEAN / "ResidualTransfers" / f"Data{row:04d}.lean").read_text()
    section = text.split("def ranks", 1)[1].split("#[", 1)[1].split("]", 1)[0]
    data = [int(x, 16) for x in re.findall("0x[0-9a-f]+", section)]
    offset = (8 * width + 63) // 64

    def ranks(u):
        for k in range(u * width, (u + 1) * width):
            if len(data) > offset:
                word = (data[offset + k // 64] >> (32 * (k % 64))) % 2**32
                edge = (word >> 4) % 16, word % 16
                fee = (word >> 8) - 2097152
                assert by_edge[u][edge][0] == fee
            else:
                edge = edges[(data[k // 64] >> (16 * (k % 64))) % 256]
                fee = by_edge[u][edge][0]
            yield fee, edge

    ordering = [list(ranks(u)) for u in range(8)]
    cursors = {}
    words = []

    def tag(pre):
        value = 1
        for u, a, b in reversed(pre):
            value = 2048 * value + 256 * u + 16 * a + b
        return value

    def visit(node):
        pre = node.pre
        if pre in cursors:
            return cursors[pre]
        if node.spent + tails[node.todo] <= TARGET:
            cursors[pre] = 0
            return 0
        pos = cursors[pre] = len(words)
        words.append(0)
        if not pre:
            u = root_slot
        elif len(pre) == 1:
            slot, a, b = pre[0]
            u = by_edge[slot][a, b][1]
        else:
            u = cells[tag(pre)][1]
        word = u
        cutoff = TARGET - tails[node.todo ^ (1 << u)] - node.spent
        pending = {child.pre: child for child in node.children}
        skipped = {child for _, child, _ in node.moves}
        shift = 3
        for cost, name in ordering[u]:
            if cost <= cutoff:
                break
            for a, b, _ in expand(n, node.m, name):
                step = pre + ((u, a, b),)
                j = joint_index[tag(step)] if pre else u * width + single_index[a, b]
                if step in skipped:
                    skipped.remove(step)
                    child = 0
                else:
                    child = visit(pending.pop(step))
                assert max(child, j) < 2**18
                word |= (j + (child << 18)) << shift
                shift += 36
        assert not pending and not skipped
        words[pos] = word
        return pos

    visit(root)
    for node in (dependencies or {}).values():
        visit(node)
    ns = f"Levine.BookPair.ResidualTransfers.Row{row:04d}"
    headers, body = grouped([hex(word) for word in words], "guideGroup", group_size)
    path.write_text(f"""import Levine.BookPairPacketTree

namespace {ns}
set_option maxRecDepth 65536
set_option maxHeartbeats 0

{headers}def guidedBook : PriceSearch.PacketTree :=
  {body}

end {ns}
""")
    return cursors


def proofs(row, root, limit, cap=None, dependencies=None, cursors=None):
    mover = "movePerm" if dependencies is not None else "move"
    dependencies = dependencies or {}
    live = {pre[:k] for pre in dependencies for k in range(len(pre)+1)}
    table = f"(catalogue {row}) ledger ranks"

    def show(pre):
        return str(list(pre)).replace(" ", "")

    emitted = []
    shifts = []
    known = {}
    keys = {}

    def visit(node, forced):
        if node.pre in known:
            return 1, [known[node.pre][0]]
        forced = forced or node.pre in dependencies
        # A cheap subtree with no transfers can be checked by its ancestor.
        if not forced and node.pre not in live and node.size == node.keep and node.keep < limit:
            return node.keep, []
        required = {best for _, _, best in node.moves}
        choices = [visit(child, child.pre in required) for child in node.children]
        branch = 1 + len(node.moves) + sum(amount for amount, _ in choices)
        if cap and branch > cap:
            # Largest surviving children are checked separately until the enclosing
            # proof has room. One lookup replaces each delegated verification.
            for i in sorted(range(len(choices)), key=lambda j: -choices[j][0]):
                amount, references = choices[i]
                if branch <= cap or amount == 1:
                    break
                choices[i] = emit(node.children[i], references)
                branch -= amount - 1
            if branch > cap:
                raise ValueError(f"cap too small for a node with {branch} children")
        bookmarks = [ref for _, refs in choices for ref in refs]
        # A move always refers to a completed sibling, never to another move.
        for i, child, best in node.moves:
            if best not in known:
                visit(dependencies[best], True)
            label = f"moved{len(shifts)}"
            shifts.append(label)
            keys[label] = key(child)
            name, m = known[best]
            emitted.append(f"""private theorem {label} : Receipt {table} {m} {show(child)} :=
  Receipt.{mover} (orbitPlan.actions[{i}]'(by decide +kernel))
    (by decide +kernel) (by decide +kernel) {name}
""")
            bookmarks.append(label)
        if not forced and branch < limit and len(bookmarks) < 10:
            return branch, bookmarks
        return emit(node, bookmarks)

    def key(pre):
        value = 1
        for u, a, b in reversed(pre):
            value = 2048 * value + 256 * u + 16 * a + b
        return value

    def saved_set(marks):
        if cap and len(marks) > 4:
            mid = len(marks) // 2
            return (f"Notebook.split {keys[marks[mid]]} ({saved_set(marks[:mid])})\n"
                    f"    ({saved_set(marks[mid:])})")
        saved = f"Notebook.empty {table}"
        for mark in marks:
            saved = f"({saved}).add {mark}"
        return saved

    def emit(node, bookmarks):
        remaining = [i for i in range(8) if (node.todo >> i) & 1]
        j = len(known)
        label = f"solved{j}"
        known[node.pre] = (label, node.m)
        keys[label] = key(node.pre)
        saved = saved_set(sorted(bookmarks, key=keys.get) if cap else bookmarks)
        guide = f" guidedBook {cursors[node.pre]}" if cursors is not None else ""
        emitted.append(f"""private def entry{j} : SearchPosition :=
  ⟨{len(remaining)}, {node.m}, {show(node.pre)}, {remaining}, {128 * node.spent}⟩

private def earlier{j} : Notebook {table} :=
  {saved}

private theorem {label} : Receipt {table} entry{j}.count entry{j}.edges :=
  earlier{j}.check entry{j}{guide} (by kernel_check_true) (by kernel_check_true)
""")
        return 1, [label]

    _, [final] = visit(root, True)
    return emitted, len(known), len(shifts), final


def complete(row, guided=False):
    proof = "(completeSearch verifiedPrices)" if guided else "completeSearch"
    ns = f"Levine.BookPair.ResidualTransfers.Row{row:04d}"
    lines = [f"""import Levine.ResidualTransfers.OrbitPrices{row:04d}
import Levine.ResidualTransfers.OrbitSearch{row:04d}

namespace {ns}
open PriceSearch PriceSearch.Symmetry
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false
"""]
    for prefix, count, term in [
        ("slot", 8, "(ledger.sortedSlot ranks {u} && ledger.coveredSlot ranks {u})"),
        ("pair", 8, "(List.finRange 8).all (ledger.rawTestPair ranks {u})"),
        ("tail", 16, "ledger.tailWindow {u}"),
    ]:
        for i in range(count):
            lines.append(f"private theorem {prefix}{i} : {term.format(u=i)} = true := by kernel_check_true")
        lines.append("")
    lines.append(f"""private theorem readyHeader : ledger.searchHeader ranks = true :=
  PriceLedger.header_of_parts ledger ranks
    (PriceLedger.eight (p := fun u => ledger.sortedSlot ranks u && ledger.coveredSlot ranks u)
      slot0 slot1 slot2 slot3 slot4 slot5 slot6 slot7)
    (PriceLedger.eight (p := fun u => (List.finRange 8).all (ledger.rawTestPair ranks u))
      pair0 pair1 pair2 pair3 pair4 pair5 pair6 pair7)
    (PriceLedger.sixteen (p := ledger.tailWindow)
      tail0 tail1 tail2 tail3 tail4 tail5 tail6 tail7 tail8 tail9 tail10 tail11 tail12 tail13 tail14 tail15)

theorem priced : (catalogue {row}).Priced :=
  Receipt.root {proof} (Ready.make (by decide +kernel) readyHeader verifiedPrices)

#print axioms priced
end {ns}
""")
    return "\n".join(lines)


def main(argv=None, replay=None, retained_keys=None, group_size=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("row", type=int)
    parser.add_argument("--minimum", type=int, default=128, help="minimum subtree size to transfer")
    parser.add_argument("--limit", type=int, default=600, help="size threshold for a new proof")
    parser.add_argument("--out", type=Path)
    parser.add_argument("--reorder", action="store_true", help="share prefixes across different slot orders")
    parser.add_argument("--guided", type=Path, help="write GuideDataXXXX.lean with proposed ticket indices")
    parser.add_argument("--cap", type=int, help="hard node limit per proof, with binary prefix lookup")
    parser.add_argument("--row-proof", type=Path)
    args = parser.parse_args(argv)
    if args.minimum < 2 or args.limit < 2:
        parser.error("require both parameters to be at least two")
    if args.cap is not None and args.cap < args.limit:
        parser.error("--cap must be at least --limit")
    if args.guided and not args.reorder:
        parser.error("--guided requires --reorder")
    if replay is None:
        root = tree(args.row, 1 << 60 if args.reorder else args.minimum)
        dependencies, retained = None, root.keep
        if args.reorder:
            root, dependencies, retained = regroup(args.row, root, args.minimum)
    else:
        root, dependencies, retained = replay
    guides = None
    if args.guided:
        guides = guidance(args.row, root, dependencies, args.guided, retained_keys, group_size)
    body, checks, moves, final = proofs(args.row, root, args.limit, args.cap, dependencies, guides)
    print(f"{args.row:4d} {root.size} nodes, {retained} retained, {checks} checks, {moves} transfers")
    if args.row_proof:
        args.row_proof.write_text(complete(args.row, bool(args.guided)))
    if not args.out:
        return
    ns = f"Levine.BookPair.ResidualTransfers.Row{args.row:04d}"
    result = f"""import Levine.ResidualTransfers.OrbitData{args.row:04d}
import Levine.BookPairSymmetryNotebook

namespace {ns}
open PriceSearch PriceSearch.Symmetry
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

""" + "\n".join(body)
    result += f"""
theorem completeSearch : Receipt (catalogue {args.row}) ledger ranks (catalogue {args.row}).count [] :=
  {final}

#print axioms completeSearch
end {ns}
"""
    if args.guided:
        result = result.replace("import Levine.BookPairSymmetryNotebook",
                                f"import Levine.ResidualTransfers.GuideData{args.row:04d}\n"
                                "import Levine.BookPairGuidedSound")
        result = result.replace("open PriceSearch PriceSearch.Symmetry", "open PriceSearch PriceSearch.Guided")
    elif args.reorder:
        result = result.replace("import Levine.BookPairSymmetryNotebook",
                                "import Levine.BookPairSymmetryPerm")
    elif args.cap:
        result = result.replace("import Levine.BookPairSymmetryNotebook",
                                "import Levine.BookPairSymmetrySplit")
    args.out.write_text(result)


if __name__ == "__main__":
    main()
