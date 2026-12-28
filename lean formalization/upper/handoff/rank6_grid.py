"""Repackage a serial rank-six proof as an ordinary Lean import graph.

Each new module contains original declarations and imports only its inputs.
The direct Tail.step tests move into separate named lemmas. The original
checked theorem and index are checked in the final module. The planner is
untrusted and never adds an assumption or substitutes a Boolean result.
"""
import argparse
from collections import defaultdict, Counter
from dataclasses import dataclass
from hashlib import sha256
import json
from pathlib import Path
import re


DECL = re.compile(r'^(?:(?:private|noncomputable) )*(?:def|theorem) ([A-Za-z0-9_]+)\b')
UNSAFE = re.compile(r'\b(?:axiom|sorry|sorryAx|admit|native_decide|unsafe|implemented_by)\b')
WORDS = re.compile(r"\b[A-Za-z][A-Za-z0-9_']*")
HEX = re.compile('0x[a-fA-F0-9]+')
TAIL = re.compile(r'finished(\d*)$')
PAGE = re.compile(r'page(\d+)$')
PACKET = re.compile(r'(?:extendPacket|packet|paid|block)(\d+)(?:_ok)?$')
PRICE = re.compile(r'(?:pay|triple|covered|rest|resolved|charged)(\d+)(?:_.*)?$')
ROOT = 'Levine.ChartWalshData.StarBatch6_'


def rel(name, ext='.lean'):
    return Path(*name.split('.')).with_suffix(ext)


def digest(path):
    h = sha256()
    with path.open('rb') as f:
        for b in iter(lambda: f.read(1024*1024), b''):
            h.update(b)
    return h.hexdigest()


def from_plan(source, key):
    root = ROOT + str(key)
    names = (source/'plan').read_text().splitlines()
    if not names or len(set(names)) != len(names) or names[-1] != root:
        raise ValueError('Missing or duplicated source modules')
    prev = ''
    for n in names:
        if n != root and not re.fullmatch(re.escape(root) + r'Parts\.\w+', n):
            raise ValueError('Unexpected source module ' + n)
        s = (source/'src'/rel(n)).read_text()
        if prev and not s.startswith('import ' + prev + '\n'):
            raise ValueError('Expected the original linear imports, before repacking')
        yield n, s
        prev = n


@dataclass
class Row:
    old: int
    name: str
    context: tuple
    body: str

    def replace(self, name, text):
        return Row(self.old, name, self.context, text)


def parse(text, old, external, key):
    """Only the top-level command grammar used by rank6_full is accepted."""
    chart = ROOT + str(key)
    ctx, stack = [], []
    body = []
    name = ''
    for line in text.splitlines(keepends=True) + ['']:
        if line and (line[0].isspace() or not line.strip()):
            if body:
                body.append(line)
            elif line.strip():
                raise ValueError(f'Unexpected continuation {line[:110]}')
            continue
        if body:
            yield Row(old, name, tuple(ctx), ''.join(body).rstrip() + '\n')
            body = []
        if not line:
            break
        token = line.strip()
        if token.startswith('import '):
            mod = token[7:]
            if not re.fullmatch(r'Levine(?:\.\w+)+', mod):
                raise ValueError('Bad module import ' + mod)
            if not mod.startswith(chart+'Parts.') and mod not in external:
                external.append(mod)
        elif token.startswith('namespace '):
            stack.append((token[10:], len(ctx)))
            ctx.append(token)
        elif token.startswith('end '):
            nm, pos = stack.pop()
            if token[4:] != nm:
                raise ValueError('Unbalanced namespace ' + token)
            del ctx[pos:]
        elif token.startswith(('open ', 'set_option ')):
            if token not in ctx:
                ctx.append(token)
        elif (m := DECL.match(line)):
            name = m[1]
            body = [line]
        else:
            raise ValueError(f'Unrecognized generator command {token[:100]}')
    if stack:
        raise ValueError(f'Open namespaces {stack}')


def narrow_batches(parts):
    """Check prices by image, then combine guards sharing an eight-panel bucket."""
    for tag,rows in sorted(parts.items()):
        if tag[0]=='price':
            for row in rows:
                yield ('narrowPrice',tag[1]),row
    for tag,rows in sorted(parts.items()):
        if tag[0]!='guard':
            continue
        _,kind,bucket=tag
        limit=350 if kind==0 else 500
        if len(rows)%2:
            raise ValueError('Unpaired guard mask')
        visits=batch=0
        for mask,proof in zip(rows[::2],rows[1::2]):
            count=re.search(r'Payments\.Pairs\.of_test patterns6 (\d+) ',proof.body)
            if proof.name!=mask.name+'_ok' or not count or not 1<=int(count[1])<=160:
                raise ValueError('Unexpected guard theorem '+proof.name)
            n=int(count[1])
            if visits+n>limit:
                visits=0
                batch+=1
            out=('narrowGuard',kind,bucket,batch)
            yield out,mask
            yield out,proof
            visits+=n
    for tag,rows in sorted(parts.items()):
        if tag[0]=='resolve':
            for row in rows:
                yield ('narrowResolve',tag[1]//5),row


def classified(stream, external, key, pages, budget, split=None):
    """Assign short batches to independent jobs without changing their proofs."""
    last = []
    packet_id = used = 0
    count = 0
    all_pages, tail_ids, names = [], [], set()
    parts=defaultdict(list)
    for old, (source, text) in enumerate(stream):
        for row in parse(text, old, external, key):
            n = row.name
            unique = tuple(x for x in row.context if x.startswith('namespace ')) + (n,)
            if unique in names or UNSAFE.search(row.body):
                raise ValueError('Repeated or disallowed command ' + str(unique))
            names.add(unique)
            if split is not None and not tail_ids and not TAIL.fullmatch(n):
                split.remember(n,row.body)
            if x := TAIL.fullmatch(n):
                i = int(x[1] or 0)
                tail_ids.append(i)
                call = '(Or.inl (Or.inl (by kernel_check_true)))'
                if call in row.body:
                    test = 'Star.test rotation6 plan pool guard hints bank'
                    if test + ' p = true' not in row.body or row.body.count(call) != 1:
                        raise ValueError(f'Unexpected direct test in {n}')
                    if split is not None and split.has(i):
                        resolution=f'narrowResolved{i}'
                        for tag,symbol,body in split.proof(i):
                            identity=unique[:-1]+(symbol,)
                            decl=DECL.match(body)
                            if (identity in names or not decl or decl[1]!=symbol or UNSAFE.search(body)
                                    or tag[0] not in ('price','guard','resolve')):
                                raise ValueError('Unexpected narrow helper '+symbol)
                            names.add(identity)
                            parts[tag].append(row.replace(symbol,body.rstrip()+'\n'))
                        if unique[:-1]+(resolution,) not in names:
                            raise ValueError('Missing image resolution '+resolution)
                        replacement=f'(Or.inl (Or.inr {resolution}))'
                    else:
                        lemma = f'gridTest{i}'
                        yield ('direct', i//6), row.replace(lemma,
                            f'theorem {lemma} : {test} {i} = true := by kernel_check_true\n')
                        replacement=f'(Or.inl (Or.inl {lemma}))'
                    row = row.replace(n, row.body.replace(call, replacement))
                last.append(row)
            elif n in {'checked','index','fullSafe'}:
                last.append(row)
            elif m := PAGE.fullmatch(n):
                i = int(m[1])
                all_pages.append(i)
                yield ('page', i//pages), row
            elif m := PRICE.fullmatch(n):
                p = int(m[1])
                if n.startswith('pay') or n.startswith('triple'):
                    kind = 'prices'
                elif n.startswith('covered'):
                    kind = 'paid'
                elif n.endswith('_scan') or n in {f'rest{p}', f'resolved{p}', f'charged{p}'}:
                    kind = 'resolve'
                elif n.endswith('_ok') and '_bits' in n:
                    kind = 'lookup'
                else:
                    kind = 'mask'
                yield (kind,p,old),row
            elif m := PACKET.fullmatch(n):
                if n.startswith('extendPacket') and (used >= budget or count >= 22):
                    packet_id += 1
                    used = count = 0
                if n.startswith('extendPacket'):
                    count += 1
                used += len(row.body)
                yield ('packet',packet_id), row
            elif re.fullmatch(r'group\d+(_ok)?', n):
                yield ('pool',old),row
            elif n in ('blockGate','blockGate_ok'):
                yield ('gate',old),row
            elif re.fullmatch(r'(?:rate|rates|exterior|planes|ledger)\d+.*', n):
                yield ('ledger',old),row
            elif re.fullmatch(r'(scheme|addr)\d+|bank|hints', n):
                yield ('schemes',old),row
            elif n.startswith('merge') and n != 'merged_ok' or n in ('pool','star_ok'):
                yield ('pooljoin',old),row
            else:
                yield ('base',old),row
    if all_pages != list(range(256)) or tail_ids != list(range(66, -1, -1)):
        raise ValueError('Incomplete page or image enumeration')
    if [r.name for r in last[:2]] != ['fullSafe','finished66'] or [r.name for r in last[-2:]] != ['checked','index']:
        raise ValueError('Unexpected chart join')
    if f'theorem checked : PhysicalChartRanks.Checked (Archive.basis 6 {key})' not in last[-2].body:
        raise ValueError('Unexpected chart identity')
    if parts:
        if 'Levine.ChartWalshPairCover' not in external:
            external.append('Levine.ChartWalshPairCover')
        yield from narrow_batches(parts)
    for row in last:
        yield ('join',0),row


def batches(stream, low_memory=False):
    from itertools import groupby
    for tag, group in groupby(stream, key=lambda x: x[0]):
        rows = [r for _,r in group]
        # Each row is an entire declaration. Split the costliest reductions
        # using the same dependency and scope reconstruction as other cuts.
        span = {'direct':1, 'lookup':4, 'mask':32}.get(tag[0], len(rows)) if low_memory else len(rows)
        for i in range(0,len(rows),span):
            yield tag,rows[i:i+span]


def render(rows):
    out = []
    from itertools import groupby
    for ctx, group in groupby(rows, key=lambda r: r.context):
        if not ctx or not ctx[0].startswith('namespace Levine.ChartWalshPrice.'):
            raise ValueError('Missing chart namespace')
        out.extend(cmd+'\n' for cmd in ctx)
        out.extend(r.body for r in group)
        out.extend('end '+cmd[10:]+'\n' for cmd in reversed(ctx) if cmd.startswith('namespace '))
    return ''.join(out)


def phase(tag):
    kind = tag[0]
    if kind in ('direct','page'):
        return f'{kind}{tag[1]:03d}'
    if kind in ('prices','paid','resolve','lookup','mask'):
        return f'image{tag[1]}'
    return 'join' if kind == 'join' else 'base'


def cost(tag, content, n):
    """Scheduling hints only. No timeout depends on these estimates."""
    if tag[0]=='narrowGuard':
        return 5+sum(map(int,re.findall(r'Payments\.Pairs\.of_test patterns6 (\d+) ',content)))//18
    if tag[0]=='narrowPrice':
        return 6+n
    if tag[0] == 'page':
        return 30*n
    if tag[0] == 'packet':
        return 12 + len(content)//30000 + n//2
    if tag[0] == 'lookup':
        return 12 + 10*n
    if tag[0] == 'prices':
        return 10 + content.count('Payments.check ')*6 + content.count('Payments.tinyCheck ')*9
    if tag[0] == 'direct':
        return 35*n
    return 10 + len(content)//38000


def forest(stream, key, pages=8, packet_bytes=1_850_000, low_memory=False, split=None):
    """Yield (module name, Lean source, role, shard unit, time hint, declaration count)."""
    if pages <= 0 or packet_bytes <= 0:
        raise ValueError('Need positive page and packet limits')
    root = ROOT + str(key)
    externals, refs, deps, leaves = [], defaultdict(set), {}, set()
    roles = {}
    claims = classified(stream, externals, key, pages, packet_bytes,split)
    for i, (tag,rows) in enumerate(batches(claims,low_memory)):
        mod = root if tag[0] == 'join' else f'{root}Parts.Part{i:03}'
        code = render(rows)
        unit = phase(tag)
        sym = set(WORDS.findall(HEX.sub('', code)))
        edges = set().union(*(refs.get(s, ()) for s in sym))
        if tag[0] == 'join':
            edges.update(leaves)
        ancestors = set().union(*(deps[x] for x in edges))
        direct = sorted(edges - ancestors)
        deps[mod] = edges | ancestors
        leaves.difference_update(edges)
        leaves.add(mod)
        roles[mod] = unit
        bad = {x:roles[x] for x in direct if unit != 'join' and roles[x] not in ('base',unit)}
        if bad:
            raise ValueError(f'Unexpected branch link {mod} {unit}: {bad}')
        for r in rows:
            refs[r.name].add(mod)
        # All ordinary external imports remain available. Only the expensive
        # per-chart support trees wait until their first actual reference.
        imports = [x for x in externals if not x.startswith('Levine.FixedSpaces.')
                   or x.rsplit('.',1)[1] in sym or tag[0] == 'join'
                   or ('Relabel' in x and 'FixedSpaces' in sym)]
        head = ''.join('import '+x+'\n' for x in [*imports,*direct])
        yield mod, head+'\n'+code, tag[0], unit, cost(tag, code, len(rows)), len(rows)
    if leaves != {root}:
        raise ValueError('Missing final import closure')


def parity_files(source, key, single=False):
    """Extract only the parity block so even the largest chart can be streamed."""
    import gzip
    from polar_pages import HEADER, split
    block=[]
    with (gzip.open(source,'rb') if source.suffix=='.gz' else source.open('rb')) as f:
        for line in f:
            if block or re.match(rb'private (?:noncomputable )?def fill := widen 10 \d+ 0',line):
                block.append(line)
                if line.endswith(b' casesByBlock noGraph\n'):
                    break
        else:
            raise ValueError('No packed parity block. Supply the matching --support folder.')
    body=b''.join(block).decode()
    del block
    width = int(re.match(r'private (?:noncomputable )?def fill := widen 10 (\d+) 0',body)[1])
    if width not in range(5,21):
        raise ValueError('Unexpected parity table width')
    # A two-level split needs four 1024-lane pages. With fewer lanes
    # retain the original table, selector and proof in one support file.
    if single or width <= 11:
        # Retain the exact original bit table, selector and theorem. The two
        # exported declarations are precisely the aliases used by source_lines.
        stem = f'Batch6_{key}'
        ns = 'Levine.ChartWalshPrice.'+stem
        m = re.search(r'(?m)^private theorem (\w+)_ok : Pivot.Spaces.Safe 6 (\d+) \1 :=',body)
        if not m or int(m[2]) != key:
            raise ValueError('Wrong parity guard')
        body = re.sub(r'(?m)^private (?=(?:(?:noncomputable )?def|theorem) '+m[1]+r'(?:_ok)?\b)','',body)
        full = ('import Levine.PolarBatchData\nimport Levine.ChartWalshLinear\n\n'
                f'namespace {ns}\n'+HEADER+body+f'\nend {ns}\n')
        return {stem:full}
    # At least two pages are required in each tree. Width 13 has eight
    # 1024-lane pages, so a four-way split is the widest possible split.
    groups=min(16,1 << (width-11))
    link,files=split(body,groups=groups)
    if not link.startswith(f'import Levine.FixedSpaces.Batch6_{key}\n'):
        raise ValueError('Wrong parity chart')
    return files


def compact(source, key, support, panels):
    """Feed the existing serial generator directly, without a second source tree."""
    from rank6_full import modules
    if support is not None:
        actual = sum(f.read_text().count('\nnamespace Panel') for f in
                     support.glob(f'Batch6_{key}Part*.lean')) or 1
        if panels is None:
            panels = actual
        if panels != actual:
            raise ValueError(f'Parity panel mismatch, expected {actual}, received {panels}')
    if panels not in (1,4,8,16,32,64,128,256,512,1024):
        raise ValueError('Unexpected parity panel count')
    # The routing modulus only affects the untrusted ordering of residual
    # address groups. Refining the low-bit buckets preserves panel locality.
    # Every actual address lookup and every residual mask is checked in Lean.
    return modules(key,source,support,panels=max(256,panels),narrow_rest=True,pairs=True,triples=True)


def replay(out, key, original, panels):
    """Replay a committed grid from star_batch.py's parity-checked chart string."""
    from tempfile import TemporaryDirectory
    root = ROOT+str(key)
    work = out / (root.rsplit('.',1)[-1]+'Parts')
    seen = set()
    last = None
    with TemporaryDirectory() as folder:
        source = Path(folder)/'original.lean'
        source.write_bytes(original.encode())
        for name,text,*_ in forest(compact(source,key,None,panels),key):
            if last is not None:
                raise ValueError('Unexpected module after '+root)
            if name == root:
                last = text
                continue
            if not re.fullmatch(re.escape(root)+r'Parts\.Part\d+',name):
                raise ValueError('Unexpected grid module '+name)
            part = work / (name.rsplit('.',1)[1]+'.lean')
            if part in seen or part.read_bytes() != text.encode():
                raise ValueError('Changed grid source '+str(part))
            seen.add(part)
    if last is None or not seen or seen != set(work.rglob('*.lean')):
        raise ValueError('Incomplete grid for '+root)
    return last


def build(source, output, key, support=None, pages=8, packet_bytes=1_850_000, compare=False, panels=None,
          low_memory=False,narrow=False):
    root = ROOT+str(key)
    if not compare:
        output.mkdir(parents=True, exist_ok=True)
    jobs = {}
    def save(name, data, kind, unit, seconds, n):
        path = output/'src'/rel(name)
        if compare or path.exists():
            if path.read_bytes() != data:
                raise ValueError('Source mismatch in '+name)
        else:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(data)
        if name in jobs:
            raise ValueError('Duplicate module '+name)
        jobs[name] = dict(role=kind, unit=unit, weight=seconds, declarations=n,
                          sha256=sha256(data).hexdigest(), size=len(data),
                          imports=re.findall(r'(?m)^import (\S+)$',data.decode()))
    stem = f'Batch6_{key}'
    def support_order(files):
        count=len(files)-1
        if count not in (0,2,4,8,16):
            raise ValueError('Unexpected parity support group count')
        return [stem + f'Part{i:02}' for i in range(count)] + [stem]
    if support is not None:
        desc = json.loads((support/'sources.json').read_text())
        parts = support_order(desc['support'])
        if desc['key'] != key or set(desc['support']) != set(parts):
            raise ValueError('Parity manifest mismatch')
        for name in parts:
            data = (support/(name+'.lean')).read_bytes()
            if sha256(data).hexdigest() != desc['support'][name] or UNSAFE.search(data.decode()):
                raise ValueError('Invalid parity input '+name)
            save('Levine.FixedSpaces.'+name, data, 'parity', 'base', 100, 0)
    elif source.is_file():
        files = parity_files(source,key,single=(panels==1))
        parts = support_order(files)
        actual = sum(data.count('\nnamespace Panel') for data in files.values()) or 1
        if set(files) != set(parts) or (panels is not None and actual != panels):
            raise ValueError('Unexpected parity support layout')
        panels = actual
        for name in parts:
            data = files.pop(name)
            if UNSAFE.search(data):
                raise ValueError('Invalid parity input '+name)
            save('Levine.FixedSpaces.'+name,data.encode(),'parity','base',100,0)
    if source.is_dir():
        if panels is not None:
            raise ValueError('--panels is only for a compact source')
        stream = from_plan(source,key)
    else:
        stream = compact(source,key,support,panels)
    split=None
    if narrow:
        from narrow_split import Split
        if panels is None and support is not None:
            panels=sum(f.read_text().count('\nnamespace Panel') for f in support.glob(f'Batch6_{key}Part*.lean')) or 1
        if not panels:
            raise ValueError('Narrow-image grouping requires the number of panels')
        split=Split(key,panels)
    for name, body, role, unit, secs, count in forest(stream,key,pages,packet_bytes,low_memory,split):
        save(name, body.encode(), role,unit,secs,count)
    meta = dict(key=key,root=root,pages=pages,packet_bytes=packet_bytes,jobs=jobs)
    if low_memory:
        meta['low_memory']=True
    if narrow:
        meta['narrow_panels']=panels
    for name, data in [('plan',''.join(x+'\n' for x in jobs)),('manifest.json',json.dumps(meta,indent=2)+'\n')]:
        dest = output/name
        if compare or dest.exists():
            if dest.read_text() != data:
                raise ValueError('Mismatch in '+name)
        else:
            dest.write_text(data)
    if set(output.glob('src/**/*.lean')) != {output/'src'/rel(name) for name in jobs}:
        raise ValueError('Unexpected module in generated tree')
    print('Chart',key,'modules',len(jobs),'units',len({j['unit'] for j in jobs.values()}))
    print(Counter(j['role'] for j in jobs.values()))
    print('Source MiB',sum(j['size'] for j in jobs.values())//2**20,
          'manifest digest',digest(output/'manifest.json'))


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('key', type=int)
    parser.add_argument('--source', type=Path,required=True)
    parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--support',type=Path)
    parser.add_argument('--panels',type=int,choices=(1,4,8,16,32,64,128,256,512,1024),
                        help='parity panel count for compact sources, inferred from --support')
    parser.add_argument('--pages',type=int,default=8)
    parser.add_argument('--packet-bytes',type=int,default=1_850_000)
    parser.add_argument('--low-memory',action='store_true',
                        help='separate the direct tests and shorten residual lookup modules')
    parser.add_argument('--narrow',action='store_true',help='pay and discharge 12-bit images in small proofs')
    parser.add_argument('--compare',action='store_true')
    args=parser.parse_args()
    build(args.source,args.output,args.key,args.support,args.pages,args.packet_bytes,args.compare,args.panels,
          args.low_memory,args.narrow)
