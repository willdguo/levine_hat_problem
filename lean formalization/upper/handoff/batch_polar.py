"""Propose parallel parity checks for groups of cut spaces.

The coefficient of each endpoint variable must vanish separately in
every block. The only common data for the blocks are the chart, the
number of cuts, and the pairs of indices used in the equations.

Use --vertex 4/2143,5241,4729 to share one Lean import header across
charts with identical dependencies. Their namespaces stay independent.
Add --planes to compare all vertex scores as four packed bit planes.
Use --vertex-prices to include these scores in the packed Walsh test.
With --vertex-split, use separate tables for two- and three-dimensional images.
"""
from itertools import combinations

from adaptive_walsh import packed
from polar_walsh import conflict


def basis(dual):
    pivot = {}
    rows = []
    for x in dual:
        y = x
        while y and y.bit_length() in pivot:
            y ^= pivot[y.bit_length()]
        if y:
            pivot[y.bit_length()] = y
            rows.append(x)
    return rows


def produce(r, k, words, duals, *, proofs=None):
    """Use one block per exception, padding to the next power of two."""
    if not duals:
        raise ValueError("no exceptional lifts")
    p = (len(duals)-1).bit_length()
    w = r + 4
    normals, addresses, cycles = [], [], []
    if proofs is None:
        proofs = (conflict(words, dual) for dual in duals)
    for dual, proof in zip(duals, proofs, strict=True):
        if proof is None:
            raise ValueError(f"no parity contradiction at {dual}")
        ids, eqs = proof
        normals.append(basis(dual))
        addresses.append(ids)
        cycles.append({(i,j): h for i,j,h in eqs})
    width = max(map(len, normals))
    s = max(map(len, addresses))

    def field(xs):
        xs = list(xs)
        return packed(xs + [xs[-1]] * ((1 << p)-len(xs)), 16)

    def column(xs, i):
        return [v[i] if i < len(v) else 0 for v in xs]

    masks = ",\n  ".join(field(column(normals,i)) for i in range(width))
    cuts, system = [], []
    for i in range(s):
        a = column(addresses,i)
        cuts.append(f"⟨fill {field(a)}, fill {field(words[j] for j in a)}⟩")
    for i,j in combinations(range(s),2):
        values = [eq.get((i,j),0) for eq in cycles]
        if any(values):
            system.append(f"⟨{i}, {j}, fill {field(values)}⟩")
    cuts = ",\n  ".join(cuts)
    system = ",\n  ".join(system)
    return f"""open LocalDoubleCut.Polar.Batch

private def fill := widen {w} {p} 0

private def blocks := masks {w} {p} [
  {masks}]

private def casesByBlock : System {s} :=
  ⟨![
  {cuts}], [
  {system}]⟩

private theorem noGraph : casesByBlock.test {r} {k} {p} blocks = true := by kernel_check_true

private def guard (a b : ℕ) := decide (a < {1<<p}) && (lane {w} a blocks == b)

private theorem guard_ok : Pivot.Spaces.Safe {r} {k} guard :=
  LocalDoubleCut.Polar.Batch.safe patterns{r} casesByBlock noGraph

"""


HEADER = "import Levine.PolarBatchData\n"


def signed_cases(r, k, words, exceptions):
    """Split the proposed exceptions by the proof that pays for each one.

    Two low bits choose a proof. Even codes route to a batch or a linear
    section, and odd codes route to a previously certified weighted mask.
    """
    from random import Random
    import polar_linear
    import polar_price
    from compact_walsh import certified_tickets

    impossible, sections, tickets = [], {}, {}
    for dual in exceptions:
        if conflict(words, dual) is not None:
            exceptions[dual] = 4 * len(impossible)
            impossible.append(dual)
            continue
        mask = sum(1 << i for i in range(len(words))
                   if all((i & v).bit_count() % 2 == 0 for v in dual))
        certificate = polar_linear.groups(words, mask)
        if certificate is None:
            subset = [w for i, w in enumerate(words) if mask >> i & 1]
            Random(0).shuffle(subset)
            answer = polar_linear.probe(subset)
            if answer is not None and answer[0] <= 0:
                certificate = polar_linear.groups(words, mask, selected=answer[1])
        if certificate is not None:
            exceptions[dual] = 4 * sections.setdefault(certificate, len(sections)) + 2
            continue
        ticket = polar_price.ticket(words, mask)
        if ticket is None:
            raise ValueError(f"no loss certificate for {dual} in chart {r}/{k}")
        exceptions[dual] = 2 * tickets.setdefault((ticket, mask), len(tickets)) + 1
    if not sections and not tickets:
        raise ValueError("no signed cases")
    if impossible:
        text = produce(r, k, words, impossible).replace("guard", "blockGate")
    else:
        text = f"""private def blockGate (_ _ : ℕ) := false

private theorem blockGate_ok : Pivot.Spaces.Safe {r} {k} blockGate := by
  intro n i j _ _ _ _ a m _ h
  contradiction

"""
    # Count the four score bits in parallel when several sections need them.
    test = f"Pivot.linearCheck {k} sections"
    proof = f"Pivot.linear_safe patterns{r} sections"
    if len(sections) > 1:
        from middle_rows import exterior
        peaks = [exterior(word)[0] for word in words]
        planes = [sum(((value >> b) & 1) << i for i, value in enumerate(peaks))
                  for b in range(4)]
        fields = ", ".join(map(hex, planes))
        text += f"""private def scores : GraphCutSpan.Peaks := ⟨{fields}⟩

private theorem scores_ok : Pivot.peakTable {r} {k} scores = true := by kernel_check_true

"""
        test = f"Pivot.sectionCheck scores {k} sections"
        proof = f"Pivot.section_safe patterns{r} scores scores_ok sections"
        if len(sections) >= 3:
            test = f"Pivot.packedCheck scores {k} sections"
            proof = f"Pivot.packed_safe patterns{r} scores scores_ok sections"
    lines = ",\n  ".join(sections)
    text += f"""private def sections : Array (List (LocalDoubleCut.Polar.LinearGroup {r})) := #[
  {lines}]

private def route := Pivot.Spaces.alternate blockGate ({test})

private theorem route_ok : Pivot.Spaces.Safe {r} {k} route :=
  Pivot.Spaces.Safe.alternate blockGate_ok ({proof})

"""
    text += certified_tickets(tickets, r, k)
    return text + f"""private def guard := prices

private theorem guard_ok : Pivot.Spaces.Safe {r} {k} guard :=
  Pivot.Spaces.Safe.alternate route_ok (Pivot.paidMask_safe patterns{r} tickets)

"""


def render(rows, weights, r, k, signed=False, vertex=False):
    from adaptive_walsh import caps, choose, cuts
    from pivot_walsh import plan_tree
    import bundle_walsh
    import parallel_pivot
    import pivot_intervals
    import quick_pivot
    # Parallel.ready checks the total weight before the Walsh transform.
    # In rank six the largest admissible sum is 8192.
    if r == 6:
        weights = weights[weights.sum(axis=1) <= 8192]
    cost, bs, masks = rows[r,k]
    raw = cuts(bs)
    top = caps(raw, weights)
    exceptions = {}

    def missed(dual):
        exceptions.setdefault(dual, len(exceptions))

    ids = choose(top, weights, masks, on_missing=missed) or [0]
    words = list(map(int, raw))
    if vertex:
        import vertex_walsh
        evidence = vertex_walsh.produce(r, k, words, exceptions)
    else:
        evidence = (signed_cases(r, k, words, exceptions) if signed
                    else produce(r, k, words, list(exceptions)))
    code = plan_tree(top[:,ids], weights[ids], masks, exceptions)
    used = sorted({j for j in code if j < 256})
    ids = [ids[j] for j in used]
    code = [used.index(j) if j < 256 else j for j in code]
    certs = ",\n  ".join(f"⟨{packed(weights[j], 16)}, {packed(top[:, j], 32)}⟩" for j in ids)
    blocks = ",\n  ".join(packed(code[i:i+256], 32) for i in range(0, len(code), 256))
    name = ("SignedPivot" if signed or vertex else "Polar") + f"{r}_{k}"
    body = f"""import Levine.Quotient.Archive.Dims{r}

namespace Levine.ChartWalshPrice.{name}

open Adaptive SpaceCensus
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨{cost}, [
  {certs}]⟩

{evidence}private def hints : Guide := #[
  {blocks}]

private theorem valid_prices : fastValid {r} {k} plan = true := by kernel_check_true
private theorem all_lifts : Pivot.Spaces.check {r} plan guard hints = true := by kernel_check_true

theorem checked : PhysicalChartRanks.Checked (Archive.basis {r} {k}) :=
  Pivot.Spaces.checked (Archive.dims{r} {k} (by decide) (by decide))
    patterns{r} plan guard hints valid_prices
    guard_ok all_lifts

end Levine.ChartWalshPrice.{name}
"""
    try:
        dim = 2 if vertex and len(masks) <= 51 else 3
        text = bundle_walsh.convert(body, r, k, exceptions, dim, compact=vertex)
    except ValueError as exc:
        if str(exc) != "no large three-dimensional images":
            raise
        split = pivot_intervals.split(body, 1300)
        text = quick_pivot.quick(parallel_pivot.parallel(split))
    print(name, len(ids), len(exceptions), len(code), flush=True)
    if signed or vertex:
        text = "import Levine.ChartWalshTickets\n" + text
    if "Pivot.sectionCheck" in text:
        text = "import Levine.ChartWalshSection\n" + text
    if "Pivot.packedCheck" in text:
        text = "import Levine.PolarSectionColumns\n" + text
    if vertex:
        text = "import Levine.ChartWalshVertex\n" + text
    return name, HEADER + text


def vertex_planes(text, r, k):
    """Transfer the packed comparisons to the original vertexTest target."""
    old = "import Levine.ChartWalshVertex\n"
    header = f"private theorem vertexTest : vertices.toList.all (Pivot.Vertex.Table.test {r} {k}) = true :=\n  "
    proof = "by kernel_check_true"
    if text.count(old) != 1 or text.count(header + proof) != 1:
        raise ValueError(f"unexpected vertex table for {r}/{k}")
    text = text.replace(old, "import Levine.ChartWalshVertexPlanes\n")
    return text.replace(header + proof, header + f"Pivot.Vertex.plane_tests ({proof})")


def widen_intervals(text, r):
    """Share reduction of identical prices across adjacent syndrome images."""
    import re
    from pivot_intervals import combine

    if "private def testImage" not in text:
        return text
    a = text.index("private theorem part0 : Segment testImage")
    b = text.index("private theorem covered", a)
    intervals = [(int(i), int(j)) for i, j in re.findall(
        r"Segment testImage (\d+) (\d+)", text[a:b])]
    if (not intervals or intervals[0][0] != 0 or intervals[-1][1] != 67
            or any(y != z for (_, y), (z, _) in zip(intervals, intervals[1:]))):
        raise ValueError("expected a complete partition of 67 images")

    # The last sixteen images can have very large tables. Keep their
    # original boundaries. Bound the memory of the rank-six case as well.
    boundaries = [0, 16] + ([28, 40] if r == 6 else []) + [51]
    boundaries += [j for _, j in intervals if j > 51]
    proof, parts = [], []
    for i, j in zip(boundaries, boundaries[1:]):
        parts.append(f"wide{i}")
        proof.extend([f"private theorem wide{i} : Segment testImage {i} {j} :=",
                      f"  @segment _ {i} {j-i} (by kernel_check_true)"])

    rest, n = re.subn(r"  ChartWalsh.Intervals.all .* p\n",
                      f"  ChartWalsh.Intervals.all {combine(parts)} p\n", text[b:], count=1)
    if n != 1:
        raise ValueError("missing interval aggregation")
    return text[:a] + "\n".join(proof) + "\n\n" + rest


def optimize_vertex(text, r, k, planes, vertex_prices, vertex_split, wide_intervals=False):
    vertex_prices = vertex_prices or vertex_split
    if planes or vertex_prices:
        text = vertex_planes(text, r, k)
    if vertex_prices:
        from vertex_prices import convert
        text = convert(text, r, k, split=vertex_split)
    if wide_intervals:
        text = widen_intervals(text, r)
    return text


def emit(rows, weights, r, k, out=None, signed=False, vertex=False, planes=False,
         vertex_prices=False, vertex_split=False, wide_intervals=False):
    from adaptive_walsh import OUT
    name, text = render(rows, weights, r, k, signed=signed, vertex=vertex)
    text = optimize_vertex(text, r, k, planes, vertex_prices, vertex_split, wide_intervals)
    ((out or OUT) / (name + ".lean")).write_text(text)


def vertex_group(r, charts, planes=False, vertex_prices=False, vertex_split=False, wide_intervals=False):
    """Keep each original checked declaration and share identical imports."""
    header, bodies, seen = None, [], set()
    for k, text in charts:
        if k in seen:
            raise ValueError(f"duplicate chart {r}/{k}")
        seen.add(k)
        text = optimize_vertex(text, r, k, planes, vertex_prices, vertex_split, wide_intervals)
        name = f"SignedPivot{r}_{k}"
        namespace = f"Levine.ChartWalshPrice.{name}"
        imports, _, body = text.partition("\n\n")
        expected = f"theorem checked : PhysicalChartRanks.Checked (Archive.basis {r} {k}) :="
        if (not body.startswith(f"namespace {namespace}\n")
                or not body.rstrip().endswith(f"end {namespace}")
                or body.count(expected) != 1):
            raise ValueError(f"unexpected vertex proof for {name}")
        if header is None:
            header, first = imports, k
        elif header != imports:
            raise ValueError(f"incompatible chart imports for {name}")
        bodies.append(body)
    if not bodies:
        raise ValueError("empty vertex group")
    tag = "Batch" if len(bodies) > 1 else ""
    return f"SignedPivot{tag}{r}_{first}", header + "\n\n" + "\n".join(bodies)


if __name__ == "__main__":
    from argparse import ArgumentParser
    from pathlib import Path
    from adaptive_walsh import OUT, data
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("keys", nargs="+", metavar="rank/index[,index...]")
    parser.add_argument("--out", type=Path, default=OUT, help="destination for generated Lean files")
    options = parser.add_mutually_exclusive_group()
    options.add_argument("--signed", action="store_true")
    options.add_argument("--vertex", action="store_true")
    parser.add_argument("--planes", action="store_true", help="check packed vertex score planes")
    parser.add_argument("--vertex-prices", action="store_true",
                        help="include the vertex planes in the Walsh price test")
    parser.add_argument("--vertex-split", action="store_true",
                        help="use separate price tables on two- and three-dimensional images")
    parser.add_argument("--wide-intervals", action="store_true",
                        help="share packed price calculations across adjacent images")
    args = parser.parse_args()
    if args.wide_intervals and not (args.vertex_prices or args.vertex_split):
        parser.error("--wide-intervals requires --vertex-prices or --vertex-split")
    if args.vertex_split and not args.vertex:
        parser.error("--vertex-split requires --vertex")
    if args.vertex_prices and not args.vertex:
        parser.error("--vertex-prices requires --vertex")
    if args.planes and not args.vertex:
        parser.error("--planes requires --vertex")
    rows, weights = data()
    args.out.mkdir(parents=True, exist_ok=True)
    for key in args.keys:
        rank, ids = key.split("/")
        r, indices = int(rank), list(map(int, ids.split(",")))
        if len(indices) == 1:
            emit(rows, weights, r, indices[0], args.out, signed=args.signed,
                 vertex=args.vertex, planes=args.planes, vertex_prices=args.vertex_prices,
                 vertex_split=args.vertex_split, wide_intervals=args.wide_intervals)
        elif args.vertex:
            charts = ((k, render(rows, weights, r, k, vertex=True)[1]) for k in indices)
            name, source = vertex_group(r, charts, planes=args.planes,
                                        vertex_prices=args.vertex_prices, vertex_split=args.vertex_split, wide_intervals=args.wide_intervals)
            (args.out / (name + ".lean")).write_text(source)
        else:
            parser.error("grouped indices require --vertex")
