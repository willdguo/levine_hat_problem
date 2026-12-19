"""Provide small, independently checkable payment groups on rank-six images."""
import numpy as np


def new_addresses(f, xs, selected):
    """Assign a successful address only to the first price paying it."""
    live = np.arange(xs.shape[1], dtype=np.int32)
    result = []
    for j in selected:
        ok = f[xs[:, live], j].sum(axis=0) >= 0
        result.append(live[ok])
        live = live[~ok]
    return result, live


def collect(select, portions):
    def choose(p, f, xs, reused):
        selected, left = select(f, xs, reused)
        if xs.shape == (8, 1 << 18) and len(selected) > 1:
            portions[p], unpaid = new_addresses(f, xs, selected)
            assert np.array_equal(unpaid, left)
        return selected, left
    return choose


def mask(points):
    if len(points) <= 1024:
        packed = sum(int(a) << (18*j) for j, a in enumerate(points))
        return f"Payments.sparse 18 {len(points)} {packed:#x}"
    live = np.zeros(1 << 18, dtype=bool)
    live[points] = True
    if len(points) >= live.size - 1024:
        return f"((1 <<< 262144) - 1) ^^^ {mask(np.flatnonzero(~live))}"
    bits = np.packbits(live, bitorder="little").tobytes()
    return hex(int.from_bytes(bits, "little"))


def combine(names):
    if len(names) == 1:
        return names[0]
    m = len(names)//2
    a, pa = combine(names[:m])
    b, pb = combine(names[m:])
    return f"({a} ||| {b})", f"(Payments.join {pa} {pb})"


def proof(k, p, choices, portions):
    """The union of the claimed masks must cover every unguarded lift."""
    dense, small = [], []
    for j, fresh in zip(choices[p], portions[p], strict=True):
        if len(fresh):
            (small if len(fresh) <= 48 else dense).append((j, fresh))
    if not small and len(dense) <= 3:
        return ""
    common = f"rotation6 scheme{p} (pool.extend plan {p})"
    text = ""
    pieces = []
    for i in range(0, len(dense), 3):
        name = f"pay{p}_{len(pieces)}"
        batch = dense[i:i+3]
        indices = [j for j, _ in batch]
        points = np.concatenate([a for _, a in batch])
        text += f"""private def {name} : ℕ := {mask(points)}
private theorem {name}_ok : Payments.check {common} {indices} {name} = true :=
  by kernel_check_true
private theorem {name}_paid : Payments.Paid {common} {name} :=
  Payments.paid {indices} {name}_ok

"""
        pieces.append((name, name + "_paid"))
    while small:
        upto = 1
        size = len(small[0][1])
        while upto < len(small) and size + len(small[upto][1]) <= 128:
            size += len(small[upto][1])
            upto += 1
        name = f"pay{p}_{len(pieces)}"
        rows = ",\n  ".join(f"({j}, {a.tolist()})" for j, a in small[:upto])
        del small[:upto]
        text += f"""private def {name} : Payments.Tiny := [
  {rows}]
private theorem {name}_ok : Payments.tinyCheck 6 scheme{p} (pool.extend plan {p}) {name} = true :=
  by kernel_check_true
private theorem {name}_paid : Payments.Paid {common} (Payments.tinyMask {name}) :=
  Payments.tinyPaid {name} {name}_ok

"""
        pieces.append((f"(Payments.tinyMask {name})", name + "_paid"))
    union, paid = combine(pieces)
    return text + f"""private def covered{p} : ℕ := {union}
private theorem covered{p}_paid : Payments.Paid {common} covered{p} :=
  {paid}
private theorem rest{p} : Payments.test 6 scheme{p} guard addr{p} {p} covered{p} = true :=
  by kernel_check_true
private theorem resolved{p} : Star.Resolved 6 {k} (pool.extend plan {p}) guard {p} :=
  Payments.resolved (rot:=rotation6) rotation6_ok patterns6 scheme{p} (pool.extend plan {p})
    guard addr{p} {p} covered{p}_paid rest{p}

"""


def certificates(k, choices, portions, resolved):
    # Keep the remaining complete images in separate declarations too.
    text = ""
    checked = {}
    for p in range(51, 66):
        if p not in choices:
            continue
        paid = proof(k, p, choices, portions) if p in portions else ""
        if paid:
            text += paid
            resolved[p] = f"resolved{p}"
        else:
            checked[p] = f"charged{p}"
            text += f"""private theorem charged{p} : Star.test rotation6 plan pool guard hints bank {p} = true :=
  by kernel_check_true

"""
    return text, checked
