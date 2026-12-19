"""Linear-section parity certificates for Levine.LocalDoublePolarLinear."""

from collections import defaultdict
if __package__:
    from . import polar as p
else:
    import polar as p


def extend(cuts, initial, budget, penalties=p.penalties):
    """Search for disjoint parity contradictions with arbitrary lengths.

    Elimination leaves a row of constant one if the chosen squares
    cannot all have even parity. Repeated targets on one cut combine
    by symmetric difference, which preserves the parity check and
    stays inside every near-maximal character.
    """
    basis, cycles = p.standard(cuts)
    words = p.m.span(basis)
    pool, _ = p.equations(basis, cycles)
    if pool is None:
        return None
    used = {v for _, group in initial for v, _ in group}
    choices = []
    for a, w in enumerate(words):
        if w in used:
            continue
        for d, loss in penalties(w)[1]:
            signature, _ = p.reduce(p.term(a, d), pool)
            choices.append((loss, w, d, signature))

    def contradiction(rows):
        pivots = {}
        for i, (loss, w, d, sig) in enumerate(rows):
            reduced, proof = p.reduce(sig, pivots)
            proof ^= 1 << i
            if reduced == 1:
                combined = defaultdict(int)
                for j, (_, v, b, _) in enumerate(rows[:i + 1]):
                    if proof >> j & 1:
                        combined[v] ^= b
                return loss, [(v, b) for v, b in combined.items() if b]
            if reduced:
                pivots[reduced.bit_length() - 1] = reduced, proof
        return None

    result = list(initial)
    choices.sort(key=lambda x: -x[0])
    while budget > 0:
        group = contradiction(choices)
        if not group:
            break
        budget -= group[0]
        result.append(group)
        used.update(v for v, _ in group[1])
        choices = [x for x in choices if x[1] not in used]
    return budget, result


def probe(cuts):
    basis, _ = p.standard(cuts)
    words = p.m.span(basis)
    total = sum(p.penalties(w)[0] for w in words)
    result = extend(words, [], total)
    if result is None or result[0] <= 0:
        return result
    base = p.probe(words, True)
    return extend(words, base[1], base[0])


def group_entries(words, mask, selected=None):
    """Return the Lean literals of the individual parity groups.

    Each non-basis target is added as a separate row with a checked
    relation to the basis, so Lean can use an arbitrary linear section.
    The basis itself need not carry a proof of independence.
    """
    address = {int(w): i for i, w in enumerate(words) if mask >> i & 1}
    if selected is None:
        report = probe(address)
        if report is None or report[0] > 0:
            return None
        selected = report[1]
    basis, cycles = p.standard(address)
    coordinates = {w: a for a, w in enumerate(p.m.span(basis))}
    out = []
    for loss, group in selected:
        goals = [0] * len(basis)
        rows = list(basis)
        targets = [0] * len(basis)
        relations = []
        for w, d in group:
            a = coordinates[w]
            for j in range(len(basis)):
                if a >> j & 1:
                    goals[j] ^= d
            if w in basis:
                targets[basis.index(w)] = d
            else:
                relations.append(f"⟨{a | (1 << len(rows))}, {d}⟩")
                rows.append(w)
                targets.append(d)
        eq = p.cert(basis, goals, cycles)
        assert eq
        ids = [address[w] for w in rows]
        support = sum(1 << address[w] for w, _ in group)
        eqs = ", ".join(f"⟨{a}, {b}, {h}⟩" for a, b, h in eq)
        rels = ", ".join(relations)
        out.append(f"⟨⟨{len(rows)}, !{ids}, !{targets}, [{eqs}], {loss}, {hex(support)}⟩, [{rels}]⟩")
    return tuple(out)


def groups(words, mask, selected=None):
    out = group_entries(words, mask, selected)
    if out is None:
        return None
    return "[" + ",\n    ".join(out) + "]"
