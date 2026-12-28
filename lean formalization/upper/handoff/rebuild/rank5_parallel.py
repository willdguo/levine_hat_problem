"""Repackage compact 67-image rank-five charts into a Lean dependency graph.

Run from the upper project with the handoff directory on PYTHONPATH. The
input is the compact chart with external fixed-space imports. Gzip and an
optional trailing index axiom report are accepted. Each file must still be
checked by Lean. Python only proposes declarations and proof boundaries.
"""
from argparse import ArgumentParser
import gzip
from pathlib import Path
import re

from page_guide import dense_guide
import page_chunks as mask_chunks
import mask_values as masks
import proper_six

DATA = 'Levine.ChartWalshData.'
NS = 'Levine.ChartWalshPrice.'
SCAN = 'Levine.ChartWalshFiveMasks'
BAD = re.compile(r'\b(?:sorry|sorryAx|admit|axiom|native_decide|unsafe|implemented_by)\b')
DEF = 'private noncomputable def '
THM = 'private theorem '
PACKET_KIB = 640
POOL_ROWS = 28
SCAN_WIDTH = 160
SCAN_GROUP = 3


def require(ok, message):
    if not ok:
        raise ValueError(message)


def read(key, path):
    with (gzip.open(path, 'rt') if path.suffix == '.gz' else path.open()) as f:
        source = f.read()
    suffix = f'\n#print axioms {NS}StarBatch5_{key}.index\n'
    if source.endswith(suffix):
        source = source[:-len(suffix)]
    return source


def public(s):
    return s.replace('\nprivate ', '\n').removeprefix('private ')


def unpack(key, src):
    """Demand the standard single-chart wrapper and its exact archive identity."""
    header, body = src.split('\n\n', 1)
    require(all(re.fullmatch(r'import Levine[.\w]+', line) for line in header.splitlines()),
            'Unexpected import header')
    ns = f'{NS}SignedPivot5_{key}'
    require(body.startswith('namespace '+ns+'\n'), 'Expected external fixed-space support')
    require(body.count(f'theorem checked : PhysicalChartRanks.Checked (Archive.basis 5 {key})') == 1,
            'Expected one checked theorem at the selected basis')
    require(body.count(f'namespace {NS}StarBatch5_{key}\n') == 1, 'Incorrect wrapper')
    require('Verified.single (r := 5) (k := '+str(key)+f') SignedPivot5_{key}.checked' in body,
            'Missing chart index')
    require(not BAD.search(body) and not re.search('(?m)^#',body), 'Unexpected proof command')
    return ns, header, body


def pack(setup):
    """Read the page match, preserving every address including its default."""
    a = setup.index(DEF+'address : ℕ → ℕ → ℕ\n')
    b = setup.index(DEF+'lastPlan ', a)
    lines = setup[a:b].strip().splitlines()[1:]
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


def lines(items):
    return ''.join(f'import {i}\n' for i in dict.fromkeys(items))+'\n'


def packet_fragments(body):
    """Keep each packet's definition, price check and payment together."""
    chunks = body.split(DEF+'extendPacket')
    require(not chunks[0], 'Missing initial packet')
    for i, part in enumerate(chunks[1:]):
        require(part.startswith(f'{i} ') and f'def packet{i} : Section.Packet' in part and
                f'theorem packet{i}_ok ' in part and f'theorem paid{i} ' in part,
                f'Missing packet {i}')
        require(not any(re.search(rf'\b(?:extendPacket|packet|paid|block){j}\b',part)
                        for j in (i-1,i+1)), f'Unexpected adjacent dependency at packet {i}')
        yield DEF+'extendPacket'+part


def groups(pieces, kib, count=1024):
    batch, size = [], 0
    for piece in pieces:
        length = len(piece.encode())
        if batch and (size+length > kib*1024 or len(batch) >= count):
            yield ''.join(batch)
            batch, size = [], 0
        batch.append(piece)
        size += length
    if batch:
        yield ''.join(batch)


def star_parts(key, pool):
    """Each pool slice has its own Lean check. The join preserves the order."""
    start = DEF+'pool : Star.Pool := ⟨[\n'
    require(pool.startswith(start) and pool.rstrip().endswith(']⟩'), 'Unexpected pool')
    entries = pool.rstrip()[len(start):-2].split(',\n')
    require(all(row.startswith('  ⟨') and row.endswith('⟩') for row in entries),
            'Unexpected pool entries')
    labels = []
    width = 14 if key in SMALL else POOL_ROWS
    for i in range(0,len(entries),width):
        label = f'starGroup{i}'
        labels.append(label)
        rows = ',\n'.join(entries[i:i+width])
        yield f'Stars{i//width:03}', f'''noncomputable def {label} : Star.Pool := ⟨[
{rows}]⟩
theorem {label}_ok : {label}.fast 5 {key} = true := by kernel_check_true
'''
    joined = f'''noncomputable def joinStars (p q : Star.Pool) : Star.Pool :=
  ⟨p.entries ++ q.entries⟩

theorem joinStars_ok {{p q : Star.Pool}}
    (hp : p.fast 5 {key} = true) (hq : q.fast 5 {key} = true) :
    (joinStars p q).fast 5 {key} = true := by
  unfold Star.Pool.fast at *
  simp only [joinStars, List.all_append, hp, hq, Bool.and_self]

'''
    level = 0
    while len(labels)>1:
        next_level = []
        for i in range(0,len(labels),2):
            if i+1==len(labels):
                next_level.append(labels[i])
                continue
            a,b = labels[i:i+2]
            tag = f'starLevel{level}_{i}'
            joined += f'noncomputable def {tag} := joinStars {a} {b}\n'
            joined += f'theorem {tag}_ok : {tag}.fast 5 {key} = true := joinStars_ok {a}_ok {b}_ok\n'
            next_level.append(tag)
        labels = next_level
        level += 1
    joined += f'noncomputable def pool := {labels[0]}\n'
    joined += f'theorem star_ok : pool.fast 5 {key} = true := {labels[0]}_ok\n'
    yield 'Pool', joined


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


# Keep the independent proof declarations small on memory-limited runners.
SMALL = {0, 2, 3, 13, 14, 15, 25, 44, 46, 47, 54, 57, 60, 64, 65, 66, 79, 81, 97, 98, 100, 106, 108, 110, 119, 121, 122, 123, 132, 133, 154, 155, 158, 173, 175, 183, 186, 190, 192, 195, 206, 208, 217, 221, 223, 231, 233, 270, 271, 299, 311, 312, 375, 395, 398, 401, 404, 405, 448, 449, 451, 453, 488, 532, 533, 542, 544, 550, 570, 572, 573, 574, 578, 588, 619, 630, 655, 658, 676, 680, 681, 715, 740, 760, 779, 789, 814, 828, 861, 892, 897, 928, 941, 956, 1064, 1115, 1117, 1125, 1132, 1133, 1213, 1253, 1281, 1506, 1534, 1540, 1570, 1578, 1580, 1585, 1589, 1590, 1609, 1620, 1621, 1622, 1642, 1659, 1670, 1684, 1704, 1715, 1724, 1757, 1758, 1772, 1806, 1930, 1952, 1953, 2287, 2600, 2717, 2719, 2807, 2947, 2958, 2959, 2985, 2996, 3007, 3033, 3194, 3694}


def split_plan(key, source, cap=16):
    marker='noncomputable def plan : Plan := ⟨'
    start = source.index(marker)
    info, body = source[start+len(marker):].split(', [\n',1)
    require(info.isdecimal(), 'Unexpected lower bound')
    rows, tail = body.split(']⟩\n',1)
    entries=rows.split(',\n')
    require(all(row.startswith('  ⟨') and row.endswith('⟩') for row in entries),
            'Unexpected price list')
    old = f'theorem valid : fastValid 5 {key} plan = true := by kernel_check_true'
    require(tail.strip().startswith(old), 'Unexpected plan check')
    text=source[:start]
    groups=[]
    for i in range(0,len(entries),cap):
        name=f'pricesAt{i}'
        entry=',\n'.join(entries[i:i+cap])
        text+=f'''noncomputable def {name} : List PhysicalCutMasks.Exterior.Certificate := [
{entry}]
theorem {name}_ok : {name}.all (shape 5 (fastColumn 5 {key})) = true :=
  by kernel_check_true

'''
        groups.append(name)
    text+=marker+info+', '+' ++ '.join(groups)+'⟩\n'
    proofs=', '.join(name+'_ok' for name in groups)
    return text+tail.replace(old, f'''theorem valid : fastValid 5 {key} plan = true := by
  unfold fastValid
  apply Bool.and_eq_true_iff.mpr
  constructor
  · decide +kernel
  · simp only [plan, List.all_append, {proofs}, Bool.and_self]''',1)


def plan_pieces(key, prefix, source, common, finish):
    """The final proof preserves the lower bound and the ordered price list."""
    text=split_plan(key, source)
    head,body=text.split('noncomputable def pricesAt0 ',1)
    chunks,tail=('noncomputable def pricesAt0 '+body).split('noncomputable def plan :',1)
    names=[]
    for n,chunk in enumerate(re.split(r'(?m)(?=^noncomputable def pricesAt)',chunks.strip())[1:]):
        label=prefix+f'PlanGroup{n:03}'
        yield label,head+chunk.rstrip()+'\n'+finish
        names.append(label)
    require(names and len(names)==chunks.count('noncomputable def pricesAt'),'Price grouping failed')
    yield prefix+'Plan',lines(names)+common+'noncomputable def plan :'+tail


def image_proofs(raw):
    """Replace each shared reduction with the original test for each image."""
    expected = {}
    for piece in raw:
        if not piece.strip():
            continue
        if piece.startswith(THM + 'shared'):
            group = re.match(THM + r'(shared\d+) :', piece)
            require(group and piece.rstrip().endswith('= true := by kernel_check_true'),
                    'Unexpected shared image proof')
            tests = re.findall(r'LocalDoubleCut\.FiveFrame\.test grid5\.rotate \d+ frames\d+ entry\d+\n'
                               r'      \(pool\.extend plan \d+\) guard \d+', piece)
            require(len(tests) == piece.count('&&') + 1, 'Unexpected shared test')
            for test in tests:
                require(test not in expected, 'Duplicate shared image')
                expected[test] = group[1]
            continue
        if re.search(r'\bshared\d+\b', piece):
            goal, sep, rest = piece.partition(' = true := by exact ')
            test = goal.split(':', 1)[1].strip()
            line, newline, remainder = rest.partition('\n')
            target = expected.pop(test, None)
            require(sep and newline and target and re.findall(r'\bshared\d+\b', line) == [target],
                    'Mismatched shared image')
            piece = goal + ' = true := by kernel_check_true\n' + remainder
        require(not re.search(r'\bshared\d+\b', piece), 'Unresolved shared image')
        yield piece
    require(not expected, 'Missing shared image proof')


# Split large six-dimensional address scans into smaller kernel checks.
SPLIT_SIX = frozenset([0, 2, 3, 13, 14, 15, 25, 44, 46, 47, 54, 57, 60, 64, 65, 66, 79, 81, 97, 98, 100, 106, 108, 110, 119, 121, 122, 123, 132, 133, 154, 155, 158, 173, 175, 183, 186, 190, 192, 195, 206, 208, 217, 221, 223, 231, 233, 270, 271, 299, 311, 312, 375, 395, 398, 401, 404, 405, 448, 449, 451, 453, 488, 532, 533, 542, 544, 550, 570, 572, 573, 574, 578, 588, 619, 630, 655, 658, 676, 680, 681, 715, 740, 760, 779, 789, 814, 828, 861, 892, 897, 928, 941, 956, 1064, 1115, 1117, 1125, 1132, 1133, 1213, 1253, 1281, 1506, 1534, 1540, 1570, 1578, 1580, 1585, 1589, 1590, 1609, 1620, 1621, 1622, 1642, 1659, 1670, 1684, 1704, 1715, 1724, 1757, 1758, 1772, 1806, 1930, 1952, 1953, 2287, 2600, 2717, 2719, 2807, 2947, 2958, 2959, 2985, 2996, 3007, 3033, 3194, 3694])


def modules(key, source):
    """Yield a topologically sorted family of (module, source) pairs."""
    ns, head, src = unpack(key, source)
    root = DATA+f'StarBatch5_{key}'
    prefix = root+'Parts.'
    finish = f'end {ns}\n'
    a = src.index(DEF+'plan :')
    b = src.index(DEF+'pool :')
    c = src.index(THM+'valid :')
    d = src.index(THM+'star_ok :')
    e = src.index('\n', d)+1
    require(src[d:e].strip() == f'private theorem star_ok : pool.fast 5 {key} = true := by kernel_check_true',
            'Unexpected star proof')
    common = src[:a]
    top = head+'\n\n'+common
    plan = top+public(src[a:b]+src[c:d])+finish
    if key in SMALL:
        yield from plan_pieces(key,prefix,plan,common,finish)
    else:
        yield prefix+'Plan',plan
    stars = []
    for tag,text in star_parts(key,src[b:c]):
        if tag == 'Pool':
            yield prefix+tag,lines(stars)+common+text+finish
        else:
            stars.append(prefix+tag)
            yield prefix+tag,top+text+finish
    f = src.index(DEF+'extendPacket0 ')
    g = src.index(DEF+'packets :')
    h = src.index(THM+'page0 :')
    j = src.index(THM+'full :')
    l = src.index(DEF+'scheme1 :',j)
    z = src.index(DEF+'bank :',l)
    require(a < b < c < d < e < f < g < h < j < l < z, 'Unexpected chart layout')
    rate = src[e:f]
    require(not re.search(r'\b(plan|pool|star_ok)\b',rate), 'Unexpected dependency in ledger')
    ctx = re.findall(r'(?m)^(?:namespace |open |set_option ).+$',rate)
    nested = [s.split()[1] for s in ctx if s.startswith('namespace ')]
    require(not re.search(r'(?m)^end ',rate), 'Unexpected early namespace closure')
    packet_head = common+'\n'.join(ctx)+'\n\n'
    end = ''.join(f'end {s}\n' for s in reversed(nested))+finish
    yield prefix+'Rates',top+public(rate)+end
    packets = []
    kib, count = (320,4) if key in SMALL else (PACKET_KIB,12)
    for i,block in enumerate(groups(packet_fragments(src[f:g]),kib,count)):
        name = prefix+f'Packets{i:03}'
        packets.append(name)
        yield name,lines([prefix+'Rates'])+packet_head+public(block)+end
    prices, pivots = mask_chunks.page_data(src[g:h])
    certs = masks.certificates(src[a:c])
    base = masks.basis(src[g:h])
    setup, addresses = pack(src[g:h])
    require('LocalDoubleCut.Five.Page.stackedTest ' in setup, 'Expected full stacked pages')
    libs = [prefix+'Plan',prefix+'Pool',*packets,SCAN]
    yield prefix+'Setup',lines(libs)+packet_head+public(setup)+finish
    common += 'open GraphCutSpan.Fixed\n'
    scan = common+'open LocalDoubleCut.Five.Page\n'
    page_names = []
    originals = re.findall(r'(?m)^private theorem page(\d+) : Segment checkPage (\d+) (\d+) :=\n  @segment _ (\d+) 1 \(by kernel_check_true\)',src[h:j])
    require([tuple(map(int,row)) for row in originals] == [(y,y,y+1,y) for y in range(16)],
            'Unexpected page coverage')
    for y,row in enumerate(addresses):
        name = prefix+f'Page{y:02}'
        page_names.append(name)
        mask = mask_chunks.predict(y,prices[y],pivots[y],certs,base)
        if len(row)<=12:
            yield name,lines([prefix+'Setup'])+scan+mask+mask_chunks.direct_body(y)+finish
        else:
            checked = []
            for tag,code in scan_pieces(y,row):
                if prefix+tag == name:
                    yield name,lines(checked)+scan+mask+mask_chunks.mask_body(y)+code+finish
                else:
                    checked.append(prefix+tag)
                    yield prefix+tag,lines([prefix+'Setup'])+scan+code+finish
    tail = src[l:z]
    start = re.search(r'(?m)^private theorem (?:ok|shared)\d+ ',tail)
    require(start, 'Missing proper-image proofs')
    tables = tail[:start.start()]
    chunks = re.split(r'(?m)(?=^private (?:noncomputable def |theorem ))',tables)
    previous = prefix+'Setup'
    for i,text in enumerate(groups((x for x in chunks if x.strip()),640)):
        name = prefix+f'Tables{i:03}'
        yield name,lines([previous])+common+public(text)+finish
        previous = name
    raw = re.split(r'(?m)(?=^private theorem (?:ok|shared)\d+ )',tail[start.start():])
    if key in SPLIT_SIX:
        proper = []
        frames = []
        prices3 = proper_six.certificates(src[a:c])
        six = scan + 'open LocalDoubleCut.Six\n'
        for test in image_proofs(raw):
            if 'LocalDoubleCut.Six.test grid5.rotate' not in test:
                frames.append(test)
                continue
            p = int(re.match(r'private theorem ok(\d+) :',test)[1])
            support = []
            for tag,code in proper_six.batches(tables,public(test),prices3,key,p):
                name = prefix + tag
                imports = [previous,'Levine.ChartWalshProperSix']
                if tag.endswith('Final'):
                    imports.extend(support)
                    proper.append(name)
                else:
                    support.append(name)
                yield name,lines(imports)+six+code+finish
        for i,pieces in enumerate(groups(frames,320,3)):
            name = prefix+f'Proper{i:03}'
            proper.append(name)
            yield name,lines([previous])+common+public(pieces)+finish
    else:
        proper = []
        for i,pieces in enumerate(groups(image_proofs(raw),320,3)):
            name = prefix+f'Proper{i:03}'
            proper.append(name)
            yield name,lines([previous])+common+public(pieces)+finish
    require(proper, 'Missing proper modules')
    yield root,lines(page_names+proper)+common+public(src[j:l]+src[z:])


def dependencies(text):
    return re.findall(r'(?m)^import (Levine[.\w]+)$',text)


def validate(key, stream):
    """Reject duplicates, missing imports and unused support modules."""
    root=DATA+f'StarBatch5_{key}'
    graph={}
    for name,text in stream:
        require(name not in graph and root not in graph, 'Bad plan near '+name)
        require(name==root or name.startswith(root+'Parts.'), 'Unexpected module name')
        deps = [d for d in dependencies(text) if d.startswith(root+'Parts.')]
        require(all(x in graph for x in deps), 'Missing dependency in '+name)
        graph[name] = deps
        yield name,text
    seen=set()
    todo=[root]
    while todo:
        m=todo.pop()
        if m not in seen:
            seen.add(m)
            todo.extend(graph[m])
    require(seen == graph.keys(), 'Unreachable parts')


def replay(out, key, original):
    """Compare every source before returning the wrapper to star_batch."""
    from pathlib import Path
    root = f'StarBatch5_{key}'
    folder = Path(out)/(root+'Parts')
    files=set()
    for name,text in validate(key,modules(key,original)):
        short = name.split('.')[-1]
        if short == root:
            wrapper = text
        else:
            path=folder/(short+'.lean')
            require(path.read_bytes()==text.encode(), 'Unexpected source at '+str(path))
            files.add(path)
    require(files==set(folder.glob('*.lean')), 'Unexpected part inventory for '+root)
    return wrapper


def main():
    parser=ArgumentParser(description=__doc__)
    parser.add_argument('key',type=int)
    parser.add_argument('--source',type=Path,required=True)
    parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--write',action='store_true')
    args=parser.parse_args()
    def compare(path,text):
        if args.write and not path.exists():
            path.parent.mkdir(parents=True,exist_ok=True)
            with path.open('x') as handle:
                handle.write(text)
        require(path.read_bytes()==text.encode(),'Unexpected source at '+str(path))
    plan=[]
    for name,body in validate(args.key,modules(args.key,read(args.key,args.source))):
        compare(args.output/'src'/Path(*name.split('.')).with_suffix('.lean'),body)
        plan.append(name)
    compare(args.output/'plan',''.join(m+'\n' for m in plan))
    print(f'Prepared {len(plan)} Lean modules for 5/{args.key}')

if __name__=='__main__':
    main()
