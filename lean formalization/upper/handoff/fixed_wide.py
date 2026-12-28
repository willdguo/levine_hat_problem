"""Restrict the rank-five proposal to simple layouts on separated columns.

Every admissible pair of vertex stars shares at most one retained edge.
GraphSpanWideSimple verifies the traversal and the splits after two stars.
FixedSpaces.safeSimple independently checks the column witnesses.
"""


def separation(address):
    """Keep one representative of each column and a basis witnessing differences."""
    columns = {}
    for e in range(15):
        columns.setdefault(tuple((word >> e) & 1 for word in address), e)
    keep = sum(1 << e for e in columns.values())
    span, tests = {0}, []
    for x in address.values():
        if x not in span:
            tests.append(x)
            span |= {x ^ u for u in span}
    return keep, tests


def search(address, replay, *, split_above=None):
    """Return the original ordered leaves and the cost of each viable prefix.

    By default record just the sizes of the second-star subtrees. For
    recursive splits retain child lists at each node over the threshold.
    The choice of grouping has no effect on the leaves or their order.
    """
    keep, _ = separation(address)
    buckets = [[] for _ in range(15)]
    for word, code in address.items():
        if word:
            buckets[(word & -word).bit_length()-1].append((word, code))
    flats = replay["closed_masks"](buckets)
    allowed = [(flats >> i) & 1 for i in range(32768)]
    options = {}
    layouts = []

    def visit(once, done, lower, stars, children):
        if done == 32767:
            span = {0}
            for word in stars:
                if word not in span:
                    span |= {word ^ u for u in span}
            if len(span) == len(address):
                layouts.append(stars[::-1])
            return 1
        edge = (done + 1) & ~done
        if done not in options:
            options[done] = [w for w, _ in buckets[edge.bit_length()-1] if not w & done]
        cost = 1
        for w in options[done]:
            closed = done | (once & w)
            if w < lower or not allowed[closed]:
                continue
            if any((w & v & keep).bit_count() > 1 for v in stars):
                continue
            branch = [] if split_above is not None else None
            size = visit(once ^ w, closed, 0 if closed & edge else w, stars + [w], branch)
            if split_above is not None:
                children.append((size, branch if size > split_above else None))
            elif children is not None:
                children.append(size)
            cost += size
        return cost

    costs = []
    for w, _ in buckets[0]:
        children = []
        cost = visit(w, 0, w, [w], children)
        split = split_above is None or cost > split_above
        costs.append((cost, children if split else None))
    return buckets, flats, layouts, keep, costs


def ranges(costs, limit, width):
    start = total = 0
    for i, cost in enumerate(costs):
        if i > start and (i-start >= width or total+cost > limit):
            yield start, i
            start, total = i, 0
        total += cost
    if start < len(costs):
        yield start, len(costs)


def segment(name, slot, a, b):
    return f"""private theorem {name} : Segment ({slot}) {a} {b} :=
  @segment _ {a} {b-a} (by kernel_check_true)
"""


def proofs(keep, costs, replay, limit=650):
    """Each heavier first star gets a checked partition of its second stars."""
    slot = f"table.wideSimpleSlot {keep} allowed target leaf"
    parts, checks = [], []
    for start, end in ranges([n for n, _ in costs], limit, 8):
        parts.append(f"part{start}")
        cost, suffixes = costs[start]
        if end-start == 1 and cost > limit and suffixes:
            sub = f"table.widePrefixSlot {keep} allowed target leaf 1 {start}"
            chunks = []
            for a, b in ranges(suffixes, limit, 32):
                chunks.append(f"piece{start}_{a}")
                checks.append(segment(chunks[-1], sub, a, b))
            checks.append(f"""private theorem part{start} : Segment ({slot}) {start} {end} :=
  table.wideSimple_of_prefixes {keep} allowed target leaf 1 {start} {len(suffixes)}
    (by kernel_check_true) {replay['combined'](chunks)}
""")
        else:
            checks.append(segment(parts[-1], slot, start, end))
    if checks:
        checks[-1] = checks[-1].rstrip()
    return parts, checks
