"""Generate kernel-checked page masks and balanced append proofs."""
import re
from ast import literal_eval

import mask_values as v

PRICES = 1
PIVOTS = 4


def page_data(text):
    def read(name):
        start = text.index('def ' + name + ' :')
        rows = text[start:].splitlines()[1:18]
        if len(rows) != 17 or rows[-1] != '  | _ => []':
            raise ValueError(f'Expected sixteen {name} cases and the empty default')
        values = {}
        for row in rows[:-1]:
            m = re.fullmatch(r'  \| (\d+) => (\[.*\])', row)
            if not m:
                raise ValueError(f'Unexpected {name} row')
            values[int(m[1])] = literal_eval(m[2])
        if sorted(values) != list(range(16)):
            raise ValueError(f'Incomplete {name} page indices')
        return values

    return read('pagePrices'), read('pivots')


def checked(name, expr, value):
    return f'''noncomputable def {name} : ℕ := {hex(value)}
theorem {name}_ok : ({expr} == {name}) = true := by kernel_check_true

'''


def checks(y, values, prices, predict):
    """Each leaf has a separate kernel check. The final rfl checks the index list."""
    kind = 'prices' if prices else 'rejected'
    width = PRICES if prices else PIVOTS
    call = (f'Chunks.prices grid4.rotate layout scheme lastPlan {y}' if prices
            else f'Chunks.rejected columns layout {y}')
    body = ''
    proofs = []
    # The empty list also gets one leaf, with proposed mask zero.
    for n in range(0, max(len(values), 1), width):
        label = f'{kind}At{y}_{n // width}'
        group = values[n:n + width]
        body += checked(label, call + ' ' + str(group), v.union(predict(x) for x in group))
        proofs.append((label, label + '_ok'))
    while len(proofs) > 1:
        pairs = []
        for i in range(1, len(proofs), 2):
            a, x = proofs[i - 1]
            b, z = proofs[i]
            pairs.append((f'({a} ||| {b})', f'(Chunks.{kind}_append {x} {z})'))
        if len(proofs) % 2:
            pairs.append(proofs[-1])
        proofs = pairs
    value, proof = proofs[0]
    label = f'{kind}Mask{y}'
    original = 'pagePrices' if prices else 'pivots'
    body += f'''noncomputable def {label} : ℕ := {value}
theorem {label}_ok : ({call} ({original} {y}) == {label}) = true :=
  Chunks.{kind}_reindex {proof} ({original} {y}) rfl

'''
    return body


def predict(y, ids, ps, certs, base):
    vs = v.columns(base, y)
    body = checks(y, ids, True, lambda j: v.paid(y, certs[j]))
    body += checks(y, ps, False, lambda p: v.reject(vs, p))
    return body + checked(f'loopsAt{y}', f'Chunks.loopMask columns layout {y}', v.loops(vs))


def mask_body(y):
    return f'''noncomputable def residual{y} : ℕ := Chunks.residual (pricesMask{y}) (rejectedMask{y}) loopsAt{y}
theorem residual{y}_ok :
    stackedRemaining grid4.rotate columns layout scheme lastPlan pagePrices pivots
      (GraphicMinor.Codes.fromNat 4 {y}) = residual{y} :=
  Chunks.combine (rot := grid4.rotate) (t := columns) (l := layout)
    (sc := scheme) (w := lastPlan) (bank := pagePrices) (ps := pivots)
    (y := {y}) (a := pricesMask{y}) (b := rejectedMask{y}) (c := loopsAt{y})
    (by decide) pricesMask{y}_ok rejectedMask{y}_ok loopsAt{y}_ok

'''


def direct_body(y):
    return mask_body(y) + f'''theorem page{y} : Segment checkPage {y} {y+1} :=
  Chunks.checked patterns5 grid4.rotate columns layout scheme lastPlan pagePrices pivots
    guard address {y} residual{y} residual{y} residual{y}_ok (by kernel_check_true)
    (by kernel_check_true)
'''
