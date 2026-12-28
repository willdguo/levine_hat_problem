"""Build or compare a split rank-six chart with 256 full-image pages.

Run from the upper project with PYTHONPATH=handoff if this script is outside
handoff. Example for a saved chart with parity support from polar_pages.py:

    python3 -B handoff/rank6_full.py 96 --source StarBatch6_96.lean.gz \
      --support queue/StarBatch6_96 --output job --write

The output directory contains plan and src/. The first module imports the
chart's parity proof and Levine.ChartWalshPageMerge. Without --write the
script compares every file with its regenerated source. An already linked
input, such as the 6/65 chart, does not require a separate support directory.

    python3 -B handoff/rank6_full.py 65 --source StarBatch6_65.lean \
      --start 39 --output job --write

With --start, the old module boundaries and earlier page checks are kept.
The selected part must contain the start of a group of pages. Starting
with the page-zero part also replaces the page address lookup, provided
all page setup declarations occur in that same part. The checker
still derives every address and checks every price, pivot and guard in Lean.
These Python checks only audit the untrusted proposal. Case 65 uses
512 parity panels and preserves the extra payment modules in Part073.
For a new large chart, --panels 256, 512 or 1024 enables grouping
by the number of parity panels. The selection affects only the grouping.
Use --narrow-rest to create additional payment and scan modules.
With --pairs the checker accepts independent address hints, evaluates the
guard on the same computed cut masks and verifies exact residual coverage.
"""
import argparse
from ast import literal_eval
from collections import defaultdict
from functools import lru_cache, reduce
import gzip
from hashlib import sha256
from itertools import combinations
import json
import operator
import os
from pathlib import Path
import re

for name in ('VECLIB_MAXIMUM_THREADS','MKL_NUM_THREADS','OPENBLAS_NUM_THREADS',
             'OMP_NUM_THREADS','BLIS_NUM_THREADS'):
    os.environ[name] = '1'
import numpy as np
from full_walsh import possible
from page_guide import guide, dense_guide

MERGE = 'LocalDoubleCut.Six.Page.Merge'
NEW_IMPORT = 'import Levine.ChartWalshPageMerge\n'


def source_lines(path, key, support):
    """Stream the original source, replacing the packed parity block by its import."""
    tag = f'StarBatch6_{key}'
    stem = f'Batch6_{key}'
    ending = f'#print axioms Levine.ChartWalshPrice.{tag}.index\n'.encode()
    prefix = f'import Levine.FixedSpaces.{stem}\n'.encode()
    manifest = None
    if support is not None and (support/'sources.json').is_file():
        manifest = json.loads((support/'sources.json').read_text())
        if manifest['key'] != key:
            raise ValueError('The parity manifest belongs to a different chart')
        for part, digest in manifest['support'].items():
            if sha256((support/(part+'.lean')).read_bytes()).hexdigest() != digest:
                raise ValueError('Parity source mismatch in ' + part)

    def without_report(f):
        # The source used by the parity job removes one blank line and the
        # final #print command, if present. All other bytes are hashed.
        previous = None
        for line in f:
            if line == ending:
                if previous != b'\n' or f.read(1):
                    raise ValueError('Unexpected report delimiter')
                return
            if previous is not None:
                yield previous
            previous = line
        if previous is not None:
            yield previous

    original, linked = sha256(), sha256()
    with (gzip.open(path, 'rb') if path.suffix == '.gz' else path.open('rb')) as f:
        it = without_report(f)
        first = next(it)
        already_linked = first == prefix
        if not already_linked:
            linked.update(prefix)
            yield prefix
        parity = False
        replaced = False
        guard = None
        line = first
        while line is not None:
            original.update(line)
            if re.match(rb'private (?:noncomputable )?def fill := widen 10 \d+ 0', line):
                if already_linked or parity or replaced:
                    raise ValueError('Duplicate parity system')
                parity = True
            if parity:
                match = re.match(rb'private theorem (\w+)_ok : Pivot.Spaces.Safe 6 (\d+) \1 :=', line)
                if match:
                    guard = match[1].decode()
                    if int(match[2]) != key:
                        raise ValueError('Unexpected parity key')
                if line.endswith(b' casesByBlock noGraph\n'):
                    if not guard or (manifest and manifest['guard'] != guard):
                        raise ValueError('Missing or mismatched parity guard')
                    line = (f'private noncomputable def {guard} := {stem}.{guard}\n\n'
                            f'private theorem {guard}_ok : Pivot.Spaces.Safe 6 {key} {guard} :=\n'
                            f'  {stem}.{guard}_ok\n').encode()
                    parity, replaced = False, True
            if not parity:
                linked.update(line)
                # The inserted guard can contain two separate declarations.
                yield from line.splitlines(keepends=True)
            line = next(it, None)
    if parity or not (already_linked or replaced):
        raise ValueError('No complete parity system found')
    if manifest:
        if not already_linked and original.hexdigest() != manifest['original']:
            raise ValueError('The original source differs from the parity manifest')
        if linked.hexdigest() != manifest['chart']:
            raise ValueError('The linked chart differs from the parity manifest')


def declarations(lines):
    """Split only at top-level lines, keeping at most one large declaration in memory."""
    block = []
    for line in lines:
        if line[:1] and not line[:1].isspace() and block:
            yield b''.join(block).decode()
            block.clear()
        block.append(line)
    if block:
        yield b''.join(block).decode()


def divide_pool(pool, valid, star_ok, key, size=32):
    """Check the pool in order, then join consecutive pools in a balanced tree."""
    prefix = 'private noncomputable def pool : Star.Pool := ⟨[\n'
    if not (pool.startswith(prefix) and pool.endswith(']⟩\n\n')
            and valid.startswith('private theorem valid : ')
            and star_ok.startswith(f'private theorem star_ok : pool.fast 6 {key} = true := by kernel_check_true')):
        raise ValueError('Unexpected star pool format')
    entries = pool[len(prefix):-4].split(',\n')
    if not all(e.startswith('  ⟨') and e.endswith('⟩') for e in entries):
        raise ValueError('Unexpected star pool record')
    if len(entries) <= size:
        yield pool
        yield valid
        yield star_ok
        return
    yield valid
    yield '''private noncomputable def unite (p q : Star.Pool) : Star.Pool :=
  ⟨p.entries ++ q.entries⟩

'''
    yield f'''private theorem unite_ok {{p q : Star.Pool}}
    (hp : p.fast 6 {key} = true) (hq : q.fast 6 {key} = true) :
    (unite p q).fast 6 {key} = true := by
  unfold Star.Pool.fast at *
  simp only [unite, List.all_append, hp, hq, Bool.and_self]

'''
    names = []
    for j in range(0,len(entries),size):
        label = f'group{j}'
        names.append(label)
        rows = ',\n'.join(entries[j:j+size])
        yield f'private noncomputable def {label} : Star.Pool := ⟨[\n{rows}]⟩\n\n'
        yield f'private theorem {label}_ok : {label}.fast 6 {key} = true := by kernel_check_true\n\n'
    level = 0
    while len(names) > 1:
        children = []
        for j in range(0,len(names),2):
            if j+1 == len(names):
                children.append(names[j])
                continue
            x,y = names[j:j+2]
            label = f'merge{level}_{j}' if len(names)>2 else 'pool'
            ok = label+'_ok' if label!='pool' else 'star_ok'
            yield f'private noncomputable def {label} := unite {x} {y}\n\n'
            yield (f'private theorem {ok} : {label}.fast 6 {key} = true :=\n'
                   f'  unite_ok {x}_ok {y}_ok\n\n')
            children.append(label)
        names = children
        level += 1


def price_data(plan, pool):
    entries = []
    for weight, upper in re.findall(r'(?m)^  ⟨(0x[0-9a-f]+), (0x[0-9a-f]+)⟩',plan):
        w = int(weight,16)
        mass = sum((w>>(16*j))%65536 for j in range(15))
        entries.append((mass,int(upper,16)))
    for upper in re.findall(r'(?m)^  ⟨4, ⟨⟨.*?⟩, ⟨80, (0x[0-9a-f]+)⟩⟩⟩',pool):
        entries.append((80,int(upper,16)))
    if len(entries) != plan.count('  ⟨')+pool.count('  ⟨4, '):
        raise ValueError('Unexpected exterior or dimension-four star price')
    values = np.empty((len(entries),1024),dtype=np.int64)
    for i,(mass,words) in enumerate(entries):
        top = np.frombuffer(words.to_bytes(4096,'little'),dtype='<u4').astype(np.int64)
        if top.max() >= 2**22 or top.sum() >= 2**26 or mass>8192:
            raise ValueError(f'Price {i} exceeds the input bounds')
        values[i] = 16*mass-5*top
    for bit in range(10):
        pairs = values.reshape(len(entries),-1,2,1<<bit)
        a,b = pairs[:,:,0].copy(),pairs[:,:,1].copy()
        pairs[:,:,0] = a+b
        pairs[:,:,1] = a-b
    # These bounds imply that the sum of any 16 entries fits a signed int32.
    if values.min() < -(1<<27) or values.max() >= 1<<27:
        raise ValueError('A Walsh coefficient exceeds the packed price range')
    return values.astype(np.int32)


@lru_cache(None)
def low_blocks():
    x = np.arange(65536,dtype=np.uint16)
    labels = [np.zeros_like(x)]
    for j in range(4):
        v = (x>>(4*j)) & 15
        labels.extend([u^v for u in labels])
    return np.array(labels)


def high_blocks(page):
    return np.array([reduce(operator.xor, ((page>>(2*j))%4 for j in range(4)
                     if s>>j&1),0) for s in range(16)],dtype=np.uint16)


def excluded(lo, hi, i, j):
    """The pivot is used only where its two high columns are independent."""
    if hi[i] == 0 or hi[j] == 0 or hi[i] == hi[j]:
        return None
    occ = np.zeros(lo.shape[1],dtype=np.uint16)
    for e in range(15):
        reduced = lo[e]
        if hi[e] and hi[e] != hi[j]:
            reduced = reduced ^ lo[i]
        if hi[e] and hi[e] != hi[i]:
            reduced = reduced ^ lo[j]
        occ |= 1 << reduced
    return ~possible()[occ & 65534]


def permitted(base, high, pivots):
    lo = low_blocks()[1:] ^ (base[:,None] & 15)
    hi = high[1:] ^ (base>>4)
    alive = np.ones(65536,dtype=bool)
    for e in np.flatnonzero(hi==0):
        alive &= lo[e]!=0
    for i,j in pivots:
        bad = excluded(lo,hi,i,j)
        if bad is not None:
            alive &= ~bad
    return np.flatnonzero(alive)


def pack(bits):
    return int.from_bytes(np.packbits(bits,bitorder='little').tobytes(),'little')


def paid(scores, indices, active, high):
    if not indices:
        return []
    f = np.ascontiguousarray(scores[indices].T)
    total = f[np.zeros(len(active),dtype=np.uint16)]
    for s in range(1,16):
        total += f[(high[s]<<8)+s+(low_blocks()[s,active]<<4)]
    return [pack(row) for row in (total.T>=0)]


def cover(rows, n, target, pivot_cost, remove):
    """Use forced sets first, then largest gain per unit cost, breaking ties by position."""
    seen = twice = 0
    for row in rows:
        twice |= seen & row
        seen |= row
    assert seen==target
    mandatory = seen ^ twice
    chosen = [j for j,m in enumerate(rows) if m&mandatory]
    rem = target & ~reduce(int.__or__,(rows[j] for j in chosen),0)
    while rem:
        j = max(range(len(rows)),key=lambda i:
                (rows[i]&rem).bit_count() * (pivot_cost if i<n else 1))
        if not rows[j]&rem:
            raise ValueError('Coverage search did not progress')
        chosen.append(j)
        rem &= ~rows[j]
    if remove:
        for j in sorted(chosen,key=lambda i:(i<n,-i)):
            if reduce(int.__or__,(rows[i] for i in chosen if i!=j),0)==target:
                chosen.remove(j)
    return sorted(chosen)


def positions(active, mask):
    while mask:
        first = mask & -mask
        yield int(active[first.bit_length()-1])
        mask -= first


def unpaid(scores, indices, base, high, pivots):
    active = permitted(base,high,pivots)
    masks = paid(scores,indices,active,high)
    goal = reduce(int.__or__,masks,0)
    residual = ((1<<len(active))-1)^goal
    return active,masks,goal,set(positions(active,residual))


def thin_page(scores, base, page, indices, pivots, pointers):
    high = high_blocks(page)
    active, masks, goal, old = unpaid(scores,indices,base,high,pivots)
    if not set(pointers)<=old:
        raise ValueError(f'Unexpected address on page {page}')
    lo = low_blocks()[1:,active] ^ (base[:,None] & 15)
    hi = high[1:] ^ (base>>4)
    candidates = []
    for pair in combinations(range(15),2):
        if pair in pivots:
            continue
        test = excluded(lo,hi,*pair)
        if test is not None:
            mask = pack(test)
            if mask and not mask & ~goal:
                candidates.append((pair,mask))
    n = len(indices)
    best = cover(masks,n,goal,1,False)
    rows = masks + [mask for _,mask in candidates]

    def score(choices):
        extra = sum(i>=n for i in choices)
        return len(choices)+2*extra, extra, len(choices), choices

    for weight in (2,4):
        chosen = cover(rows,n,goal,weight,True)
        if score(chosen)<score(best):
            best = chosen
    new_prices = [indices[i] for i in best if i<n]
    new_pivots = pivots + [candidates[i-n][0] for i in best if i>=n]
    # Recompute from scratch, including every implicit zero pointer.
    if unpaid(scores,new_prices,base,high,new_pivots)[-1] != old:
        raise ValueError(f'Changed guard positions on page {page}')
    return new_prices,new_pivots,len(old)


def page_guide(pointers):
    """Exact replacement for the two-argument match over all 24-bit keys.

    Translate each group of 4,096 consecutive positions so occupied slots
    are disjoint. A slot stores its group tag as well as its pointer. An
    unused position can therefore never pick up another group's pointer.
    """
    if sum(map(len,pointers.values())) > 65536:
        return dense_guide(pointers)
    groups = defaultdict(dict)
    for page,entries in pointers.items():
        for x,v in entries.items():
            if not (0<=page<256 and 0<=x<65536 and 0<v<2**32):
                raise ValueError('Unexpected page pointer')
            groups[16*page+x//4096][x%4096] = v
    offsets = [0]*4096
    occupied = 0
    for group in sorted(groups,key=lambda key: -len(groups[key])):
        forbidden = 0
        for lo in groups[group]:
            forbidden |= occupied>>lo
        shift = (forbidden^(forbidden+1)).bit_length()-1
        offsets[group] = shift
        occupied |= sum(1<<lo for lo in groups[group]) << shift
    payload = [0]*occupied.bit_length()
    tags = [0]*len(payload)
    for group,bucket in groups.items():
        for lo,v in bucket.items():
            slot = offsets[group]+lo
            if payload[slot]:
                raise ValueError('Page pointer collision')
            tags[slot] = group
            payload[slot] = v
    # Inverting every live slot checks injectivity and preservation of zeros.
    restored = {(g//16,4096*(g%16)+i-offsets[g]):v
                for i,(g,v) in enumerate(zip(tags,payload,strict=True)) if v}
    if restored != {(y,x):v for y,t in pointers.items() for x,v in t.items()}:
        raise ValueError('Invalid page guide')
    head = f'private noncomputable def addressOffsets : Guide := {guide(offsets)}\n'
    if max(payload,default=0)<1<<20:
        packed = [v*4096+t for v,t in zip(payload,tags,strict=True)]
        head += f'private noncomputable def addressSlots : Guide := {guide(packed)}\n'
        read = ('let value := readGuide addressSlots slot\n'
                '    if value % 4096 == group then value / 4096 else 0')
    else:
        head += f'private noncomputable def addressSlots : Guide := {guide(payload)}\n'
        head += f'private noncomputable def addressGroups : Guide := {guide(tags)}\n'
        read = 'if readGuide addressGroups slot == group then readGuide addressSlots slot else 0'
    return head+f'''private noncomputable def address (y x : ℕ) : ℕ :=
  if y < 256 ∧ x < 65536 then
    let group := 16 * y + x / 4096
    let slot := readGuide addressOffsets group + x % 4096
    {read}
  else 0

'''


def cases(text):
    return {int(p):literal_eval(row) for p,row in re.findall(r'\| (\d+) => (\[.*?\])',text)}


def lists(name, typ, values, start=0):
    result = f'noncomputable def {name} : ℕ → List {typ}\n'
    return result+''.join(f'  | {j} => {values[j]}\n' for j in sorted(values)
                          if j>=start)+'  | _ => []\n'


class Selection:
    def __init__(self, group, scores):
        def block(name):
            return next(t for t in group if t.startswith('private noncomputable def '+name+' '))
        self.setup = tuple(group)
        self.prices = {}
        self.pivots = {}
        self.old_prices = cases(block('pagePrices'))
        self.old_pivots = cases(block('pivots'))
        if self.old_pivots.keys()!=self.old_prices.keys():
            raise ValueError('Page and pivot lists do not agree')
        if 'LocalDoubleCut.Six.Page.stackedTest grid4.rotate' not in block('checkPage'):
            raise ValueError('Expected the stacked page checker')
        self.pointers = defaultdict(dict)
        addr = block('address')
        for p,x,v in re.findall(r'\| (\d+), (\d+) => (\d+)',addr):
            if int(x) in self.pointers[int(p)]:
                raise ValueError('Repeated page address')
            self.pointers[int(p)][int(x)] = int(v)
        if addr.count('=>') != 1+sum(map(len,self.pointers.values())) or '| _, _ => 0' not in addr:
            raise ValueError('Unexpected default or missing pointer')
        if not self.pointers.keys()<=self.old_prices.keys():
            raise ValueError('Address points into an omitted page')
        base = np.array(literal_eval(re.search(r'⟨!(\[.*?\]),',block('columns'))[1]),dtype=np.uint16)
        residual = 0
        for p in sorted(self.old_prices):
            keep,ps,count = thin_page(scores,base,p,self.old_prices[p],
                                      self.old_pivots[p],self.pointers[p])
            self.prices[p], self.pivots[p] = keep,ps
            residual += count
        print(f'Audited {len(self.prices)} pages, {residual} residual positions, '
              f'{sum(map(len,self.pointers.values()))} nonzero pointers',flush=True)

    def report(self, cut):
        def count(data):
            return sum(len(xs) for p,xs in data.items() if p>=cut)
        print(f'From page {cut}: prices {count(self.old_prices)} -> {count(self.prices)}, '
              f'pivots {count(self.old_pivots)} -> {count(self.pivots)}',flush=True)

    def bank(self,cut):
        return (lists('reducedPrices','ℕ',self.prices,cut)+
                lists('reducedPivots','LocalDoubleCut.Six.Pivot',self.pivots,cut)+
                f'''noncomputable def newPrices (y : ℕ) :=
  if y < {cut} then pagePrices y else reducedPrices y
noncomputable def newPivots (y : ℕ) :=
  if y < {cut} then pivots y else reducedPivots y
noncomputable def newPage := Symmetry.dispatch pageSteps (
  LocalDoubleCut.Six.Page.stackedTest grid4.rotate columns layout scheme lastPlan
    newPrices newPivots guard address)

theorem earlier {{a b : ℕ}} (done : Segment checkPage a b) (bound : b ≤ {cut}) :
    Segment newPage a b := by
  intro y lo hi
  have old : y < {cut} := lt_of_lt_of_le hi bound
  have j : (GraphicMinor.Codes.fromNat 8 y).val < {cut} := lt_of_le_of_lt (Nat.mod_le y _) old
  simp only [newPage,Symmetry.dispatch,LocalDoubleCut.Six.Page.stackedTest,
    LocalDoubleCut.Six.Page.stackedRemaining,newPrices,newPivots,if_pos j]
  exact done y lo hi

theorem merged_ok : {MERGE}.valid layout scheme {MERGE}.standard = true :=
  by kernel_check_true
noncomputable def reducedPage := Symmetry.dispatch pageSteps (
  {MERGE}.test {MERGE}.standard grid4.rotate columns layout scheme lastPlan
    newPrices newPivots guard address)
theorem reduced_eq : newPage = reducedPage := by
  unfold newPage reducedPage
  rw [{MERGE}.test_eq layout4.rotate split_ok merged_ok]

''')

    def update(self, group):
        self.report(0)
        for text in group:
            if text.startswith('private noncomputable def pagePrices '):
                yield 'private '+lists('pagePrices','ℕ',self.prices)+'\n'
            elif text.startswith('private noncomputable def pivots '):
                yield 'private '+lists('pivots','LocalDoubleCut.Six.Pivot',self.pivots)+'\n'
            elif text.startswith('private noncomputable def address '):
                yield from declarations(page_guide(self.pointers).encode().splitlines(keepends=True))
            else:
                yield text
        yield f'''private theorem merged_ok : {MERGE}.valid layout scheme {MERGE}.standard = true :=
  by kernel_check_true

'''
        yield f'''private noncomputable def reducedPage := Symmetry.dispatch pageSteps (
  {MERGE}.test {MERGE}.standard grid4.rotate columns layout scheme lastPlan
    pagePrices pivots guard address)

'''
        yield f'''private theorem reduced_eq : checkPage = reducedPage := by
  unfold checkPage reducedPage
  rw [{MERGE}.test_eq layout4.rotate split_ok merged_ok]

'''


def revised(blocks, key, start, data):
    if start is None:
        yield NEW_IMPORT
    plan = None
    scores = None
    for block in blocks:
        if block.startswith('private noncomputable def plan : Plan'):
            plan = block
        if block.startswith('private noncomputable def pool : Star.Pool'):
            scores = price_data(plan,block)
            yield from divide_pool(block,next(blocks),next(blocks),key)
            continue
        if block.startswith('private noncomputable def pagePrices '):
            group = [block]
            while not group[-1].startswith('private noncomputable def checkPage '):
                group.append(next(blocks))
            if scores is None:
                raise ValueError('No full-image prices')
            data.append(Selection(group,scores))
            yield from (group if start is not None else data[-1].update(group))
            continue
        yield block


def split(stream, key, byte_limit, page_limit):
    """Reopen the namespace stack after each chunk, in the original split order."""
    def closing(frame):
        return 'end' if frame[0]=='section' else 'end '+frame[0].split()[1]
    scope, heads, batch = [],[],[]
    size = pages = 0
    footer = f'namespace Levine.ChartWalshPrice.StarBatch6_{key}'
    first = True
    for block in stream:
        if block.startswith(footer+'\n'):
            if scope or not size or not heads:
                raise ValueError('Incomplete chart')
            front = '\n'.join(dict.fromkeys(heads))+'\n\n' if first else ''
            yield front+'\n'.join(batch)+'\n\n'+block+''.join(stream),True
            return
        if not block.strip():
            continue
        line = block.partition('\n')[0]
        if line.startswith('import '):
            heads.append(line)
            continue
        if line.startswith('namespace ') or line=='section':
            scope.append([line])
        elif line.startswith(('open ','set_option ')):
            scope[-1].append(line)
        elif line=='end' or line.startswith('end '):
            if not scope or line!=closing(scope.pop()):
                raise ValueError(f'Unexpected scope end at {line}')
        elif line.startswith(('private def ','private noncomputable def ','private theorem ','theorem ')):
            page = re.match(r'private theorem page\d+ :',line) is not None
            length = len(block.encode())
            if size and (size+length>byte_limit or page and pages>=page_limit):
                batch.extend(map(closing,reversed(scope)))
                front = '\n'.join(dict.fromkeys(heads))+'\n\n' if first else ''
                yield front+'\n'.join(batch)+'\n',False
                first = False
                batch = [c for frame in scope for c in frame]
                size = pages = 0
            size += length
            pages += page
            block = block.removeprefix('private ')
        elif not line.startswith('--'):
            raise ValueError(f'Unexpected declaration: {line[:90]}')
        batch.append(block.rstrip())
    raise ValueError('The source lacks its chart index')


PROOF = r'(?m)^theorem page(\d+) : Segment checkPage \1 (\d+) :=\n  (@segment _ \1 1 \(by kernel_check_true\))$'


def suffix(text, cut):
    tag = 'newPage' if cut else 'checkPage'
    text,count = re.subn(PROOF,rf'theorem page\1 : Segment {tag} \1 \2 := by\n  rw [reduced_eq]\n  exact \3',text)
    if cut and 'theorem fullSafe :' in text:
        original = 'columns layout scheme lastPlan pagePrices pivots guard address'
        if text.count(original)!=1:
            raise ValueError('Unexpected final page proof')
        text = text.replace(original,'columns layout scheme lastPlan newPrices newPivots guard address')
        def earlier(m):
            return f'(earlier {m[0]} (by decide))' if int(m[1])<cut else m[0]
        head,tail = text.split('theorem fullSafe :',1)
        tail = re.sub(r'\bpage(\d+)\b',earlier,tail)
        if tail.count('(earlier ')!=cut:
            raise ValueError('The previous page interval is incomplete')
        text = head+'theorem fullSafe :'+tail
    return text,count


def page_modules(key, source, support=None, start=None, kib=2048, pages=8):
    data = []
    blocks = declarations(source_lines(source,key,support))
    stream = revised(blocks,key,start,data)
    previous = ''
    count = cut = 0
    for i,(text,last) in enumerate(split(stream,key,1024*kib,pages)):
        if start is not None and start==i:
            m = re.search(PROOF,text)
            if not m:
                raise ValueError('--start must be the first part of a nonempty page suffix')
            cut = int(m[1])
            if cut:
                data[0].report(cut)
                text = NEW_IMPORT+text[:m.start()]+data[0].bank(cut)+text[m.start():]
            else:
                def public(blocks):
                    return ''.join(b.removeprefix('private ').rstrip()+'\n' for b in blocks)
                old = public(data[0].setup)
                if text.count(old)!=1:
                    raise ValueError('The selected part does not contain the full page setup')
                new = public(data[0].update(data[0].setup))
                text = NEW_IMPORT+text.replace(old,new)
        if start is None or i>=start:
            text,checks = suffix(text,cut)
            count += checks
        mod = f'Levine.ChartWalshData.StarBatch6_{key}'+('' if last else f'Parts.Part{i:03}')
        if key == 96:
            # Keep the checked prefix of 6/96 byte for byte. Its private alias
            # is unavailable later, so refer to the original public theorem.
            text = text.replace('noncomputable def blockGate := Batch6_96.blockGate\ntheorem blockGate_ok :',
                                'noncomputable def blockGate := Batch6_96.blockGate\n\nprivate theorem blockGate_ok :')
            text = text.replace('Pivot.Spaces.Safe.alternate blockGate_ok signedGate_ok',
                                'Pivot.Spaces.Safe.alternate Batch6_96.blockGate_ok signedGate_ok')
        yield mod,previous+text
        previous = 'import '+mod+'\n'
    if len(data)!=1 or count+cut!=256:
        raise ValueError(f'Incomplete page coverage in the generated source: {cut}+{count}')


# Record the parity panel count for charts using residual scan groups.
# For a trial chart pass --panels explicitly before adding it to this map.
PANEL_COUNTS = {65: 512, 96: 256}
# Record charts with the optional smaller modules after adopting their full plan.
NARROW_CHARTS = {65, 96}
PAIR_CHARTS = {65, 96}
TRIPLE_CHARTS = {65, 96}


def modules(key, source, support=None, start=None, kib=2048, pages=8, panels=None, narrow_rest=False, pairs=False, triples=False):
    """Generate the page checks, followed by any selected panel grouping."""
    stream = page_modules(key, source, support, start, kib, pages)
    count = PANEL_COUNTS.get(key) if panels is None else panels
    narrow_rest = narrow_rest or key in NARROW_CHARTS
    pairs = pairs or key in PAIR_CHARTS
    triples = triples or key in TRIPLE_CHARTS
    if count is None:
        if narrow_rest or pairs or triples:
            raise ValueError('Supply --panels when enabling --narrow-rest, --pairs or --triples on a new chart')
        yield from stream
    else:
        from rank6_panels import grouped_modules
        recorded = key == 65 and (start, kib, pages) == (39, 2048, 8)
        yield from grouped_modules(stream, key, count, repack=recorded, narrow_rest=narrow_rest,
                                   pairs=pairs, triples=triples)


def replay(out, key, original):
    """Check each split proof against the regenerated compact chart."""
    from tempfile import TemporaryDirectory
    root = f"StarBatch6_{key}"
    work = out / (root + "Parts")
    seen = set()
    previous = None
    last = None
    with TemporaryDirectory() as folder:
        path = Path(folder) / (root + ".lean")
        path.write_text(original)
        # The first 39 modules of case 65 were checked before the
        # improved evaluator was introduced. Preserve their boundaries.
        start = 39 if key == 65 else None
        for name, text in modules(key, path, start=start):
            if last is not None:
                raise ValueError(f"unexpected module after {root}")
            if previous and not text.startswith(f"import {previous}\n"):
                raise ValueError(f"broken import chain between {previous} and {name}")
            previous = name
            if name == "Levine.ChartWalshData." + root:
                last = text
                continue
            prefix = f"Levine.ChartWalshData.{root}Parts."
            label = name.removeprefix(prefix)
            if not re.fullmatch(r"(?:Part\d{3,}(?:Group\d{2,})?(?:Masks|Check\d{2,}|Slice\d{3,})?|TailSlice\d{3,})", label):
                raise ValueError(f"unexpected module name {name}")
            part = work / (label + ".lean")
            if part in seen:
                raise ValueError(f"repeated module {name}")
            if part.read_bytes() != text.encode():
                raise ValueError(f"changed source in {part}")
            seen.add(part)
    if last is None or not seen or seen != set(work.glob("*.lean")):
        raise ValueError(f"incomplete split chart {root}")
    return last


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('key',type=int)
    parser.add_argument('--source',type=Path,required=True)
    parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--support',type=Path,help='folder containing the parity sources and sources.json')
    parser.add_argument('--start',type=int,help='first suffix module if the original prefix is already checked')
    parser.add_argument('--kib',type=int,default=2048)
    parser.add_argument('--pages',type=int,default=8)
    parser.add_argument('--panels',type=int,choices=(256,512,1024),
                        help='group residual lookups by parity panel count (automatic for cases 65 and 96)')
    parser.add_argument('--narrow-rest',action='store_true',
                        help='split payment checks and every remaining panel scan into shorter modules')
    parser.add_argument('--pairs',action='store_true',
                        help='check packed address pairs (starting at image 52 for 6/65)')
    parser.add_argument('--triples',action='store_true',
                        help='merge dense Walsh payments on three 6-bit blocks')
    parser.add_argument('--write',action='store_true',help='create missing sources instead of comparing all of them')
    args = parser.parse_args()
    if args.kib<=0 or args.pages<=0 or (args.start is not None and args.start<0):
        parser.error('Expected positive split sizes and a nonnegative start')
    if args.support and not (args.support/'sources.json').is_file():
        parser.error('The selected support folder has no sources.json')
    def emit(path,text):
        if args.write and not path.exists():
            path.parent.mkdir(parents=True,exist_ok=True)
            path.write_bytes(text.encode())
        elif not path.is_file() or path.read_bytes()!=text.encode():
            raise ValueError(f'Missing or changed output: {path}')
    plan=[]
    for mod,text in modules(args.key,args.source,args.support,args.start,args.kib,args.pages,args.panels,args.narrow_rest,args.pairs,args.triples):
        emit(args.output/'src'/(mod.replace('.','/')+'.lean'), text)
        plan.append(mod)
    emit(args.output/'plan','\n'.join(plan)+'\n')
    print(f'{len(plan)} source modules',flush=True)


if __name__=='__main__':
    main()
