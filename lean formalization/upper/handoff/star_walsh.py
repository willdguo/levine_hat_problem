"""Propose prices for entire tables of lifts, including vertex shortfalls."""
from argparse import ArgumentParser
from functools import partial

import numpy as np

from adaptive_walsh import OUT, caps, cuts, data, packed as pack, tables
from bundle_walsh import addresses, routes
from exterior_hints import EXTRA
from middle_rows import bases
from pivot_intervals import combine
from vertex_walsh import pool, spectrum


def frequencies(r, ss):
    """List each linear lifting of a basis, with the first row varying fastest."""
    ids = np.arange(1 << (r*len(ss)), dtype=np.int32)
    cols = [np.zeros_like(ids)]
    for j, s in enumerate(ss):
        normal = (((ids >> (r*j)) & ((1 << r)-1)) << 4) + s
        cols.extend([a ^ normal for a in cols])
    return np.array(cols, dtype=np.int32)


def page_frequencies(r, page):
    xs = frequencies(4, [1,2,4,8])
    for j in range(4):
        high = (page >> ((r-4)*j)) & ((1 << (r-4))-1)
        for label in range(16):
            if (label >> j) & 1:
                xs[label] ^= high << 8
    return xs


def select(f, xs, reused, *, cache_failed=False):
    """Greedily cover the lifts. Sampling affects only the choice of prices."""
    keep = []
    left = np.arange(xs.shape[1], dtype=np.int32)
    failed = np.zeros(len(left), dtype=bool) if cache_failed else None

    def passing(ids):
        # Reuse affects only the selection weights. An address that
        # failed every price can never contribute to any subsequent gain.
        # Filter within each sample or chunk to preserve its boundaries.
        if failed is not None:
            ids = ids[~failed[ids]]
        scores = f[xs[0, ids]]
        for a in xs[1:]:
            scores += f[a[ids]]
        success = scores >= 0
        if failed is not None:
            failed[ids] = ~success.any(axis=1)
        return success

    while left.size:
        sample = left if left.size <= 384 else left[(np.arange(384) * left.size)//384]
        passers = passing(sample)
        gain = passers.sum(axis=0)
        if not gain.any():
            # Remaining successes, if any, could be outside the sample.
            if len(sample) == len(left):
                break
            rest = np.setdiff1d(left, sample, assume_unique=True)
            for i in range(0, len(rest), 384):
                chunk = rest[i:i+384]
                if failed is not None and failed[chunk].all():
                    continue
                avail = passing(chunk)
                if avail.any():
                    passers = avail
                    break
            else:
                break
            gain = passers.sum(axis=0)
        gain = 5*gain + np.where(reused, 2*gain, 0)
        new = []
        while gain.max() > 0:
            j = int(gain.argmax())
            new.append(j)
            passers = passers[~passers[:, j]]
            if not len(passers):
                break
            gain = passers.sum(axis=0)
            gain = 5*gain + np.where(reused, 2*gain, 0)
        for j in new:
            keep.append(j)
            reused[j] = True
            ok = f[xs[0, left], j]
            for a in xs[1:]:
                ok += f[a[left], j]
            left = left[ok < 0]
    return keep, left


def propose(rows, weights, r, k, max_dim=3, graphic=False, filters=None, frames=None, page_pivots=None,
            graphic_payments=None, omitted=(), page_subset=None, selector=None,
            page_scores=None, select_prices=select):
    cost, bs, masks = rows[r, k]
    masks = sorted(masks, key=lambda m: (m.bit_count(),m))
    if len(masks) > 66 and max_dim < 4:
        raise ValueError("four-dimensional image requires pages")
    weights = weights[weights.sum(axis=1) <= 8192]
    words = cuts(bs)
    upper = caps(words, weights)
    _, spec = tables(upper, weights)
    normal = spec[len(words):]
    entries = pool()
    deg = ((words[:, None] >> np.arange(15)) & 1).astype(np.int32)
    edge, threshold = entries[:, :15], entries[:, 15]
    loss = np.maximum(0, threshold - deg @ edge.T)
    loss[0] = 0
    fees = 2*edge.sum(axis=1, dtype=np.int32) + 1
    summed = spectrum(-loss)
    default = np.zeros(len(weights), dtype=bool)
    ext, stars, choices, exceptions = {}, {}, {}, {}
    def place(key, d, xs, f, reused):
        if page_pivots is not None and d == 4 and r == 5:
            import five_walsh
            full = xs
            ss = [1, 2, 4, 8]
            xs = full[:, five_walsh.permitted(words, ss, full)]
        if graphic and d == 4:
            import full_walsh
            full = xs
            xs = full[:, full_walsh.permitted(words, full)]
        if filters is not None and d == 3:
            if r == 4:
                import five_walsh as minor
            else:
                import six_walsh as minor
            full = xs
            ss = bases()[key]
            xs = full[:, minor.permitted(words, ss, full)]
        if frames is not None and d in (1, 2):
            if r == 5:
                import five_frame_walsh as frame_walsh
            else:
                import frame_walsh
            full = xs
            visible, bad = frame_walsh.obstruction(words, bases()[key], xs)
            xs = xs[:,visible]
        if selector is not None and d in (1, 2, 3):
            sel, missing = selector(key, f, xs, reused)
        else:
            sel, missing = select_prices(f, xs, reused)
        if page_scores is not None and d == 4:
            page_scores[key[1]] = np.array([f[xs, j].sum(axis=0) >= 0 for j in sel])
        if graphic and d == 4 and graphic_payments is not None and len(sel) > 6:
            # Include all addresses, even the nongraphic ones. The kernel
            # checks each group before intersecting with the permitted set.
            for start in range(0, len(sel), 5):
                paid = np.zeros(full.shape[1], dtype=bool)
                stop = min(start + 5, len(sel))
                for j in sel[start:stop]:
                    paid |= f[full, j].sum(axis=0) >= 0
                bits = np.packbits(paid, bitorder="little").tobytes()
                graphic_payments.append((start, stop, int.from_bytes(bits, "little")))
        if page_pivots is not None and d == 4 and r == 6:
            import six_walsh
            # At rank six a price often covers an entire page. Seek
            # contractions just for addresses that still need a proof.
            ss = [1, 2, 4, 8]
            failed = xs[:, missing]
            active = np.ones(len(missing), dtype=bool)
            page_pivots[key[1]] = six_walsh.pivots(words, ss, failed, active)
            if len(missing):
                missing = missing[six_walsh.permitted(words, ss, failed)]
        if page_pivots is not None and d == 4 and r == 5:
            active = np.ones(full.shape[1], dtype=bool)
            for j in sel:
                active &= (f[full, j].sum(axis=0) < 0)
            page_pivots[key[1]] = five_walsh.pivots(words, ss, full, active)
        if frames is not None and d in (1, 2):
            active = np.ones(full.shape[1], dtype=bool)
            for j in sel:
                active &= (f[full, j].sum(axis=0) < 0)
            frames[key] = frame_walsh.cover(bad, active)
        if filters is not None and d == 3:
            active = np.ones(full.shape[1], dtype=bool)
            for j in sel:
                active &= (f[full, j].sum(axis=0) < 0)
            filters[key] = minor.pivots(words, ss, full, active)
        # The basis order determines the input slot, and the label
        # order determines how the mask is represented in the guard.
        for ix in missing:
            dual = tuple(sorted(map(int, xs[1:, ix]), key=lambda a:a % 16))
            exceptions[dual] = len(exceptions)
        placements = []
        for j in sel:
            if j < len(weights):
                ext.setdefault(j, len(ext))
                placements.append((False, ext[j]))
            else:
                j -= len(weights)
                by_dim = stars.setdefault(d, {})
                by_dim.setdefault(j, len(by_dim))
                placements.append((True, by_dim[j]))
        choices[key] = placements

    for d in range(max_dim, -1, -1):
        fee = fees - (r+5-d)*threshold
        f = np.concatenate((normal, 5*(summed-fee)), axis=1)
        reused = np.zeros(len(weights)+len(entries), dtype=bool)
        reused[:len(weights)] = default
        for p, ss in enumerate(bases()):
            if len(ss) != d or p >= len(masks) or p in omitted:
                continue
            assert d == 0 or all((masks[p] >> x)&1 for x in ss)
            if d == 4:
                pages = range(1 << (4*(r-4))) if page_subset is None else page_subset
                for page in pages:
                    place((p,page), d, page_frequencies(r, page), f, reused)
            else:
                place(p, d, frequencies(r, ss), f, reused)
        default = reused[:len(weights)].copy()
    certs = [f"⟨{pack(weights[j], 16)}, {pack(upper[:,j], 32)}⟩" for j in ext]
    star_rows = []
    for d, group in stars.items():
        for j in group:
            top = loss[:, j] + 256
            top[0] += int(fees[j] - (r+5-d)*threshold[j])
            # 16 * 80 = 5 * 256. Subtracting five times the upper
            # table therefore gives the desired signed profit.
            e = list(map(int,edge[j]))
            star_rows.append(f"⟨{d}, ⟨⟨0, {threshold[j]}, !{e}⟩, ⟨80, {pack(top,32)}⟩⟩⟩")
    indices = {p:[j+len(ext) if is_star else j for is_star,j in xs]
               for p,xs in choices.items()}
    print(f"{r}/{k} exterior {len(ext)}, stars {len(star_rows)}, "
          f"uses {sum(map(len, indices.values()))}, left {len(exceptions)}", flush=True)
    return cost, list(map(int, words)), certs, star_rows, indices, exceptions


HEADER = "import Levine.ChartWalshStarPacked\n"


def page_proof(r, choices, misses, page_pivots=None, words=None, k=None, sparse=False, stacked=False,
               page_steps=None):
    from itertools import combinations
    from bundle_walsh import route
    from paged_walsh import rearrange, segments

    q = 4*(r-4)
    count = 1 << q
    small = "\n".join(f"  | {list(v)} => {route(4,v)}" for n in range(5)
                      for v in combinations(range(4),n))
    cases = []
    for dual, code in misses.items():
        if len(dual) != 15 or not code:
            continue
        tails = [dual[(1 << i)-1] >> 4 for i in range(4)]
        y = sum((t >> 4) << ((r-4)*j) for j,t in enumerate(tails))
        x = sum((t & 15) << (4*j) for j,t in enumerate(tails))
        cases.append(f"  | {y}, {x} => {code}")
    addr = "\n".join(cases)
    retained = range(count) if page_steps is None else sorted(page_pivots)
    entry = "\n".join(f"  | {j} => {choices[66,j]}" for j in retained)
    pages, completed = segments("page", "checkPage", [(i,i+1) for i in range(count)])
    shared = f"""private def scheme : Scheme {4*r} := {routes(r,[1,2,4,8])}

private def localRoute : List ℕ → Route 16
{small}
  | _ => ⟨[], []⟩

private def layout : Pages.Layout {4*r} 16 := ⟨{rearrange(r)}, localRoute⟩
private theorem order : scheme.valid {r} 66 = true := by kernel_check_true
private theorem split_ok : Pages.valid {r} 4 {q} layout scheme = true := by kernel_check_true
private theorem inverse : layout.invertible = true := by kernel_check_true

private def pagePrices : ℕ → List ℕ
{entry}
  | _ => []

private def address : ℕ → ℕ → ℕ
{addr}
  | _, _ => 0

private def lastPlan := pool.extend plan 66
"""
    if page_pivots is not None:
        assert r in (5, 6)
        method = 'Five' if r == 5 else 'Six'
        algorithm = "stacked" if stacked else "sparse"
        test = algorithm + "Test" if sparse else "test"
        if sparse and page_steps is None:
            completed = f"(LocalDoubleCut.{method}.Page.covered_of_{algorithm} {completed})"
        base = [sum(((int(words[16 << j]) >> e) & 1) << j for j in range(r))
                for e in range(15)]
        columns = ",\n  ".join(route(r, [j for j in range(4) if (v >> j) & 1])
                               for v in range(1, 16))
        pivots = "\n".join(f"  | {y} => {page_pivots[y]}" for y in retained)
        shared += f"""
private def columns : LocalDoubleCut.Full.Table {r} {4*r} := ⟨!{base}, ![
  {columns}]⟩
private def pivots : ℕ → List LocalDoubleCut.{method}.Pivot
{pivots}
  | _ => []
private theorem columns_ok : columns.valid {k} scheme.basis = true := by kernel_check_true
private theorem routes_ok : LocalDoubleCut.{method}.Page.routesOk columns layout = true :=
  by kernel_check_true
"""
        if page_steps is not None:
            import rank6_descent
            return shared + rank6_descent.render(k, page_steps, pages, completed)
        return shared + f"""private def checkPage :=
  LocalDoubleCut.{method}.Page.{test} grid4.rotate columns layout scheme lastPlan
    pagePrices pivots guard address

{pages}

private theorem full : Star.Resolved {r} {k} lastPlan guard 66 :=
  LocalDoubleCut.{method}.Page.resolved (rot:=grid4.rotate) layout4.rotate patterns{r}
    columns layout scheme lastPlan pagePrices pivots guard address
    columns_ok routes_ok order split_ok inverse
    {completed}

"""
    return shared + f"""private def checkPage :=
  Pages.checkOrGuard {r} {q} grid4.rotate layout scheme lastPlan pagePrices guard address

{pages}

private theorem full : Pages.Covered {r} lastPlan guard 66 :=
  Pages.covered (rot:=grid4.rotate) layout4.rotate patterns{r} layout scheme lastPlan pagePrices guard
    address order split_ok rfl inverse
    {completed}

"""


def graphic_proof(k, words, choices, misses):
    import full_walsh
    ss = [1,2,4,8]
    addr = addresses(4, ss, misses, True)
    return f"""private def columns : LocalDoubleCut.Full.Table 4 16 := {full_walsh.table(words)}

private def complete : Sparse.Entry 16 := ⟨{routes(4,ss)}, {choices[66,0]}, {addr}⟩

private theorem graphics :
    LocalDoubleCut.Full.test grid4.rotate {k} columns complete (pool.extend plan 66) guard 66 = true :=
  by kernel_check_true

private theorem full : Star.Resolved 4 {k} (pool.extend plan 66) guard 66 :=
  LocalDoubleCut.Full.resolved (rot:=grid4.rotate) layout4.rotate patterns4 columns complete
    (pool.extend plan 66) guard 66 graphics

"""


def contracted_proofs(words, k, choices, filters, last, sparse=False, stacked=False):
    import five_walsh
    text = ""
    proof = f"(Star.Tail.step (a:=66) (by decide) {last} Star.Tail.done)"
    for p in reversed(range(51,66)):
        if p not in choices:
            continue
        algorithm = "stacked" if stacked and len(filters[p]) > 1 else "sparse"
        tactic = (f"by\n    apply LocalDoubleCut.Five.test_of_{algorithm}\n    kernel_check_true"
                  if sparse else "by kernel_check_true")
        ss = bases()[p]
        t = five_walsh.table(words, ss, filters[p])
        text += f"""private def five{p} : LocalDoubleCut.Five.Table 12 := {t}
private def entry{p} : Sparse.Entry 12 := ⟨scheme{p}, {choices[p]}, addr{p}⟩
private theorem ok{p} :
    LocalDoubleCut.Five.test grid4.rotate {k} five{p} entry{p} (pool.extend plan {p}) guard {p} = true :=
  {tactic}

private theorem resolved{p} : Star.Resolved 4 {k} (pool.extend plan {p}) guard {p} :=
  LocalDoubleCut.Five.resolved (rot:=grid4.rotate) layout4.rotate patterns4 five{p}
    entry{p} (pool.extend plan {p}) guard {p} ok{p}

"""
        proof = f"(Star.Tail.step (a:={p}) (by decide) (Or.inr resolved{p})\n      {proof})"
    return text, proof


def reserve_short_pointer(r, k, misses, evidence):
    """The empty image uses only 24 bits instead of a full guide entry.

    Its address is encoded as 256 * (1 + a). Exchange its pointer with
    zero if needed. Every other lookup still goes through the same checker
    at the original pointer, with the cut mask supplied by Lean unchanged.
    """
    wide = misses.get((), 0)
    if wide < (1 << 24) - 1:
        return misses, evidence

    def swap(i):
        return 0 if i == wide else (wide if i == 0 else i)

    pointers = {d: swap(i) for d, i in misses.items()}
    wrapped = f"""namespace OriginalGuide

{evidence}
end OriginalGuide

private def exchangePointer (a : ℕ) :=
  if a = {wide} then 0 else if a = 0 then {wide} else a

private def guard (a b : ℕ) := OriginalGuide.guard (exchangePointer a) b

private theorem guard_ok : Pivot.Spaces.Safe {r} {k} guard := by
  intro n i j distinct odd image rank a b rep pass
  exact OriginalGuide.guard_ok i j distinct odd image rank (exchangePointer a) b rep pass

"""
    return pointers, wrapped


def emit(rows, weights, r, k, out=OUT, graphic=False, contracted=False,
         frames=False, five=False, packed=False, six=False, six_pages=False,
         packed_rates=False, fast_packets=False, priced_packets=False, fixed=False,
         sparse_occupancy=False, stacked_occupancy=False, share=False, orbit=False,
         small_sections=False, image_orbits=False, lift_orbits=False, five_frames=False,
         partial_prices=False, page_descent=False):
    import batch_polar
    page_subset = page_steps = None
    if page_descent:
        if r != 6 or len(rows[r, k][2]) != 67 or fixed:
            raise ValueError("page descent requires an unpinned rank-six chart with the full image")
        import rank6_descent
        six_pages = stacked_occupancy = image_orbits = True
        page_subset, page_steps = rank6_descent.schedule(k, cuts(rows[r, k][1]))
    sparse_occupancy = sparse_occupancy or stacked_occupancy
    fast_packets = fast_packets or priced_packets
    packed_rates = packed_rates or fast_packets
    packed = packed or packed_rates or fixed or small_sections
    pages = len(rows[r,k][2]) == 67
    portions = {}
    selector = None
    select_prices = partial(select, cache_failed=True) if page_descent or partial_prices else select
    if partial_prices:
        if r != 6 or len(rows[r,k][2]) < 66:
            raise ValueError("partial prices need rank-six charts with three-dimensional images")
        import payment_walsh
        selector = payment_walsh.collect(select_prices, portions)
        image_orbits = True
    if five_frames:
        six = image_orbits = True
    if six and (r != 5 or len(rows[r,k][2]) < 66):
        raise ValueError("expected rank five with three-dimensional images")
    five = five or (six and pages)
    if five and (r != 5 or not pages):
        raise ValueError("the rank-five contraction needs the full image")
    if six_pages and (r != 6 or not pages):
        raise ValueError("six-dimensional pages require rank six and the full image")
    page_pivots = {} if five or six_pages else None
    if frames and r != 4:
        raise ValueError("the contraction tables require rank four")
    contracted = contracted or (frames and len(rows[r,k][2]) >= 66)
    chosen = {} if frames or five_frames else None
    if contracted and (r != 4 or len(rows[r,k][2]) < 66):
        raise ValueError("expected rank four with three-dimensional images")
    filters = {} if contracted or six else None
    graphic = graphic or (contracted and pages)
    if graphic and (r != 4 or not pages):
        raise ValueError("expected rank four with the full image")
    graphic_payments = [] if sparse_occupancy else None
    # The rank-four fixed tables predate the additional prices.
    if (not fixed or r == 5) and (r, k) in EXTRA:
        weights = np.vstack((weights, np.asarray(EXTRA[r, k], dtype=np.int32)))
    if lift_orbits:
        if not graphic:
            raise ValueError("lift orbits require the full rank-four image test")
        image_orbits = orbit = True
    full_plan = None
    omitted = {}
    if image_orbits:
        import image_walsh
        pinned = ()
        if fixed:
            import fixed_space
            pinned = fixed_space.FIXED[r, k]
        omitted = image_walsh.schedule(r, k, len(rows[r,k][2]), pinned)
    cost, words, certs, prices, choices, misses = propose(
        rows, weights, r, k, 4 if pages else 3, graphic, filters, chosen, page_pivots,
        graphic_payments, omitted, page_subset=page_subset, selector=selector,
        select_prices=select_prices)
    if orbit:
        import orbit_walsh
        pinned = ()
        if fixed:
            import fixed_space
            pinned = fixed_space.FIXED[r, k]
        misses, actions, links = orbit_walsh.quotient(r, k, words, misses, pinned)
    if fixed:
        import fixed_space
        import section_batch
        evidence = fixed_space.guard(r, k, words, misses, packed_rates=packed_rates,
                                     fast_packets=fast_packets, priced_packets=priced_packets,
                                     small_sections=small_sections)
    elif misses:
        try:
            evidence = batch_polar.produce(r, k, words, list(misses))
        except ValueError:
            if packed:
                import section_batch
                # The rank-six translation argument prices the exceptional
                # spaces after the ordinary image and symmetry reductions.
                if r == 6 and k in (1, 65) and page_descent:
                    from fiber65 import guard as signed_guard
                else:
                    signed_guard = section_batch.signed_cases
                evidence = signed_guard(
                    r, k, words, misses, packed_rates=packed_rates, fast_packets=fast_packets,
                    priced_packets=priced_packets, small_sections=small_sections)
            else:
                evidence = batch_polar.signed_cases(r, k, words, misses)
    else:
        evidence = f"""private def guard (_ _ : ℕ) := false

private theorem guard_ok : Pivot.Spaces.Safe {r} {k} guard := by
  intro n i j _ _ _ _ a m _ h
  contradiction

"""
    if orbit:
        misses, evidence = orbit_walsh.expand(r, k, misses, actions, links, evidence)
    misses, evidence = reserve_short_pointer(r, k, misses, evidence)
    if small_sections and " : Section.Packet :=" in evidence:
        evidence = "-- Generated with --small-sections.\n" + evidence
    rot, ok = f"grid{r}.rotate", f"layout{r}.rotate"
    if r == 6:
        rot, ok = "rotation6", "rotation6_ok"
    name = f"SignedPivot{r}_{k}"
    main = ",\n  ".join(certs)
    vert = ",\n  ".join(prices)
    text = HEADER + f"""import Levine.PolarBatchData
import Levine.PolarSectionColumns
import Levine.ChartWalshTickets
import Levine.ChartWalshRotation
import Levine.ChartWalshIntervals
import Levine.Quotient.Archive.Dims{r}

namespace Levine.ChartWalshPrice.{name}

open Adaptive SpaceCensus
open Levine.LocalDoubleCut.Grid Pivot.Parallel.Bundle GraphCutSpan.Kernel ChartWalsh.Intervals
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def plan : Plan := ⟨{cost}, [
  {main}]⟩

private def pool : Star.Pool := ⟨[
  {vert}]⟩

private theorem valid : fastValid {r} {k} plan = true := by kernel_check_true
private theorem star_ok : pool.fast {r} {k} = true := by kernel_check_true

{evidence}"""
    if fixed or (r == 6 and k in (1, 65) and page_descent):
        if (r, k) == (4, 307):
            imports = "".join("import Levine.FixedSpaces." + fixed_space.module(r, k, d) +
                              "Routes\n" for d in fixed_space.FIXED[r, k])
        else:
            imports = f"import Levine.FixedSpaces.Chart{r}_{k}Relabel\n"
        text = text.replace("import Levine.PolarBatchData\n", imports + "import Levine.PolarBatchData\n")
    if orbit:
        text = text.replace("import Levine.PolarBatchData\n",
                            "import Levine.ChartWalshSymmetry\nimport Levine.PolarBatchData\n")
    if sparse_occupancy:
        checker = "LocalDoubleStackedSearch" if stacked_occupancy else "LocalDoubleRosterSearch"
        text = text.replace("import Levine.PolarBatchData\n",
                            f"import Levine.{checker}\nimport Levine.PolarBatchData\n")
    if packed and "Section.Packet" in evidence:
        base = "PolarSectionRates" if packed_rates else "PolarSectionBatch"
        if fast_packets:
            base = "PolarSectionFast"
        if priced_packets:
            base = "PolarSectionScores"
        text = text.replace("import Levine.PolarSectionColumns\n", f"import Levine.{base}\n")
    if pages:
        text = "import Levine.ChartWalshStarPages\n" + text
        if graphic:
            text = "import Levine.LocalDoubleFull\n" + text
            active = misses
            if lift_orbits:
                import full_orbits
                full_plan = full_orbits.plan(k, words, misses)
                if full_plan:
                    active = full_orbits.restrict(misses, full_plan)
            text += graphic_proof(k, words, choices, active)
            if (packed and "Section.Packet" in evidence) or graphic_payments or full_plan:
                import section_batch
                text = section_batch.split_graphics(
                    text, k, misses, choices[66, 0], graphic_payments, full_plan)
        else:
            if five:
                text = "import Levine.LocalDoubleFivePage\n" + text
            if six_pages:
                text = "import Levine.LocalDoubleSixPage\n" + text
            if page_steps is not None:
                text = "import Levine.ChartWalshPageSix\n" + text
            text += page_proof(r, choices, misses, page_pivots, words, k, sparse_occupancy,
                               stacked_occupancy, page_steps)
    hints = [0]*67
    patterns = []
    for p, ss in enumerate(bases()):
        if p not in choices:
            continue
        ds = choices[p]
        if not p:
            if ds:
                hints[0] = ds[0]
            else:
                i = 0
                for bit in reversed(range(r)):
                    hints[i] = (1 << bit) + 256*len(hints)
                    i = len(hints)
                    hints.append(0)
                hints[i] = 256*(1+misses[()])
            continue
        addr = addresses(r, ss, misses, True, displaced=(r == 6 and pages and partial_prices))
        dim = r*len(ss)
        text += f"private def scheme{p} : Scheme {dim} := {routes(r, ss)}\n"
        text += f"private def addr{p} : ℕ → ℕ := {addr}\n\n"
        patterns.append(f"  | {p} => ⟨{dim}, some ⟨scheme{p}, {ds}, addr{p}⟩⟩")
    if contracted:
        text = "import Levine.LocalDoubleFive\nimport Levine.ChartWalshStarTail\n" + text
        last = "(Or.inr full)" if pages else "(Or.inl (by kernel_check_true))"
        more, tail = contracted_proofs(words, k, choices, filters, last, sparse_occupancy, stacked_occupancy)
        text += more
    if six:
        import six_walsh
        text = "import Levine.LocalDoubleSix\nimport Levine.ChartWalshStarTail\n" + text
        last = "(Or.inr full)" if pages else "(Or.inl (by kernel_check_true))"
        more, tail = six_walsh.certificates(words, k, choices, filters, last, sparse_occupancy, stacked_occupancy)
        text += more
    if five_frames:
        import five_frame_walsh
        text = text.replace("import Levine.LocalDoubleSix\n",
                            "import Levine.LocalDoubleSix\nimport Levine.LocalDoubleFiveFrame\n")
        text += five_frame_walsh.certificates(words, k, choices, chosen)
    if frames:
        import frame_walsh
        text = "import Levine.LocalDoubleFrameSearch\nimport Levine.ChartWalshStarTail\n" + text
        if not contracted:
            tail = "Star.Tail.done"
            for p in reversed(range(51,67)):
                tail = f"(Star.Tail.step (a:={p}) (by decide) (Or.inl (by kernel_check_true))\n      {tail})"
        more, tail = frame_walsh.certificates(words, k, choices, chosen, tail, sparse_occupancy, stacked_occupancy)
        text += more
    text += "private def bank : Star.Bank := fun p =>\n  match p.val with\n"
    text += "\n".join(patterns) + "\n  | _ => ⟨0, none⟩\n\n"
    text += f"private def hints : Guide := #[{pack(hints,32)}]\n\n"
    check = f"Star.test {rot} plan pool guard hints bank"
    if image_orbits:
        text = text.replace("import Levine.PolarBatchData\n",
                            "import Levine.ChartWalshImageCases\nimport Levine.PolarBatchData\n")
        resolved = {p: f"resolved{p}" for p in (chosen or {}) if chosen[p]}
        checked = {}
        if partial_prices:
            text = text.replace("import Levine.PolarBatchData\n",
                                "import Levine.ChartWalshPartialPrices\nimport Levine.PolarBatchData\n")
            proofs, checked = payment_walsh.certificates(k, choices, portions, resolved)
            text += proofs
        if contracted or six:
            resolved.update({p: f"resolved{p}" for p in range(51, 66) if p in choices})
        redirects = None
        if page_steps is not None:
            redirects = {66: "(Star.Redirect.other fullSafe (Symmetry.resolved patterns6 order))"}
        elif pages:
            resolved[66] = ("full" if graphic or five or six_pages
                            else "(Star.resolved_of_pages full)")
        text += image_walsh.finish(r, k, words, omitted, resolved, rot, ok, bool(full_plan),
                                   redirects=redirects, checked=checked)
        if share:
            from walsh_groups import contractions
            merged = contractions(text, r)
            if not five_frames or "private theorem shared" in merged:
                text = merged
        (out / (name + ".lean")).write_text(text)
        return
    if frames:
        text += f"""private theorem finished : Star.Tail (fun p =>
    {check} p = true ∨ Star.Resolved 4 {k} (pool.extend plan p) guard p) 0 :=
    {tail}

theorem checked : PhysicalChartRanks.Checked (Archive.basis 4 {k}) :=
  Star.checked_of_alternatives (Archive.dims4 {k} (by decide) (by decide))
    patterns4 plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:={rot}) {ok} bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.{name}
"""
        if share:
            from walsh_groups import contractions
            text = contractions(text, r)
        (out / (name + ".lean")).write_text(text)
        return
    text += f"private def testImage := atIndex ({check})\n\n"
    width = (12 if r >= 5 else 18) if share else 5
    groups = [(0,16)] + [(i, min(i+width,51)) for i in range(16,51,width)]
    step = 1 if r >= 5 else 3
    end = 51 if contracted or six else 66 if pages else 67
    groups += [(i,min(i+step,end)) for i in range(51,end,step)]
    parts = []
    for i,j in groups:
        parts.append(f"part{i}")
        text += f"private theorem part{i} : Segment testImage {i} {j} :=\n  @segment _ {i} {j-i} (by kernel_check_true)\n"
    text += f"""
private theorem covered (p : FourSubspaces.Index) : {check} p = true :=
  ChartWalsh.Intervals.all {combine(parts)} p

theorem checked : PhysicalChartRanks.Checked (Archive.basis {r} {k}) :=
  Star.checked_of_tests (Archive.dims{r} {k} (by decide) (by decide))
    patterns{r} plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:={rot}) {ok} bank covered

end Levine.ChartWalshPrice.{name}
"""
    if contracted or six:
        text = text[:text.index("private theorem covered")] + text[text.index("theorem checked :"):]
        text = text.replace("Star.checked_of_tests", "Star.checked_of_tail").replace(
            "bank covered", f"bank {combine(parts)}\n    {tail}")
    elif pages:
        text = text[:text.index("private theorem covered")] + text[text.index("theorem checked :"):]
        text = text.replace("Star.checked_of_tests", "Star.checked_of_resolved").replace(
            "bank covered", f"bank {combine(parts)} (Star.resolved_of_pages full)")
    if graphic or five or six_pages:
        text = text.replace("(Star.resolved_of_pages full)", "full")
    if share:
        text = text.replace("part16", "shared16")
    (out / (name + ".lean")).write_text(text)


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("keys", nargs="+", metavar="rank/index")
    parser.add_argument("--graphic", action="store_true")
    parser.add_argument("--contracted", action="store_true")
    parser.add_argument("--frames", action="store_true")
    parser.add_argument("--partial-prices", action="store_true",
                        help="split rank-six price tests, using direct lookups for short lists")
    parser.add_argument("--five-frames", action="store_true",
                        help="contract to five dimensions before a final pivot on rank-five charts")
    parser.add_argument("--five", action="store_true")
    parser.add_argument("--packed", action="store_true",
                        help="check linear-section losses for many masks per packet")
    parser.add_argument("--packed-rates", action="store_true",
                        help="use packets and verify the loss tables in parallel by character")
    parser.add_argument("--fast-packets", action="store_true",
                        help="use packed rates and broadcast gate bits by shift and subtraction")
    parser.add_argument("--priced-packets", action="store_true",
                        help="use fast packets and verify gains once for every packet")
    parser.add_argument("--six", action="store_true")
    parser.add_argument("--six-pages", action="store_true")
    parser.add_argument("--page-descent", action="store_true",
                        help="reduce the 256 rank-six pages by checked affine transformations")
    parser.add_argument("--fixed", action="store_true")
    parser.add_argument("--sparse-occupancy", action="store_true",
                        help="check only the forbidden column labels in each roster entry")
    parser.add_argument("--stacked-occupancy", action="store_true",
                        help="combine contraction label tests for each image")
    parser.add_argument("--share", action="store_true",
                        help="verify adjacent images together to share repeated computations")
    parser.add_argument("--orbit", action="store_true",
                        help="transport residual cut masks to representatives under chart symmetries")
    parser.add_argument("--small-sections", action="store_true",
                        help="look for signed proofs using only three auxiliary cuts")
    parser.add_argument("--image-orbits", action="store_true",
                        help="use strict descent on syndrome images under chart symmetries")
    parser.add_argument("--lift-orbits", action="store_true",
                        help="pull back a full-image mask through affine address changes")
    args = parser.parse_args()
    rows, weights = data()
    for key in args.keys:
        emit(rows, weights, *map(int, key.split("/")), graphic=args.graphic,
             contracted=args.contracted, frames=args.frames, five=args.five,
             five_frames=args.five_frames, partial_prices=args.partial_prices,
             packed=args.packed, six=args.six, six_pages=args.six_pages,
             packed_rates=args.packed_rates, fast_packets=args.fast_packets,
             priced_packets=args.priced_packets, fixed=args.fixed,
             sparse_occupancy=args.sparse_occupancy, stacked_occupancy=args.stacked_occupancy,
             share=args.share, orbit=args.orbit, small_sections=args.small_sections,
             image_orbits=args.image_orbits, lift_orbits=args.lift_orbits,
             page_descent=args.page_descent)
