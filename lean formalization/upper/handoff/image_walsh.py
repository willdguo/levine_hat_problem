"""Skip a syndrome image only after proving descent by a chart symmetry."""
import numpy as np

from fixed_signed import stabilizer
from middle_rows import bases, span
from orbit_walsh import _moves
from rank4.rotations import move, rot


# These 66-image charts use smaller groups of price checks. Explicit
# selection preserves the earlier compact proofs when regenerating them.
SEPARATE_IMAGES = {
    81, 93, 98, 111, 113, 117, 145, 162, 182, 189, 233, 248, 256, 306,
    315, 344, 409, 413, 414, 416, 449, 490, 523, 525, 536, 582, 603,
}


def schedule(r, k, count, pinned=()):
    """Choose a short list of moves decreasing all nonminimal image masks."""
    group = stabilizer(r, k)
    masks = np.array([sum((1 << x) >> 1 for x in span(ss)) for ss in bases()[:count]])
    # Every separately imported graph search must keep its image.
    keep = {sum(1 << ((x % 16) - 1) for x in dual) for dual in pinned}
    covered = move(masks, group) < masks
    covered[:, np.isin(masks, list(keep))] = False
    omitted = {}
    while covered.any():
        counts = covered.sum(axis=1)
        j = min(np.flatnonzero(counts == counts.max()), key=lambda i: len(rot[group[i]]))
        for p in np.flatnonzero(covered[j]):
            omitted[int(p)] = int(group[j])
        covered[:, covered[j].copy()] = False
    print(f"{r}/{k} image descent: kept {count - len(omitted)} of {count} "
          f"with {len(set(omitted.values()))} moves", flush=True)
    return omitted


def finish(r, k, words, omitted, resolved, rotation, layout, lift_orbits=False, redirects=None,
           checked=None):
    """Use a checked move or a checked numerical proof at each of 67 indices."""
    address = {x: j for j, x in enumerate(words)}
    units = [words[1 << j] for j in range(r + 4)]
    text = ""
    names = {}
    for g in sorted(set(omitted.values())):
        row = move(units, np.array([g]))[0]
        steps = _moves([address[x] for x in row])
        name = f"descent{len(names)}"
        names[g] = name
        text += f"""private def {name} : GraphCutSpan.Fixed.Symmetry.Action {r} :=
  ⟨{rot[g]}, {steps}⟩
private theorem {name}_ok : {name}.valid {k} = true := by kernel_check_true

"""
    tail = "Star.Tail.done"
    for p in reversed(range(67)):
        if p in omitted:
            name = names[omitted[p]]
            first = f"Or.inr (Star.smaller {name}_ok (by kernel_check_true))"
        elif redirects and p in redirects:
            first = f"Or.inr {redirects[p]}"
        elif p == 66 and lift_orbits:
            first = "Or.inr (Star.Redirect.other affineGuard_ok full)"
        elif p in resolved:
            first = f"Or.inl (Or.inr {resolved[p]})"
        elif checked and p in checked:
            first = f"Or.inl (Or.inl {checked[p]})"
        else:
            first = "Or.inl (Or.inl (by kernel_check_true))"
        tail = f"(Star.Tail.step (a:={p}) (by decide) ({first})\n      {tail})"
        # Release the kernel reduction cache between these image checks.
        if (p == 0 or (r == 6 and k in SEPARATE_IMAGES) or
                ((r, k) == (6, 604) and (p >= 51 or p in (17, 34)))):
            label = f"finished{p}" if p else "finished"
            text += f"""private theorem {label} : Star.Tail (fun p =>
    (Star.test {rotation} plan pool guard hints bank p = true ∨
      Star.Resolved {r} {k} (pool.extend plan p) guard p) ∨ Star.Redirect {r} {k} (pool.extend plan p) p) {p} :=
    {tail}

"""
            tail = label
    return text + f"""theorem checked : PhysicalChartRanks.Checked (Archive.basis {r} {k}) :=
  Star.checked_of_descent (Archive.dims{r} {k} (by decide) (by decide))
    patterns{r} plan pool guard hints (by decide +kernel) (Star.Pool.of_fast star_ok) valid guard_ok
    (rot:={rotation}) {layout} bank (fun p => finished p (Nat.zero_le _))

end Levine.ChartWalshPrice.SignedPivot{r}_{k}
"""
