"""Propose multiple linear-section loss proofs for one chart.

A packet's lanes have different masks, cuts, cycles, and targets. They
share an exterior price, a basis size and a list of desired losses. Each equation
pair, represented by one vector of binary cycles, may be zero in any
subset of the lanes. Lean checks all lanes before accepting any pointer.
"""

from collections import defaultdict
from functools import cache
from itertools import combinations
from random import Random

import numpy as np

import adaptive_walsh as walsh
from adaptive_walsh import packed
import batch_polar
from compact_walsh import certified_tickets
import polar
import polar_linear
import polar_price
from polar_walsh import kernel_basis


HEADER = "import Levine.PolarSectionBatch\nimport Levine.ChartWalshTickets\n"
UNIFORM = (1,) * 15


def _allow(words, loss, addresses, rank=None):
    # Only propose edges actually claimed by a target. This reduces the
    # number of near-optimality comparisons in the checked table.
    rows = [addresses[x] for x in range(len(words))]
    cols = [sum(((z >> e) & 1) << j for j, z in enumerate(rows)) for e in range(15)]
    vector = f"![{', '.join(map(hex, cols))}]"
    if rank is not None:
        return f"Section.Common.byCols {rank} {loss} {vector}"
    return f"⟨{loss}, {packed(rows, 16)}, {vector}⟩"


def _ledger(r, k, ix, words, weights, targets, packed_rates):
    peaks = list(map(int, walsh.caps(np.array(words), np.array([weights]))[:, 0]))
    planes = [sum(((z >> e) & 1) << j for j, z in enumerate(peaks))
              for e in range(max(peaks).bit_length())]
    fields = ", ".join(map(hex, planes))
    proofs = []
    rows = []
    for j, (loss, addresses) in enumerate(sorted(targets.items())):
        entry = f"rate{ix}_{j}"
        rows.append(entry)
        value = _allow(words, loss, addresses, r if packed_rates else None)
        proof = "by kernel_check_true"
        if packed_rates:
            proof = f"""Section.Common.valid_of_parallel patterns{r} exterior{ix}_ok
    (by kernel_check_true : Section.Common.parallel {r} {k} exterior{ix} {entry} = true)"""
        proofs.append(f"""private def {entry} : Section.Common := {value}

private theorem {entry}_ok : Section.Common.valid {r} {k} exterior{ix} {entry} = true :=
  {proof}

""")
    combine = "".join(f"  refine Pivot.valid_cons {entry}_ok ?_\n" for entry in rows)
    return f"""private def exterior{ix} : PhysicalCutMasks.Exterior.Certificate :=
  ⟨{packed(weights, 16)}, {packed(peaks, 32)}⟩

private def planes{ix} : List ℕ := [{fields}]

private theorem exterior{ix}_ok : ChartWalshPrice.shape {r} (fastColumn {r} {k}) exterior{ix} = true :=
  by kernel_check_true

private theorem planes{ix}_ok : Section.scoreCheck {r} exterior{ix} planes{ix} = true :=
  by kernel_check_true

{''.join(proofs)}private def rates{ix} : Section.Rates := [{', '.join(rows)}]

private theorem rates{ix}_ok : rates{ix}.all (Section.Common.valid {r} {k} exterior{ix}) = true := by
  unfold rates{ix}
{combine}  rfl

private def ledger{ix} : Section.Ledger {r} {k} :=
  ⟨exterior{ix}, rates{ix}, planes{ix}, ⟨exterior{ix}_ok⟩, ⟨rates{ix}_ok⟩, ⟨planes{ix}_ok⟩⟩

"""


def _weighted(words, compact=False):
    """Search a few shared prices first, then the cheapest archival ones.

    Rank candidates by excess per unit mass. Their costs and proposed
    edge sets are checked by the ledger, regardless of how they were found.
    """
    @cache
    def archive():
        _, archived = walsh.data()
        entries = [*polar_price.PRICES, *archived]
        weights = np.asarray(entries, dtype=np.int32)
        tops = walsh.caps(np.asarray(words, dtype=np.int32), weights)
        return weights, tops, weights @ walsh.BITS, weights.sum(axis=1)

    @cache
    def penalty(j, word):
        _, _, edges, _ = archive()
        costs = list(map(int, edges[j]))
        hit = [word & t for t in polar.m.SIMPLEX]
        scores = [sum(costs[e] for e in range(15) if h >> e & 1) for h in hit]
        top = max(scores)
        common = word
        for h, value in zip(hit, scores, strict=True):
            if value == top:
                common &= h
        options = []
        for d in polar.SQUARES:
            if d & common != d:
                continue
            omitted = top - max(v for v, h in zip(scores, hit, strict=True) if d & h != d)
            mismatch = 2 * min(costs[e] for e in range(15) if d >> e & 1)
            if mismatch > 0:
                options.append((d, min(mismatch, omitted)))
        return top, options

    def choose(address, short=False):
        weights, tops, edges, mass = archive()
        cost = 5 * tops[list(address.values())].sum(axis=0) - 16 * mass * len(address)
        initial = len(polar_price.PRICES)
        if short:
            # These shared prices avoid hundreds of longer uniform
            # parity groups on some of the larger rank-four charts.
            order = [3, 4, initial + 145, initial + 6, initial + 320]
        else:
            order = [*range(initial), *(int(j) for j in np.argsort(cost / mass, kind="stable")
                                         if j >= initial)]
        best = answer = None
        for j in order[:50]:
            required = (int(cost[j]) + 4) // 5
            if best is not None and 2 * int(max(edges[j])) * best[0] < required:
                # No group can save more than twice any edge it uses.
                continue
            result = polar_linear.extend(list(address), [], required, lambda x: penalty(j, x))
            if result is None or result[0] > 0:
                continue
            groups = result[1]
            if not (short and compact) or (best is None and len(groups) <= 1):
                return tuple(map(int, weights[j])), groups
            # Each group and each target adds another set of kernel
            # reductions. Prefer a shorter parity proof at a shared price.
            key = len(groups), sum(len(g) for _, g in groups), -sum(v for v, _ in groups)
            if best is None or key < best:
                best, answer = key, (tuple(map(int, weights[j])), groups)
            if best[0] == 1 and best[1] <= 2:
                break
        return answer

    return choose


def _record(words, dual, weighted=None, shared=False, small_sections=False):
    """Choose the basis once per mask, and express every target in it."""
    if not len(words) or len(words) & (len(words) - 1):
        address = {v: a for a, v in enumerate(words)
                   if all((a & z).bit_count() % 2 == 0 for z in dual)}
    else:
        # Preserve increasing address order for deterministic parity choices.
        active = polar.m.span(kernel_basis(len(words), dual))
        address = {words[a]: a for a in sorted(active)}
    mask = sum(1 << a for a in address.values())
    if small_sections:
        from small_sections import search
        short = search(address)
        if short is not None:
            return mask, short
    cuts = list(address)
    hit = weighted(address, short=True) if shared else None
    if hit is None:
        proof = polar_linear.probe(cuts)
        if proof is not None and proof[0] > 0:
            Random(0).shuffle(cuts)
            proof = polar_linear.probe(cuts)
        if proof is not None and proof[0] <= 0:
            # Each edge lies in eight exteriors. Unit exterior weights
            # therefore scale both the score and each loss by eight.
            hit = UNIFORM, [(8 * loss, group) for loss, group in proof[1]]
        elif weighted is not None and proof is not None:
            hit = weighted(address)
            if hit is None:
                # The first contradiction selected by elimination depends
                # on row order. Retry the deterministic shuffle above.
                hit = weighted({v: address[v] for v in cuts})
    if hit is None:
        return mask, None
    weights, selected = hit
    basis, cycles = polar.standard(address)
    coordinates = {v: a for a, v in enumerate(polar.m.span(basis))}
    losses, targets, equations = [], [], []
    groups = sorted(selected, key=lambda item: (-item[0], -len(item[1])))
    used = set()
    for loss, group in groups:
        assert loss > 0 and group and all(v not in used for v, _ in group)
        used.update(v for v, _ in group)
        goals = [0] * len(basis)
        points = []
        for v, d in group:
            a = coordinates[v]
            for j in range(len(basis)):
                if a >> j & 1:
                    goals[j] ^= d
            points.append((address[v], a, d))
        eqs = polar.cert(basis, goals, cycles)
        assert eqs
        losses.append(loss)
        targets.append(points)
        equations.append({(i, j): h for i, j, h in eqs})
    return mask, (tuple(losses), [address[v] for v in basis], targets, equations, weights)


def _packet(r, k, words, ix, ledger, lanes, fast_packets):
    s, losses = len(lanes[0][1][1]), lanes[0][1][0]
    w = r + 4
    p = (len(lanes) - 1).bit_length()
    assert p <= 10
    normals = [batch_polar.basis(dual) for dual, _ in lanes]
    cases = [case for _, case in lanes]
    widen = f"extendPacket{ix}"

    def field(xs):
        xs = list(xs)
        assert len(xs) == len(lanes)
        return packed(xs + [xs[-1]] * ((1 << p) - len(xs)), 16)

    def vector(xs):
        return f"{widen} {field(xs)}"

    masks = ", ".join(field(row[j] if j < len(row) else 0 for row in normals)
                      for j in range(max(map(len, normals))))
    basis = []
    for b in range(s):
        at = [case[1][b] for case in cases]
        basis.append(f"⟨{vector(at)}, {vector(words[x] for x in at)}⟩")
    claims = []
    for j, loss in enumerate(losses):
        targets, eqs = [], []
        records = [case[2][j] for case in cases]
        for t in range(max(map(len, records))):
            # A zero edge set on the first cut contributes no pairing and
            # does not enlarge the support of the group being padded.
            data = [ts[t] if t < len(ts) else (*ts[0][:2], 0) for ts in records]
            targets.append("⟨" + ", ".join(map(vector, zip(*data, strict=True))) + "⟩")
        for a, b in combinations(range(s), 2):
            h = [case[3][j].get((a, b), 0) for case in cases]
            if any(h):
                eqs.append(f"⟨{a}, {b}, {vector(h)}⟩")
        points = ",\n      ".join(targets)
        matrix = ",\n      ".join(eqs)
        claims.append(f"⟨{loss}, [\n      {points}], [\n      {matrix}]⟩")
    rows = ",\n    ".join(basis)
    evidence = ",\n    ".join(claims)
    proof = "by kernel_check_true"
    if fast_packets:
        proof = f"""Section.Fast.valid
    (by kernel_check_true : Section.Fast.check {r} {k} ledger{ledger}.rates packet{ix} = true)"""
    return f"""private def {widen} := widen {w} {p} 0

private def packet{ix} : Section.Packet :=
  ⟨{p}, masks {w} {p} [{masks}], {s}, ![
    {rows}], [
    {evidence}]⟩

private theorem packet{ix}_ok : packet{ix}.valid {r} {k} ledger{ledger}.rates = true :=
  {proof}

private def block{ix} : Section.Block {r} {k} := ⟨ledger{ledger}, packet{ix}, ⟨packet{ix}_ok⟩⟩

"""


def _packets(r, k, words, records, exceptions, max_lanes, name="guard",
             packed_rates=False, fast_packets=False, priced_packets=False):
    assert 1 <= max_lanes <= 1024
    fast_packets = fast_packets or priced_packets
    packed_rates = packed_rates or fast_packets
    groups = defaultdict(list)
    target_maps = defaultdict(lambda: defaultdict(lambda: defaultdict(int)))
    for dual, record in records.items():
        losses, basis, points, _, weights = record
        groups[weights, len(basis), losses].append((dual, record))
        tables = target_maps[weights]
        for loss, terms in zip(losses, points, strict=True):
            for x, _, d in terms:
                tables[loss][x] |= d
    numbers = {weights: i for i, weights in enumerate(target_maps)}
    defs = ["open LocalDoubleCut.Polar.Batch\n\n"]
    for weights, targets in target_maps.items():
        defs.append(_ledger(r, k, numbers[weights], words, weights, targets, packed_rates))
    names = []
    for (weights, _, _), group in groups.items():
        group.sort(key=lambda row: tuple(map(len, row[1][2])))
        for pos in range(0, len(group), max_lanes):
            ix = len(names)
            lanes = group[pos:pos + max_lanes]
            for u, (dual, _) in enumerate(lanes):
                # Section.guard reserves ten low bits for the lane.
                exceptions[dual] = 1024 * ix + u
            defs.append(_packet(r, k, words, ix, numbers[weights], lanes, fast_packets))
            if priced_packets:
                defs.append(f"""private theorem paid{ix} : Section.Scores.paid block{ix} = true :=
  by kernel_check_true

""")
                names.append(f"⟨block{ix}, ⟨paid{ix}⟩⟩")
            else:
                names.append(f"block{ix}")
    api, entry = ("Section.Scores", "Priced") if priced_packets else ("Section", "Block")
    return "".join(defs) + f"""private def packets : List ({api}.{entry} {r} {k}) := [{', '.join(names)}]

private def {name} := {api}.guard packets

private theorem {name}_ok : Pivot.Spaces.Safe {r} {k} {name} :=
  {api}.safe patterns{r} packets

"""


def produce(r, k, words, exceptions, max_lanes=256):
    """Emit a guard purely for losses certified by linear sections."""
    words = list(map(int, words))
    records = {}
    for dual in exceptions:
        _, record = _record(words, dual)
        if record is None:
            raise ValueError(f"no linear section certificate for {dual} in chart {r}/{k}")
        records[dual] = record
    return _packets(r, k, words, records, exceptions, max_lanes)


def _empty(r, k, name):
    return f"""private def {name} (_ _ : ℕ) := false

private theorem {name}_ok : Pivot.Spaces.Safe {r} {k} {name} := by
  intro n i j _ _ _ _ a m _ h
  contradiction

"""


def signed_cases(r, k, words, exceptions, max_lanes=256, packed_rates=False,
                 fast_packets=False, priced_packets=False, small_sections=False):
    """Drop-in alternative to batch_polar.signed_cases, including tickets."""
    words = list(map(int, words))
    impossible, records, tickets = [], {}, {}
    # Reuse the exact parity witnesses in the block that Lean checks.
    witnesses = []
    compact = (r, k) == (4, 10)
    weighted = _weighted(words, compact)
    for dual in exceptions:
        proof = batch_polar.conflict(words, dual)
        if proof is not None:
            exceptions[dual] = 4 * len(impossible)
            impossible.append(dual)
            witnesses.append(proof)
            continue
        mask, record = _record(words, dual, weighted, compact or (r, k) in ((4, 0), (4, 1)),
                               small_sections)
        if record is not None:
            records[dual] = record
            continue
        ticket = polar_price.ticket(words, mask)
        if ticket is None:
            raise ValueError(f"no loss certificate for {dual} in chart {r}/{k}")
        exceptions[dual] = 2 * tickets.setdefault((ticket, mask), len(tickets)) + 1
    if records and not impossible and not tickets:
        return _packets(r, k, words, records, exceptions, max_lanes,
                        packed_rates=packed_rates, fast_packets=fast_packets,
                        priced_packets=priced_packets)
    if impossible:
        text = batch_polar.produce(r, k, words, impossible, proofs=witnesses).replace("guard", "blockGate")
    else:
        text = _empty(r, k, "blockGate")
    if records:
        text += _packets(r, k, words, records, exceptions, max_lanes, "signedGate",
                         packed_rates, fast_packets, priced_packets)
        for dual in records:
            exceptions[dual] = 4 * exceptions[dual] + 2
    else:
        text += _empty(r, k, "signedGate")
    text += f"""private def route := Pivot.Spaces.alternate blockGate signedGate

private theorem route_ok : Pivot.Spaces.Safe {r} {k} route :=
  Pivot.Spaces.Safe.alternate blockGate_ok signedGate_ok

"""
    text += certified_tickets(tickets, r, k)
    return text + f"""private def guard := prices

private theorem guard_ok : Pivot.Spaces.Safe {r} {k} guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns{r} tickets)

"""


def split_graphics(text, k, misses, indices=None, payments=None, full_plan=None):
    """Check the residual mask once, with smaller independent scan proofs."""
    mask = 0
    for dual in misses:
        if len(dual) != 15:
            continue
        tails = {v % 16: v >> 4 for v in dual}
        address = sum(tails[1 << j] << (4*j) for j in range(4))
        mask |= 1 << address
    if mask.bit_count() <= 300 and not payments and not full_plan:
        return text
    imports = "import Levine.LocalDoubleFull\nimport Levine.LocalDoubleFullSplit\n"
    checks = ["""section
set_option exponentiation.threshold 32768

"""]
    proof = "by kernel_check_true"
    if payments:
        imports += "import Levine.LocalDoublePriceUnion\n"
        amount, earned = "cash0", "earned0"
        for j, (start, stop, bits) in enumerate(payments):
            checks.append(f"""private def cash{j} : ℕ := {hex(bits)}

private theorem earned{j} :
    LocalDoubleCut.Full.Prices.ready grid4.rotate complete.scheme (pool.extend plan 66)
      {indices[start:stop]} cash{j} = true := by kernel_check_true

""")
            if j:
                amount = f"({amount} ||| cash{j})"
                earned = f"(LocalDoubleCut.Full.Prices.append {earned} earned{j})"
        checks.append(f"""private theorem allEarned :
    LocalDoubleCut.Full.Prices.ready grid4.rotate complete.scheme (pool.extend plan 66)
      complete.indices {amount} = true :=
  LocalDoubleCut.Full.Prices.reindex {earned} complete.indices rfl

""")
        proof = ("by\n  refine LocalDoubleCut.Full.Prices.residual_of_balance allEarned ?_"
                 "\n  kernel_check_true")
    checks.append(f"""private theorem graphicMask :
    LocalDoubleCut.Full.residual grid4.rotate {k} columns complete (pool.extend plan 66)
      66 {hex(mask)} = true := {proof}

""")

    def prove(depth, offset, value):
        name = f"region{depth}_{offset}"
        if value.bit_count() > 96:
            width = 1 << (depth-1)
            left = prove(depth-1, offset, value % (1 << width))
            right = prove(depth-1, offset+width, value >> width)
            proof = f"by\n    apply LocalDoubleCut.Full.part_join (depth:={depth-1})\n    · exact {left}\n    · exact {right}"
        else:
            proof = "by kernel_check_true"
        checks.append(f"""private theorem {name} :
    LocalDoubleCut.Full.part complete guard {depth} {offset} {hex(value)} = true :=
  {proof}

""")
        return name

    start = text.index("private theorem graphics :")
    if full_plan:
        import full_orbits
        seeds = sum(1 << x for x in full_plan[0])
        root = prove(16, 0, seeds)
        checks.append(f"private def residualMask : ℕ := {hex(mask)}\n\n")
        checks.append(full_orbits.certificate(k, full_plan, root))
        imports += "import Levine.ChartWalshOrbitClosure\n"
        return (text[:start] + "".join(checks)).replace("import Levine.LocalDoubleFull\n", imports)
    root = prove(16, 0, mask)
    end = text.index("private theorem full :", start)
    return (text[:start] + "".join(checks) + "end\n\n"
            + text[start:end].replace("by kernel_check_true",
                f"LocalDoubleCut.Full.test_of_parts graphicMask {root}")
            + text[end:]).replace("import Levine.LocalDoubleFull\n", imports)
