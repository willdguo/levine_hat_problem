"""Stabilizer witnesses for the low addresses on rank-six pages."""

import numpy as np

import orbit_six as six
import six_walsh
from orbit_walsh import _moves
from paged_walsh import segments


def _low(v):
    return sum(((v >> (6*j)) & 15) << (4*j) for j in range(4))


def _bits(v):
    return [j for j in range(16) if (v >> j) & 1]


def _actions(words, moves):
    data = {}
    for spec, offset, cols in six._lifts(six._actions(251, words), [1, 2, 4, 8]):
        lows = [v for j, v in enumerate(cols) if j % 6 < 4]
        if any(map(six._high, lows)):
            continue
        highs = [v for j, v in enumerate(cols) if j % 6 >= 4]
        outer = f"⟨{spec}, {six._affine(six._high(offset), list(map(six._high,highs)))}⟩"
        if outer not in moves:
            continue
        low = [_low(a) for a in lows]
        toggles = [(i, j) for i,v in enumerate(highs) for j in _bits(_low(v))]
        source = f"⟨{outer}, {_moves(low)}, {toggles}, {_bits(_low(offset))}⟩"
        data[outer] = source, offset, low, highs
    return [data[outer] for outer in moves]


def _select(y, words, actions, pays, indices, pivots):
    # Within this page, use only the already verified moves fixing its
    # high address. Greedy set cover is applied to whole orbits.
    rows = {}
    for j, (_, offset, low, highs) in enumerate(actions):
        shift = offset
        for i,col in enumerate(highs):
            if (y >> i) & 1:
                shift ^= col
        if six._high(shift) == y:
            rows[j] = six._values(_low(shift), low)
    canon = np.arange(65536)
    while rows:
        newer = np.minimum(canon, np.minimum.reduce([canon[g] for g in rows.values()]))
        if np.array_equal(newer, canon):
            break
        canon = newer
    xs = six.star.page_frequencies(6, y)
    z = six_walsh.columns(words, [1, 2, 4, 8], xs)
    actual = np.all(z != 0, axis=0)
    assert pays.shape == (len(indices), xs.shape[1])
    pending = np.flatnonzero(actual & ~pays.any(axis=0))
    if pending.size:
        for pair, mask in six_walsh.obstructions(z[:,pending]):
            if pair in pivots:
                actual[pending[mask]] = False
    ready = ~actual
    desired = actual & pays.any(axis=0)
    needed = np.zeros_like(pays)
    for j, xs in enumerate(pays):
        needed[j, canon[xs]] = True
    rest = desired.copy()
    rest[np.isin(canon, canon[ready])] = False
    chosen = []
    while rest.any():
        hits = needed[:,canon[rest]].sum(axis=1)
        i = int(hits.argmax())
        assert hits[i] > 0
        chosen.append(indices[i])
        rest &= ~needed[i, canon]
        ready |= pays[i]
    # This schedule gives a direct check of coverage. The proof never
    # relies on the orbits computed above being correct or complete.
    steps = []
    while (desired & ~ready).any():
        gain = {j:int((ready[g] & ~ready).sum()) for j,g in rows.items()}
        j = max(gain, key=gain.get)
        assert gain[j] > 0
        steps.append(j)
        ready |= ready[rows[j]]
    return chosen, steps


def entries(data, pages, moves, pivots, scores):
    words = data[1]
    actions = _actions(words, moves)
    paths = {}
    for y in pages:
        indices = data[4][66,y]
        chosen, steps = _select(y, words, actions, scores[y], indices, pivots[y])
        paths[y] = chosen, steps
    return actions, paths


def render(actions, paths):
    outer = ',\n  '.join(row[0] for row in actions)
    choice = '\n'.join(f'  | {y} => {row[0]}' for y,row in paths.items() if row[0])
    steps = '\n'.join(f'  | {y} => {row[1]}' for y,row in paths.items() if row[1])
    ns = six.SPACE+'.Image66'
    base = six.PACKAGE+'Pages'
    return six.header(base, 'Levine.ChartWalshPageInternal', space=ns) + f"""open private scheme columns layout lastPlan pivots guard address steps order split_ok inverse
  columns_ok routes_ok guard_ok step_ok from {base}

private def inside : List (Symmetry.PageLift 6 24 16 8) := [
  {outer}]

private theorem good : inside.all (Symmetry.PageLift.valid 251 layout scheme) = true :=
  Symmetry.valid_from_outer (steps:=steps) rfl step_ok (by kernel_check_true)

private def short : ℕ → List ℕ
{choice}
  | _ => []

private def path : ℕ → List ℕ
{steps}
  | _ => []

def checkLocal := Symmetry.dispatch steps (
  LocalDoubleCut.Six.Page.orbitTest grid4.rotate columns layout scheme lastPlan
    short pivots guard address inside path)

theorem redirect_of_local (yes : Segment checkLocal 0 256) :
    Star.Redirect 6 251 (pool.extend plan 66) 66 := by
  have safe : Pivot.Spaces.Safe 6 251 (Symmetry.addressGate 6 scheme) :=
    LocalDoubleCut.Six.Page.safe_by_growth (rot:=grid4.rotate) layout4.rotate patterns6
      columns layout scheme lastPlan short pivots guard address
      columns_ok routes_ok order split_ok inverse (by kernel_check_true)
      (reject 66) guard_ok steps step_ok inside path good yes
  exact Star.Redirect.other safe (Symmetry.resolved patterns6 order)

end {ns}
"""


def pieces(data, pages, moves, pivots, scores):
    actions, paths = entries(data, pages, moves, pivots, scores)
    print(f"6/251: {sum(len(bank) for bank, _ in paths.values())} page prices, "
          f"{sum(len(path) for _, path in paths.values())} affine steps", flush=True)
    ns = six.SPACE + ".Image66"
    yield "Within", render(actions, paths)
    assert pages[0] == 0
    groups, load = [[]], 0
    for a, b in zip(pages, pages[1:]+[256], strict=True):
        cost = len(paths[a][0]) + (2 if pivots[a] else 0)
        if load and load + cost > 160:
            groups.append([])
            load = 0
        groups[-1].append((a, b))
        load += cost
    imports = []
    for j,group in enumerate(groups):
        start, end = group[0][0], group[-1][1]
        proofs, done = segments("page", "checkLocal", group)
        text = six.header(six.PACKAGE+"Within", space=ns)
        text += f"""{proofs}

theorem part{j} : Segment checkLocal {start} {end} :=
  {done}

end {ns}
"""
        imports.append(six.PACKAGE + f"Within{j}")
        yield f"Within{j}", text
    joined = six.star.combine([f"part{j}" for j in range(len(groups))])
    yield "Image66", six.header(*imports, space=ns) + f"""theorem passed :
    Star.Redirect 6 251 (pool.extend plan 66) 66 :=
  redirect_of_local {joined}

end {ns}
"""
