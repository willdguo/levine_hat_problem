"""Use affine actions to cover many full-image lifts with one guard check."""
import numpy as np

from fixed_signed import stabilizer
from orbit_walsh import _moves
from rank4.rotations import move, rot


def _address_dual(mapping):
    inverse = np.argsort(mapping)
    return [sum(((z & int(inverse[1 << j])).bit_count() % 2) << j
                for j in range(8)) for z in range(256)]


def _combine(x, label):
    value = 0
    for j in range(4):
        if label & (1 << j):
            value ^= (x >> (4*j)) & 15
    return (value << 4) + label


def _actions(words, group):
    """Propose the induced affine map on an address of four normals."""
    address = {v: j for j, v in enumerate(words)}
    for g, moved in zip(group, move(words, group), strict=True):
        if not rot[g]:
            continue
        mapping = [address[x] for x in moved]
        dual = _address_dual(mapping)
        units = {dual[z] % 16: z for z in range(16)}

        def image(x):
            new = [dual[_combine(x, units[1 << j])] >> 4 for j in range(4)]
            return sum(y << (4*j) for j, y in enumerate(new))

        shift = image(0)
        cols = [image(1 << j) ^ shift for j in range(16)]
        values = np.full(65536, shift, dtype=np.uint16)
        for j, col in enumerate(cols):
            values[1 << j : 2 << j] = values[:1 << j] ^ col
        steps = _moves([mapping[1 << j] for j in range(8)])
        toggles = [j for j in range(16) if shift & (1 << j)]
        action = f"⟨⟨{rot[g]}, {steps}⟩, {_moves(cols)}, {toggles}⟩"
        yield values, action


def _index(dual):
    blocks = {x % 16: x >> 4 for x in dual}
    return sum(blocks[1 << j] << (4*j) for j in range(4))


def plan(k, words, misses):
    """Choose seed addresses from the orbits of the remaining lifts."""
    active = np.array(sorted(_index(d) for d in misses if len(d) == 15), dtype=np.int32)
    if len(active) < 240:
        return None
    actions = list(_actions(words, stabilizer(4, k)))
    if not actions:
        return None
    ranks = np.full(65536, 65536, dtype=np.int32)
    ranks[active] = active
    seed = active.copy()
    for perm, _ in actions:
        seed = np.minimum(seed, ranks[perm[active]])
    reps = np.unique(seed)
    if len(reps) * 2 > len(active):
        return None
    visible = np.zeros(65536, dtype=bool)
    visible[reps] = True
    required = np.zeros(65536, dtype=bool)
    required[active] = True
    used = {}
    steps = []
    while not visible[active].all():
        missing = required & ~visible

        def score(j):
            perm, desc = actions[j]
            hit = visible[perm] & ~visible
            return (2 * (hit & missing).sum() + hit.sum()) / (
                100 + len(desc) // 12 + (0 if j in used else 40))

        j = max(range(len(actions)), key=score)
        steps.append(used.setdefault(j, len(used)))
        visible |= visible[actions[j][0]]
    print(f"4/{k} affine closure: {len(reps)} seeds for {len(active)} lifts, "
          f"{len(steps)} steps using {len(used)} actions", flush=True)
    return set(map(int, reps)), [actions[j][1] for j in used], steps


def restrict(misses, plan):
    return {d: p for d, p in misses.items() if len(d) == 15 and _index(d) in plan[0]}


def certificate(k, plan, root):
    seeds, actions, steps = plan
    mask = sum(1 << x for x in seeds)
    text = "open GraphCutSpan.Fixed.Symmetry\n\n"
    for j, action in enumerate(actions):
        text += f"""private def lift{j} : Lift 4 16 :=
  {action}

"""
    cs = ", ".join("lift" + str(i) for i in steps)
    return text + f"""private def moves : List (Lift 4 16) := [{cs}]
private def seeds : ℕ := {hex(mask)}

private theorem lift_ok : moves.all (Lift.valid {k} complete.scheme) = true :=
  by kernel_check_true

private theorem reaches : GraphCutSpan.Fixed.Symmetry.done 16 seeds residualMask moves = true :=
  by kernel_check_true

private def affineGuard := covered seeds moves complete

private theorem affineGuard_ok : Pivot.Spaces.Safe 4 {k} affineGuard :=
  covered_safe patterns4 guard_ok {root} lift_ok

private theorem graphics :
    LocalDoubleCut.Full.test grid4.rotate {k} columns (direct complete)
      (pool.extend plan 66) affineGuard 66 = true :=
  test_of_done patterns4 graphicMask reaches

private theorem full : Star.Resolved 4 {k} (pool.extend plan 66) affineGuard 66 :=
  LocalDoubleCut.Full.resolved (rot:=grid4.rotate) layout4.rotate patterns4 columns (direct complete)
    (pool.extend plan 66) affineGuard 66 graphics

end

"""
