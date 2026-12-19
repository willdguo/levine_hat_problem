"""Combine price, graph and signed certificates in one Walsh search.

The low byte of an obstruction is its equation count. A zero redirects to
the table of signed losses. For example, use 4/2676 for both kinds of leaf.
"""
from argparse import ArgumentParser

from adaptive_walsh import OUT, caps, choose, cuts, data, packed
from pivot_walsh import plan_tree
from polar_walsh import conflict
from polar import groups


def encode(pair):
    ids, equations = pair
    assert 0 < len(equations) < 256
    result = 0
    for i, j, h in reversed(equations):
        assert 0 <= ids[i] < 1024 and 0 <= ids[j] < 1024 and 0 <= h < 32768
        result = (result << 35) | (h << 20) | (ids[j] << 10) | ids[i]
    return (result << 8) | len(equations)


def paginate(codes, exceptions, stride):
    """Give each equation list one contiguous address in an 8192-bit page."""
    offsets, pages, pos = [], [0], 0
    for code in codes:
        size = 8 + 35*(code % 256) if code % 256 else 24
        assert code.bit_length() <= size <= 8192
        if pos + size > 8192:
            pages.append(0)
            pos = 0
        offsets.append(8192*(len(pages)-1) + pos)
        pages[-1] |= code << pos
        pos += size
    for key, z in exceptions.items():
        if z % stride == 0:
            exceptions[key] = stride * offsets[z//stride]
            assert exceptions[key] + 1 < 1 << 24
    for code, index in zip(codes, offsets, strict=True):
        v = pages[index//8192] >> (index % 8192)
        assert code == v % (1 << (8 + 35*(v % 256) if v % 256 else 24))
    return pages


def certified_tickets(tickets, rank, k):
    """Prove each weighted parity group in a separate kernel reduction."""
    lines, records = [], []
    for j, ((price, groups), mask) in enumerate(tickets):
        tag = f"entry{j}"
        p = f"{tag}Price"
        xs = f"{tag}Groups"
        valid = f"LocalDoubleCut.Polar.Price.valid {k} {hex(mask)} {p}"
        kind = f"LocalDoubleCut.Polar.LinearGroup {rank}"
        lines.append(f"private def {p} : PhysicalCutMasks.Exterior.Certificate := {price}")
        names = []
        for i, group in enumerate(groups):
            g = f"{tag}Group{i}"
            names.append(g)
            lines.append(f"private def {g} : {kind} := {group}")
            lines.append(f"private theorem {g}Ok : {valid} {g} = true := by kernel_check_true")
        lines.append(f"private def {xs} := ([{', '.join(names)}] : List ({kind}))")
        lines.append(f"private theorem {tag}Balance : Pivot.balance {hex(mask)} {p} {xs} "
                     "= true := by kernel_check_true")
        lines.append(f"private theorem {tag}Shape : ChartWalshPrice.shape {rank} "
                     f"(fastColumn {rank} {k}) {p} = true := by kernel_check_true")
        proof = [f"private theorem {tag}Valid : {xs}.all ({valid}) = true := by",
                 f"  unfold {xs}"]
        proof.extend(f"  refine Pivot.valid_cons {g}Ok ?_" for g in names)
        proof.append("  rfl")
        lines.append("\n".join(proof))
        lines.append(f"private def {tag} : Pivot.Ticket {rank} {k} :=\n"
                     f"  ⟨{hex(mask)}, {p}, {xs}, Pivot.paid_of_groups {p} {xs} "
                     f"{tag}Shape {tag}Valid {tag}Balance⟩")
        records.append(tag)
    lines.append(f"private def tickets : Array (Pivot.Ticket {rank} {k}) := #[{', '.join(records)}]")
    lines.append("private def prices := Pivot.Spaces.alternate route (Pivot.paidMask tickets)")
    return "\n\n".join(lines) + "\n\n"


def emit(rows, weights, r, k, out=OUT, linear=False, weighted=False, stream=False):
    linear = linear or weighted
    star = (r, k) == (4, 4406)
    tickets = {}
    stride = 4 if weighted else 2 if linear else 1
    cost, basis, masks = rows[r, k]
    raw = cuts(basis)
    words = list(map(int, raw))
    top = caps(raw, weights)
    exceptions, codes, losses, sections = {}, {}, {}, {}

    def handle(dual):
        if star and dual == (70,):
            # The guard checks the actual mask before ignoring the pointer.
            exceptions[dual] = 0
            return
        pair = conflict(words, dual)
        if pair is None:
            mask = sum(1 << i for i in range(len(words))
                       if all((i & v).bit_count() % 2 == 0 for v in dual))
            witness = groups(words, mask)
            if witness is None and linear:
                import polar_linear
                certificate = polar_linear.groups(words, mask)
                if certificate is None:
                    from random import Random
                    subset = [w for i, w in enumerate(words) if mask >> i & 1]
                    Random(0).shuffle(subset)
                    answer = polar_linear.probe(subset)
                    if answer is not None and answer[0] <= 0:
                        certificate = polar_linear.groups(words, mask, selected=answer[1])
                if certificate is not None:
                    code = 2 * sections.setdefault(certificate, len(sections)) + 1
                    exceptions[dual] = 2 * code if weighted else code
                    return
            if witness is None and weighted:
                import polar_price
                ticket = polar_price.ticket(words, mask)
                if ticket is not None:
                    exceptions[dual] = 2 * tickets.setdefault((ticket, mask), len(tickets)) + 1
                    return
            if witness is None:
                raise ValueError(f"unpaid lift {dual} in chart {r}/{k}")
            code = 256 * losses.setdefault(witness, len(losses))
        else:
            code = encode(pair)
        exceptions[dual] = stride * codes.setdefault(code, len(codes))

    ids = choose(top, weights, masks, on_missing=handle) or [0]
    records = paginate(codes, exceptions, stride) if stream else codes
    code = plan_tree(top[:, ids], weights[ids], masks, exceptions)
    used = sorted({j for j in code if j < 256})
    ids = [ids[j] for j in used]
    code = [used.index(j) if j < 256 else j for j in code]
    blocks = ",\n  ".join(packed(code[i:i+256], 32) for i in range(0, len(code), 256))
    certs = ",\n  ".join(f"⟨{packed(weights[j], 16)}, {packed(top[:, j], 32)}⟩" for j in ids)
    values = ",\n  ".join(hex(v) for v in records)
    checks = ",\n  ".join(losses)
    kind = "LinearPivot" if linear else "Compact"
    if weighted:
        kind = "WeightedPivot"
    if stream:
        kind = "Stream" + kind
    name = f"{kind}{r}_{k}"
    module = "ChartWalshLinear" if linear else "ChartWalshCompact"
    bank = "Stream" if stream else "Compact"
    cert = f"(Pivot.{bank}.safe patterns{r} evidence)"
    guard = f"(evidence.accept {k})"
    extra = ""
    if stream and len(losses) >= 4:
        from middle_rows import exterior
        peaks = [exterior(w)[0] for w in words]
        planes = [sum(((value >> b) & 1) << i for i, value in enumerate(peaks))
                  for b in range(4)]
        fields = ", ".join(map(hex, planes))
        extra = f"""private def scores : GraphCutSpan.Peaks := ⟨{fields}⟩

private theorem scores_ok : Pivot.peakTable {r} {k} scores = true := by kernel_check_true

"""
        guard = f"(evidence.fast scores {k})"
        cert = f"(Pivot.Stream.fast_safe patterns{r} evidence scores scores_ok)"
    if linear:
        lines = ",\n  ".join(sections)
        extra += f"""private def sections : Array (List (LocalDoubleCut.Polar.LinearGroup {r})) := #[
  {lines}]

private def route := Pivot.Spaces.alternate {guard} (Pivot.linearCheck {k} sections)

"""
        guard = "route"
        cert = f"(Pivot.Spaces.Safe.alternate {cert} (Pivot.linear_safe patterns{r} sections))"
    if weighted:
        module = "ChartWalshTickets"
        extra += certified_tickets(tickets, r, k)
        guard = "prices"
        cert = f"(Pivot.Spaces.Safe.alternate {cert} (Pivot.paidMask_safe patterns{r} tickets))"
    if stream:
        module += "\nimport Levine.ChartWalshPeak"
    if star:
        module += "\nimport Levine.LocalDoublePolarData.Star4406"
        guard = f"(LocalDoubleCut.Polar.Star4406.guard {guard})"
        cert = f"(LocalDoubleCut.Polar.Star4406.safe {cert})"
    print(name, len(ids), len(codes), len(losses), len(code), flush=True)
    text = f"""import Levine.{module}
import Levine.Quotient.Archive.Dims{r}

namespace Levine.ChartWalshPrice.{name}
open Adaptive SpaceCensus

set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨{cost}, [
  {certs}]⟩

private def evidence : Pivot.{bank} {r} := ⟨#[
  {values}], #[
  {checks}]⟩

{extra}private def hints : Guide := #[
  {blocks}]

private theorem valid_prices : fastValid {r} {k} plan = true := by kernel_check_true
private theorem all_lifts : Pivot.Spaces.check {r} plan {guard} hints = true := by kernel_check_true

theorem checked : PhysicalChartRanks.Checked (Archive.basis {r} {k}) :=
  Pivot.Spaces.checked (Archive.dims{r} {k} (by decide) (by decide))
    patterns{r} plan {guard} hints valid_prices
    {cert} all_lifts

end Levine.ChartWalshPrice.{name}
"""
    (out / (name + ".lean")).write_text(text)
    return exceptions


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("keys", nargs="+", metavar="rank/index")
    parser.add_argument("--linear", action="store_true")
    parser.add_argument("--weighted", action="store_true")
    parser.add_argument("--stream", action="store_true")
    args = parser.parse_args()
    rows, weights = data()
    for key in args.keys:
        emit(rows, weights, *map(int, key.split("/")), linear=args.linear, weighted=args.weighted,
             stream=args.stream)
