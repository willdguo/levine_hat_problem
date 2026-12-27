"""Group lift masks by linear changes of the four character coordinates.

Every action is checked on a basis of the entire address space. The
generated Lean guard also checks each proposed mask at lookup time.
"""
import numpy as np

from fixed_signed import stabilizer
from rank4.rotations import move, rot


def _moves(images):
    """Express an address map as controlled flips of output bits."""
    d = len(images)
    rows = [sum(((x >> j) & 1) << i for i, x in enumerate(images)) for j in range(d)]
    steps = []

    def add(i, j):
        rows[j] ^= rows[i]
        steps.append((i, j))

    for j in range(d):
        if not rows[j] & (1 << j):
            add(next(i for i in range(j + 1, d) if rows[i] & (1 << j)), j)
        for i in range(d):
            if i != j and rows[i] & (1 << j):
                add(j, i)
    assert rows == [1 << i for i in range(d)]
    return list(reversed(steps))


def quotient(r, k, words, misses, pinned=()):
    """Return representatives, together with a witness for each lift."""
    if not misses:
        return {}, [], {}
    group = stabilizer(r, k)
    address = {x: j for j, x in enumerate(words)}
    maps = np.asarray([[address[x] for x in row] for row in move(words, group)], dtype=np.int32)
    actions = [(rot[g], _moves([int(row[1 << j]) for j in range(r + 4)]))
               for g, row in zip(group, maps, strict=True)]
    order = sorted(range(len(group)), key=lambda j: (len(actions[j][1]), j))

    # If a change of coordinates V acts on the cuts, an equation with
    # normal z is taken to one with normal (V^-1)^T z. Two annihilators
    # coincide exactly when their spaces of equations coincide.
    dual_maps = []
    for row in maps:
        inv = np.argsort(row)
        columns = [int(inv[1 << j]) for j in range(r + 4)]
        transposed = [0]
        for i in range(r + 4):
            image = sum(((a >> i) & 1) << j for j, a in enumerate(columns))
            transposed += [a ^ image for a in transposed]
        dual_maps.append(transposed)

    used, known, targets, links = {}, {}, {}, {}
    # Fixed-space proofs have separate imports. Keep their input masks
    # even when two belong to the same orbit.
    assert set(pinned) <= misses.keys()
    for dual in [*pinned, *(d for d in misses if d not in pinned)]:
        normals = {0}
        for z in dual:
            if z not in normals:
                normals |= {a ^ z for a in normals}
        normals.remove(0)
        for j in (() if dual in pinned else order):
            key = frozenset(map(dual_maps[j].__getitem__, normals))
            if key in known:
                target = known[key]
                break
        else:
            j = 0
            assert actions[j] == ([], [])
            target = dual
            targets[dual] = len(targets)
            known[frozenset(normals)] = dual
        links[dual] = (target, used.setdefault(j, len(used)))
    print(f"{r}/{k} orbit representatives {len(targets)} of {len(misses)}, "
          f"using {len(used)} coordinate changes", flush=True)
    return targets, [actions[j] for j in used], links


def expand(r, k, targets, actions, links, evidence):
    """Pair each representative pointer with its own transformation."""
    pointers = {d: targets[key] * len(actions) + j for d, (key, j) in links.items()}
    assert all(0 <= p < 2**32 for p in pointers.values())
    rows = ",\n  ".join(f"⟨{w}, {steps}⟩" for w, steps in actions)
    text = f"""namespace Representatives

{evidence}end Representatives

open GraphCutSpan.Fixed

private def symmetries : List (Symmetry.Action {r}) := [
  {rows}]

private theorem verified : symmetries.all (Symmetry.Action.valid {k}) = true :=
  by kernel_check_true

private def guard := Symmetry.guard symmetries Representatives.guard

private theorem guard_ok : Pivot.Spaces.Safe {r} {k} guard :=
  Symmetry.safe symmetries Representatives.guard verified Representatives.guard_ok

"""
    return pointers, text
