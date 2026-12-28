"""Recursively partition the costly prefixes in wide rank-five search trees."""
from fixed_wide import ranges, search as collect, segment


def search(address, replay):
    return collect(address, replay, split_above=240)


def proofs(keep, costs, replay, limit=240):
    """Emit interval proofs and combine them bottom up at every heavy node.

    Lean reconstructs each child list, checks its length and verifies a
    full interval of slots. No Python traversal count is taken on trust.
    """
    parts, checks = [], []
    root = f"table.wideSimpleSlot {keep} allowed target leaf"
    params = f"{keep} allowed target leaf"

    def descend(j, path, i, node):
        children = node[1]
        slot = f"table.stageSlot {params} {j} {path}"
        child_path = [i, *path]  # Lean consumes the most recent index first.
        child_slot = f"table.stageSlot {params} {j} {child_path}"
        steps = []
        for a, b in ranges([n for n, _ in children], limit, 32):
            if b-a == 1 and children[a][1]:
                steps.append(descend(j, child_path, a, children[a]))
            else:
                steps.append(f"piece{len(checks)}")
                checks.append(segment(steps[-1], child_slot, a, b))
        name = f"subtree{len(checks)}"
        checks.append(f"""private theorem {name} : Segment ({slot}) {i} {i+1} :=
  table.stage_of_children {params} {j} {path} {i} {len(children)}
    (by kernel_check_true) {replay['combined'](steps)}
""")
        return name

    for a, b in ranges([n for n, _ in costs], limit, 8):
        parts.append(f"part{a}")
        if b-a == 1 and costs[a][1]:
            proof = descend(a, [], 0, costs[a])
            checks.append(f"""private theorem part{a} : Segment ({root}) {a} {b} :=
  table.wideSimple_of_stage {params} {a} {proof}
""")
        else:
            checks.append(segment(parts[-1], root, a, b))
    if checks:
        checks[-1] = checks[-1].rstrip()
    return parts, checks
