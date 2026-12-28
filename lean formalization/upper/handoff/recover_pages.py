"""Generate kernel-checked page masks and balanced append proofs."""
import re
from ast import literal_eval

import recover_values as v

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

from page_guide import dense_guide
DEF = 'private noncomputable def '
SCAN_WIDTH = 128
SCAN_GROUP = 2

def require(ok, message):
    if not ok:
        raise ValueError(message)


def pack(setup):
    """Read the page match, preserving every address including its default."""
    a = setup.index(DEF+'address : ℕ → ℕ → ℕ\n')
    b = setup.index(DEF+'lastPlan ', a)
    lines = [s for s in setup[a:b].strip().splitlines()[1:] if s.strip()]
    require(lines.pop() == '  | _, _ => 0', 'Expected a zero default')
    table = {y:{} for y in range(16)}
    for line in lines:
        m = re.fullmatch(r'  \| (\d+), (\d+) => (\d+)', line)
        require(m, 'Invalid page match')
        y,x,v = map(int, m.groups())
        require(y in table and x < 65536 and x not in table[y] and 0 < v < 2**32,
                'Invalid or duplicated page witness')
        table[y][x] = v
    if lines:
        setup = setup[:a] + dense_guide(table, page_count=16) + setup[b:]
    return setup, [sorted(row) for row in table.values()]


def scan_pieces(y, addresses):
    """Check all nonzero hints and let Lean check any residual default addresses."""
    blocks = []
    proofs = []
    for a in range(0,len(addresses),SCAN_WIDTH):
        bits = sum(1 << x for x in addresses[a:a+SCAN_WIDTH])
        label = f'live{y}_{a//SCAN_WIDTH}'
        blocks.append(f'''noncomputable def {label} : ℕ := {bits:#x}
theorem {label}_ok : Parts.block (Parts.visit layout scheme guard address {y}) 16 0 {label} = true :=
  by kernel_check_true
''')
        proofs.append((label,label+'_ok'))
    for i in range(0,len(blocks),SCAN_GROUP):
        yield f'Page{y:02}Block{i//SCAN_GROUP:03}', ''.join(blocks[i:i+SCAN_GROUP])
    while len(proofs)>1:
        pairs = []
        for i in range(1,len(proofs),2):
            a,ha = proofs[i-1]
            b,hb = proofs[i]
            pairs.append((f'({a} ||| {b})',f'(Parts.merge {ha} {hb})'))
        if len(proofs)%2:
            pairs.append(proofs[-1])
        proofs = pairs
    bits,proof = proofs[0]
    yield f'Page{y:02}', f'''noncomputable def defaultBits{y} : ℕ :=
  residual{y} ^^^ {bits}
theorem defaultBits{y}_ok :
    Parts.block (Parts.visit layout scheme guard address {y}) 16 0 defaultBits{y} = true :=
  by kernel_check_true
theorem page{y} : Segment checkPage {y} {y+1} :=
  Chunks.checked patterns5 grid4.rotate columns layout scheme lastPlan pagePrices pivots
    guard address {y} ({bits} ||| defaultBits{y}) residual{y} residual{y}_ok (by kernel_check_true)
    (Parts.merge {proof} defaultBits{y}_ok)
'''


def rewrite(text, key):
    """Replace each of the 16 full-image checks with a mask proof and verified scan."""
    a=text.index(DEF+'plan :')
    c=text.index('private theorem valid :',a)
    h=text.index('private theorem page0 :',c)
    j=text.index('private theorem full :',h)
    setup=text[c:h]
    require('LocalDoubleCut.Five.Page.stackedTest ' in setup, 'Unexpected full page check')
    setup, addresses=pack(setup)
    prices,pivots=page_data(setup)
    certs=v.certificates(text[a:c])
    base=v.basis(setup)
    original=re.findall(r'(?m)^private theorem page(\d+) : Segment checkPage (\d+) (\d+) :=\n  @segment _ (\d+) 1 \(by kernel_check_true\)',text[h:j])
    require([tuple(map(int,row)) for row in original]==[(y,y,y+1,y) for y in range(16)],'Unexpected page split')
    pieces=['import Levine.ChartWalshFiveMasks\n',text[:c],setup,'section\nopen LocalDoubleCut.Five.Page\n']
    for y,row in enumerate(addresses):
        pieces.append(predict(y,prices[y],pivots[y],certs,base))
        if len(row)<=12:
            pieces.append(direct_body(y))
        else:
            pieces.append(mask_body(y))
            pieces.extend(code for _,code in scan_pieces(y,row))
    pieces.extend(['end\n\n',text[j:]])
    print(f'Chart 5/{key} full image: 16 pages, {sum(map(len,addresses))} explicit addresses, '
          f'{sum(map(len,prices.values()))} prices, {sum(map(len,pivots.values()))} pivots.',flush=True)
    return ''.join(pieces)
