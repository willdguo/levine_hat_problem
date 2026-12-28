"""Split a rank-six residual scan while preserving Payments.test.

Address decoding only decides which residual bits share a check. The Lean
proof checks each group with the original address and guard, joins the
groups by bitwise OR and verifies the exact complement of the paid bits.
"""
from ast import literal_eval
from collections import defaultdict
from pathlib import Path
import re


WIDTH = 1 << 18
FULL = (1 << WIDTH) - 1
SCAN_TEST = re.compile(
    r'(?m)^theorem rest(\d+) : Payments.test 6 scheme\1 guard addr\1 \1 covered\1 = true :=\s+by kernel_check_true$')
METADATA = re.compile(
    r'(?m)^noncomputable def (guard|symmetries|route|prices|exchangePointer|addr\d+|pay\d+_\d+|covered\d+) '
    r'[^\n]*(?:\n [^\n]*)*')


def repack65(name, text):
    """Keep the 11 smaller modules that were checked before Part073 of case 65."""
    lines = text.splitlines(keepends=True)
    if not (lines[0].startswith('import ') and lines[1].startswith('namespace ')
            and lines[-1].startswith('end ')):
        raise ValueError('Unexpected header in ' + name)
    start = next(i for i, line in enumerate(lines) if line.startswith('noncomputable def addr64 '))
    boundaries = [f'noncomputable def pay51_{i} ' for i in (0, 8, 12, 24, 36, 48, 60, 72)]
    boundaries += ['noncomputable def covered51 ', 'theorem rest51 ', 'noncomputable def pay52_0 ']
    cuts = [i for i, line in enumerate(lines) if line.startswith(tuple(boundaries))]
    if (len(cuts) != len(boundaries) or start >= cuts[0] or
            any(not lines[i].startswith(tag) for i, tag in zip(cuts, boundaries))):
        raise ValueError('Unexpected payment boundaries in ' + name)
    previous = lines[0]
    for j, (a, b) in enumerate(zip([start] + cuts, cuts + [len(lines)-1])):
        part = name if j == len(cuts) else name + f'Group{j:02}'
        yield part, previous + ''.join(lines[1:start] + lines[a:b] + [lines[-1]])
        previous = f'import {part}\n'


def packed(points):
    data = bytearray(WIDTH // 8)
    for j in points:
        if not 0 <= j < WIDTH:
            raise ValueError('Address outside the 18-bit range')
        data[j >> 3] |= 1 << (j & 7)
    return int.from_bytes(data, 'little')


def read_mask(typ, expr):
    """Decode all mask forms emitted by payment_walsh.py."""
    if typ == 'Payments.Tiny':
        return packed(j for _, ids in literal_eval(expr) for j in ids)
    if expr.startswith('0x'):
        return int(expr, 16)
    if expr.startswith('((1 <<< 262144) - 1) ^^^ '):
        return FULL ^ read_mask(typ, expr.split(' ^^^ ', 1)[1])
    match = re.fullmatch(r'Payments.sparse 18 (\d+) (0x[0-9a-f]+)', expr)
    if not match:
        raise ValueError('Unknown payment expression: ' + expr[:100])
    count, code = int(match[1]), int(match[2], 16)
    return packed((code >> (18 * i)) & (WIDTH - 1) for i in range(count))


def decode(expr):
    """Read the four address formats emitted by bundle_walsh.addresses."""
    if expr == 'fun _ => 0':
        return lambda _: 0
    if expr.startswith('fun j => match j with'):
        lookup = {int(a): int(b) for a, b in re.findall(r'\| (\d+) => (\d+)', expr)}
        return lambda j: lookup.get(j, 0)
    guides = re.findall(r'#\[([^\]]*)\]', expr)
    tables = [[int(z, 16) for z in g.split(',')] for g in guides]
    sig = re.sub(r'#\[[^\]]*\]', '#[]', expr)

    def read(g, j):
        return (g[j // 256] >> (32 * (j % 256))) & 0xffffffff

    direct = re.fullmatch(r'fun j => readGuide #\[\] \(j % (\d+)\)', sig)
    if direct:
        modulus = int(direct[1])
        return lambda j: read(tables[0], j % modulus)
    shape = re.fullmatch(
        r'fun j => let i := j % (\d+); if \(readGuide #\[\] \(i / 32\)\).testBit \(i % 32\) '
        r'then readGuide #\[\] \(readGuide #\[\] \(i / (\d+)\) \+ i % \2\) else 0', sig)
    if not shape:
        raise ValueError('Unexpected address format: ' + sig[:180])
    modulus, width = map(int, shape.groups())
    bits, table, shift = tables

    def pointer(a):
        j = a % modulus
        if (read(bits, j//32) >> (j%32)) & 1:
            return read(table, read(shift, j//width) + j%width)
        return 0

    return pointer


def routing(defs, panels):
    """Classify by parity panel or by one of the other guards in the chart."""
    n = defs['symmetries'].count('⟨') if 'symmetries' in defs else 1
    if not n or ('symmetries' not in defs and 'Symmetry.guard symmetries' in defs.get('guard', '')):
        raise ValueError('Unrecognized symmetry bank')
    wide = re.search(r'if a = (\d+) then 0 else', defs.get('exchangePointer', ''))
    swap = int(wide[1]) if wide else None
    fixed = 'Pivot.Spaces.alternate Remainder.guard ' in defs.get('guard', '')
    tickets = 'Pivot.Spaces.alternate route ' in defs.get('prices', '')
    signed = 'Pivot.Spaces.alternate blockGate ' in defs.get('route', '')

    def route(ptr):
        if swap is not None:
            ptr = swap if ptr == 0 else (0 if ptr == swap else ptr)
        ptr //= n
        if fixed:
            if ptr % 2:
                return 2, 0
            ptr //= 2
        if tickets:
            if ptr % 2:
                return 3, 0
            ptr //= 2
        if signed:
            if ptr % 2:
                return 1, ptr // 2048
            ptr //= 2
        return 0, ptr % panels

    return route


def routed_groups(bits, pointer, route, max_panels=8, max_visits=1024):
    """Sort by guard kind and table identity, then by increasing address."""
    buckets = defaultdict(list)
    raw = bits.to_bytes(WIDTH//8, 'little')
    for a in range(WIDTH):
        if raw[a//8] & (1 << (a % 8)):
            buckets[route(pointer(a))].append(a)
    group = []
    kind = -1
    count = 0
    for key, rows in sorted(buckets.items()):
        if group and (kind != key[0] or len(group)+len(rows) > max_visits
                      or (kind == 0 and count >= max_panels)):
            yield kind, packed(group)
            group, count = [], 0
        kind = key[0]
        while len(rows) > max_visits:
            yield kind, packed(rows[:max_visits])
            rows = rows[max_visits:]
        group.extend(rows)
        count += 1
    if group:
        yield kind, packed(group)


def groups(bits, pointer, route, max_panels=8, max_visits=1024):
    for _, mask in routed_groups(bits, pointer, route, max_panels, max_visits):
        yield mask


def proof(p, masks, ns):
    name = f'rest{p}'
    mask = name + '_mask'
    visit = name + '_visit'
    args = f'6 scheme{p} guard addr{p} {p} covered{p}'
    defs, proofs, pieces = [], [], []
    for i, value in enumerate(masks):
        key = f'{name}_bits{i}'
        defs.append(f'noncomputable def {key} : ℕ := {value:#x}')
        proofs.append(f'''theorem {key}_ok : {ns}.block {visit} 18 0 {key} = true :=
  by kernel_check_true''')
        pieces.append((key, key+'_ok'))
    while len(pieces) > 1:
        level = []
        for j in range(0, len(pieces)-1, 2):
            a, ha = pieces[j]
            b, hb = pieces[j+1]
            level.append((f'({a} ||| {b})', f'({ns}.merge {ha} {hb})'))
        if len(pieces) % 2:
            level.append(pieces[-1])
        pieces = level
    union, joined = pieces[0]
    head = f'''noncomputable def {visit} : ℕ → Bool :=
  {ns}.visit 6 scheme{p} guard addr{p}'''
    valid = f'''noncomputable def {mask} : ℕ := {union}
theorem {mask}_ok : (((2^(2^18)-1) ^^^ covered{p}) == {mask}) = true :=
  by kernel_check_true'''
    root = f'''theorem {name}_scan : {ns}.block {visit} 18 0 {mask} = true :=
  {joined}
theorem {name} : Payments.test {args} = true :=
  {ns}.finish {args} {mask} (by kernel_check_true) {mask}_ok {name}_scan'''
    return '\n'.join([head, *defs, valid, *proofs, root])


def split_tail(text):
    """Keep each branch unchanged and link it to the next Tail theorem."""
    if 'theorem finished66 : Star.Tail ' in text:
        return text
    start = text.index('theorem finished : Star.Tail ')
    # The next declaration may be in the following module.
    stop = text.index('\n', text.index('Star.Tail.done', start))
    header, raw = text[start:stop].split(' 0 :=\n', 1)
    lines = [line.strip() for line in raw.splitlines()]
    if len(lines) != 68 or lines[-1] != 'Star.Tail.done' + ')' * 67:
        raise ValueError('Expected a single tail with 67 cases')
    parts, rest = [], 'Star.Tail.done'
    for p in range(66, -1, -1):
        step = lines[p]
        if not step.startswith(f'(Star.Tail.step (a:={p}) (by decide) '):
            raise ValueError(f'Unexpected tail step at image {p}')
        label = f'finished{p}' if p else 'finished'
        decl = header.replace('theorem finished :', f'theorem {label} :', 1)
        parts.append(f'{decl} {p} :=\n    {step}\n      {rest})')
        rest = label
    return text[:start] + '\n\n'.join(parts) + text[stop:]


def helper(ns):
    """Reuse the existing imports and avoid extra public names across charts."""
    src = Path(__file__).with_name('Rank6Scans.lean').read_text()
    header, body = src.split('\n', 1)
    if header != 'import Levine.ChartWalshPartialPrices':
        raise ValueError('Unexpected scan helper import')
    return body.strip().replace('Payments.Segmented', ns) + '\n\n'


class ScanPlan:
    def __init__(self, key, panels, pairs=False, keep_first=True):
        if panels not in (256, 512, 1024):
            raise ValueError('Expected 256, 512 or 1024 parity panels')
        self.key = key
        self.panels = panels
        self.pairs = pairs
        self.keep_first = keep_first
        self.paired_images = set()
        self.consumed = set()
        self.standard = False
        self.ns = 'Payments.Segmented' if key == 65 else f'Payments.Segmented6_{key}'
        self.defs = {}
        self.payments = defaultdict(dict)
        self.scans = set()
        self.kinds = {}

    def remember(self, text):
        for m in METADATA.finditer(text):
            label = m[1]
            if label.startswith('pay'):
                p, i = map(int, label[3:].split('_'))
                typ, expr = m[0].split(' : ', 1)[1].split(' := ', 1)
                if i in self.payments[p]:
                    raise ValueError(f'Duplicate payment {p}/{i}')
                self.payments[p][i] = read_mask(typ, expr)
            elif label == 'guard':
                self.defs[label] = self.defs.get(label, '') + m[0] + '\n'
            else:
                self.defs[label] = m[0]

    def replace(self, match):
        p = int(match[1])
        if p in self.scans:
            raise ValueError(f'Repeated residual proof for image {p}')
        self.scans.add(p)
        values = self.payments.pop(p)
        covered = self.defs.pop(f'covered{p}')
        expected = sorted(map(int, re.findall(rf'pay{p}_(\d+)', covered)))
        if expected != sorted(values):
            raise ValueError(f'Missing payment data for image {p}')
        paid = 0
        for value in values.values():
            if value > FULL or paid & value:
                raise ValueError(f'Invalid address allocation at image {p}')
            paid |= value
        bits = FULL ^ paid
        if not bits:
            return match[0]
        addr = self.defs.pop(f'addr{p}').split(' := ', 1)[1]
        pointer = decode(addr)
        batches = list(routed_groups(bits, pointer, routing(self.defs, self.panels)))
        self.kinds[p] = [kind for kind, _ in batches]
        masks = [z for _, z in batches]
        union = 0
        for z in masks:
            if union & z or z.bit_count() > 1024:
                raise ValueError(f'Invalid residual group for image {p}')
            union |= z
        if union != bits:
            raise ValueError(f'Incomplete residual groups for image {p}')
        print(f'Image {p}: {bits.bit_count()} residual addresses, {len(masks)} groups', flush=True)
        if self.pairs and (self.key != 65 or p >= 52 or not self.keep_first):
            from rank6_pairs import emit
            self.paired_images.add(p)
            return emit(p, masks, pointer)
        self.standard = True
        return proof(p, masks, self.ns)

    def transform(self, text):
        self.remember(text)
        first_standard = not self.standard
        first_pair = not self.paired_images
        text = SCAN_TEST.sub(self.replace, text)
        if first_pair and self.paired_images:
            # Keep the predecessor import first, including when this module is sliced.
            previous, body = text.split('\n', 1)
            if not previous.startswith('import '):
                raise ValueError('Missing predecessor import for pair cover')
            text = previous + '\nimport Levine.ChartWalshPairCover\n' + body
        if self.paired_images and 'Payments.resolved ' in text:
            # The consumer can be in a later module than the scan theorem.
            from rank6_pairs import wrap
            for p in sorted(self.paired_images):
                new = wrap(p, text)
                if new != text:
                    if p in self.consumed:
                        raise ValueError(f'Duplicate pair consumer at image {p}')
                    self.consumed.add(p)
                    text = new
        if first_standard and self.standard:
            start = text.index('namespace Levine.ChartWalshPrice.')
            text = text[:start] + helper(self.ns) + text[start:]
        if 'theorem finished : Star.Tail ' in text:
            text = split_tail(text)
        return text


# Mark only declaration boundaries. Each group of eight parity checks can
# visit up to 64 separate parity panels. Other guards use pairs of checks.
CHECK = re.compile(r'(?m)^theorem rest(\d+)_bits(\d+)_ok :')
PAYMENT = re.compile(r'(?m)^noncomputable def (pay\d+_\d+|covered\d+|rest\d+_visit) ')
FINISHED = re.compile(r'(?m)^theorem finished(\d+) : Star.Tail ')


def scan_cuts(text, kinds):
    """Start a new module for each check group and the final merge proof."""
    cuts = []
    for p, seq in kinds.items():
        if f'theorem rest{p}_bits0_ok :' not in text:
            continue
        rows = [m for m in CHECK.finditer(text) if int(m[1]) == p]
        if [int(m[2]) for m in rows] != list(range(len(seq))):
            raise ValueError(f'Unexpected check sequence at image {p}')
        parity = seq.count(0)
        if seq[:parity] != [0] * parity:
            raise ValueError(f'Unsorted guard groups at image {p}')
        for i, row in enumerate(rows):
            if (i < parity and i % 8 == 0) or (i >= parity and (i-parity) % 2 == 0):
                cuts.append(row.start())
        cuts.append(text.index(f'theorem rest{p}_scan :'))
    return cuts


def extra_cuts(text):
    """Bound the number of payment reductions and direct tail checks per job."""
    count = 0
    for m in PAYMENT.finditer(text):
        if m[1].startswith('pay'):
            if count == 12:
                yield m.start()
                count = 0
            count += 1
        elif m[1].startswith('covered'):
            if count:
                yield m.start()
            count = 0
        elif m[1].startswith('rest'):
            yield m.start()
            count = 0
    # Each remaining dimension-12 test can require dozens of separate prices.
    for m in FINISHED.finditer(text):
        if int(m[1]) in (48, 40, 32, 24, 16):
            yield m.start()


def narrow(name, text, key, kinds, recorded=False):
    """Preserve the original module name on the last piece and all downstream imports."""
    cuts = scan_cuts(text, kinds)
    if recorded:
        if len(cuts) != 14 or len(kinds.get(51, [])) != 73:
            raise ValueError('The recorded Part073Group10 boundaries have changed')
    else:
        cuts.extend(extra_cuts(text))
    if not cuts:
        yield name, text
        return
    ns = f'Levine.ChartWalshPrice.SignedPivot6_{key}'
    match = re.search(rf'(?m)^namespace {re.escape(ns)}\n(?:(?:open |set_option )[^\n]*\n)*', text)
    if not match:
        raise ValueError('Missing chart header in ' + name)
    common = match[0]
    end = 'end ' + ns + '\n'
    cuts = sorted(set(i for i in cuts if i > match.end()))
    if not cuts:
        yield name, text
        return
    root = f'Levine.ChartWalshData.StarBatch6_{key}'
    prefix = root + 'Parts.Tail' if name == root else name
    if recorded:
        labels = [name + 'Masks'] + [name + f'Check{i:02}' for i in range(len(cuts)-1)]
    else:
        labels = [prefix + f'Slice{i:03}' for i in range(len(cuts))]
    top, start = '', 0
    for label, stop in zip(labels, cuts, strict=True):
        yield label, top + text[start:stop] + end
        top, start = f'import {label}\n' + common, stop
    yield name, top + text[start:]


def grouped_modules(stream, key, panels, repack=False, narrow_rest=False, pairs=False, triples=False):
    """Keep the checked import chain and pass on each module as it is ready."""
    # A preserved 6/65 prefix already contains the older scan at image 51.
    # A fresh grid can use the same paired proof as every later image.
    plan = ScanPlan(key, panels, pairs, keep_first=repack)
    merged = set()
    for name, text in stream:
        if repack and name == 'Levine.ChartWalshData.StarBatch6_65Parts.Part073':
            for part, body in repack65(name, text):
                result = plan.transform(body)
                if part == name + 'Group10':
                    yield from narrow(part, result, key, plan.kinds, recorded=True)
                else:
                    yield part, result
        else:
            result = plan.transform(text)
            if triples and 'noncomputable def pay' in result:
                from rank6_triples import optimize
                result = optimize(result, merged)
            if narrow_rest and ('noncomputable def pay' in result or 'theorem rest' in result
                                or 'theorem finished : Star.Tail ' in result):
                yield from narrow(name, result, key, plan.kinds)
            else:
                yield name, result
    if plan.paired_images != plan.consumed:
        raise ValueError(f'Missing pair consumers at images {sorted(plan.paired_images-plan.consumed)}')
    if plan.payments:
        raise ValueError(f'Unmatched payments at images {sorted(plan.payments)}')
    if not plan.scans:
        print('The chart has no Payments.test scans to group', flush=True)
