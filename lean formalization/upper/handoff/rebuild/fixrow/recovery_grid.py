"""Untrusted splitter for ordinary rank-four to rank-six Walsh proposals.

A checked root must import the graph, use the original chart identity, and
pass Lean's full theorem, index value and axiom checks in ci_grid.py.
"""
from collections import Counter,defaultdict
from hashlib import sha256
from itertools import groupby
from pathlib import Path
import argparse,gzip,json,re

from rank6_grid import DECL,UNSAFE,WORDS,HEX,PACKET,PRICE,TAIL,Row,cost,digest,rel
from rank6_panels import ScanPlan,split_tail
from rank6_triples import optimize


def check(value,message):
    if not value:
        raise ValueError(message)


def divide_pool(pool, valid, star_ok, rank, key, size=24):
    """Check the pool in order, then join consecutive pools in a balanced tree."""
    prefix = 'private noncomputable def pool : Star.Pool := ⟨[\n'
    if not (pool.startswith(prefix) and pool.endswith(']⟩\n\n')
            and valid.startswith('private theorem valid : ')
            and star_ok.startswith(f'private theorem star_ok : pool.fast {rank} {key} = true := by kernel_check_true')):
        raise ValueError('Unexpected star pool format')
    payload = pool[len(prefix):-4]
    entries = payload.split(',\n') if payload.strip() else []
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
    (hp : p.fast {rank} {key} = true) (hq : q.fast {rank} {key} = true) :
    (unite p q).fast {rank} {key} = true := by
  unfold Star.Pool.fast at *
  simp only [unite, List.all_append, hp, hq, Bool.and_self]

'''
    names = []
    for j in range(0,len(entries),size):
        label = f'group{j}'
        names.append(label)
        rows = ',\n'.join(entries[j:j+size])
        yield f'private noncomputable def {label} : Star.Pool := ⟨[\n{rows}]⟩\n\n'
        yield f'private theorem {label}_ok : {label}.fast {rank} {key} = true := by kernel_check_true\n\n'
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
            yield (f'private theorem {ok} : {label}.fast {rank} {key} = true :=\n'
                   f'  unite_ok {x}_ok {y}_ok\n\n')
            children.append(label)
        names = children
        level += 1




def partition(source,rank,key):
    """Preserve original declaration scope and reopen it after a split."""
    ctx,stack=[],[]
    imports=[]
    rows=[]
    seen=set()
    def commands():
        start=0
        for cut in re.finditer(r'(?m)^\S',source):
            yield source[start:cut.start()]
            start=cut.start()
        yield source[start:]
    for block in commands():
        if not block.strip():
            continue
        first=block.partition('\n')[0]
        if first.startswith('import '):
            module=first[7:]
            check(re.fullmatch(r'Levine(?:\.\w+)+',module),first)
            if module not in imports:
                imports.append(module)
        elif first.startswith('namespace ') or first=='section':
            stack.append((first,len(ctx)))
            ctx.append(first)
        elif first.startswith(('open ','set_option ')):
            check(stack,'Option outside a namespace')
            ctx.append(first)
        elif first=='end' or first.startswith('end '):
            label,pos=stack.pop()
            check(first==close(label),f'Unbalanced {first}')
            del ctx[pos:]
        elif m:=DECL.match(first):
            check(ctx and ctx[0].startswith('namespace Levine.ChartWalshPrice.'),'Unexpected declaration')
            name=m[1]
            token=tuple(x for x in ctx if x.startswith('namespace '))+(name,)
            check(token not in seen,f'Duplicate declaration {token}')
            seen.add(token)
            rows.append(Row(0,name,tuple(ctx),block.rstrip()+'\n'))
        else:
            raise ValueError('Unexpected top-level command '+first[:90])
    check(not stack and rows and imports,'Unbalanced source')
    return imports,rows


def close(cmd):
    return 'end' if cmd=='section' else 'end '+cmd[10:]


def render(rows):
    out=[]
    for ctx,group in groupby(rows,key=lambda r:r.context):
        out.extend(x+'\n' for x in ctx)
        out.extend(r.body for r in group)
        out.extend(close(x)+'\n' for x in reversed(ctx) if x=='section' or x.startswith('namespace '))
    return ''.join(out)


def extract_fixed(text,rank,key):
    """Preserve the separate graph-search evidence preceding a Walsh proof."""
    prefix='namespace Levine.FixedSpaces.'
    if prefix not in text:
        return text,[]
    start=text.index(prefix)
    stop=text.index(f'namespace Levine.ChartWalshPrice.SignedPivot{rank}_{key}\n')
    check(start<stop,'Fixed-space sources must precede the chart')
    sections=[]
    chart=f'Chart{rank}_{key}'
    row=f'Row{rank}_{key}_'
    for body in re.split(r'(?m)^(?=namespace Levine\.FixedSpaces\.)',text[start:stop]):
        if not body:
            continue
        name=body.partition('\n')[0].removeprefix(prefix)
        check(body.rstrip().endswith(f'end Levine.FixedSpaces.{name}'),'Unbalanced fixed-space namespace')
        check(name in (chart,chart+'Relabel') or name.startswith(row),'Unexpected fixed-space certificate '+name)
        sections.append((name,body))
    blocks=[]
    def unit(parts,links,public=()):
        body=''.join(parts)
        blocks.append((body,list(links),list(public)))
        return len(blocks)-1

    # Preserve complete source scopes. The book supplies the independent
    # destinations, which are joined by the select function.
    first=next(i for i,(name,s) in enumerate(sections) if name==chart and re.search(r'(?m)^def dest\d+ ',s))
    select=next(i for i,(name,s) in enumerate(sections) if name==chart and '\ndef select ' in s)
    check(0<first<select and all(name==chart for name,_ in sections[:select+1]),'Bad signed destination bank')
    book=unit([s for _,s in sections[:first]],[])
    dest=[]
    for i in range(first,select,3):
        dest.append(unit([s for _,s in sections[i:min(select,i+3)]],[book]))
    selector=unit([sections[select][1]],dest,[chart])
    # Repeated uses of one row namespace hold the row, its verification
    # and the route. All three travel together and use the selector.
    names,parts=[],[]
    checks=size=0
    for name,rows in groupby(sections[select+1:],key=lambda x:x[0]):
        current=''.join(s for _,s in rows)
        if name==chart+'Relabel':
            check('\ntheorem valid :' in current,'Bad relabeling')
        else:
            check(name.startswith(row) and '\ntheorem safe :' in current,'Missing row proof')
            check(set(re.findall(rf'\b{row}[\d_]*\b',current))=={name},'Unexpected cross-row link')
        if names and (checks>=40 or size+len(current)>250_000 or len(names)>=6):
            unit(parts,[selector],names)
            names,parts=[],[]
            checks=size=0
        names.append(name)
        parts.append(current)
        checks+=current.count('kernel_check_true')
        size+=len(current)
    check(parts and names[-1]==chart+'Relabel','Incomplete fixed-space search')
    unit(parts,[selector],names)
    check(''.join(b[0] for b in blocks)==text[start:stop],'Fixed-space proof changed')
    return text[:start]+text[stop:],blocks




def rank_five_images(text,key):
    """Keep the statement of every image and replace large monolithic proofs."""
    import recover_six as split
    prefix='private theorem '
    start=re.search(r'(?m)^private theorem (?:ok|shared)\d+ :',text)
    check(start,'Missing image tests')
    end=text.index('private noncomputable def bank :',start.start())
    head=text[:start.start()]
    certs=split.certificates(head[head.index('private noncomputable def plan :'):])
    check(certs,'Missing proper-image certificates')
    raw=re.split(r'(?m)(?=^private theorem (?:ok|shared)\d+ :)',text[start.start():end])
    body=['open LocalDoubleCut.Five.Page\nopen LocalDoubleCut.Six\n']
    expected={}
    six=[]
    frame=[]
    total=0
    for part in raw:
        if not part.strip():
            continue
        if part.startswith(prefix+'shared'):
            name=re.match(prefix+r'(shared\d+) :',part)
            check(name and part.rstrip().endswith('= true := by kernel_check_true'), 'Unexpected shared image proof')
            tests=re.findall(r'LocalDoubleCut\.FiveFrame\.test grid5\.rotate \d+ frames\d+ entry\d+\n'
                             r'      \(pool\.extend plan \d+\) guard \d+',part)
            check(len(tests)==part.count('&&')+1,'Missing shared image')
            for test in tests:
                check(test not in expected,'Duplicate shared image')
                expected[test]=name[1]
            continue
        m=re.match(prefix+r'ok(\d+) :',part)
        check(m and part.count(prefix+'resolved'+m[1]+' :')==1,'Unexpected proper-image statement')
        i=int(m[1])
        if 'LocalDoubleCut.Six.test grid5.rotate' in part:
            check(f'Six.test grid5.rotate {key} six{i} ps{i} entry{i}' in part,'Wrong image identity')
            source=part.replace('private theorem ','theorem ')
            groups=list(split.modules(head,source,certs,key,i))
            check(groups[0][0]==f'Six{i}Masks' and groups[-1][0]==f'Six{i}Final','Incomplete split')
            check(all('kernel_check_true' in code for _,code in groups),'Empty proper-image group')
            total+=sum(code.count('theorem sixLive') for _,code in groups)
            body.extend(code+'\n' for _,code in groups)
            six.append(i)
        else:
            if re.search(r'\bshared\d+\b',part):
                goal,sep,rest=part.partition(' = true := by exact ')
                test=goal.split(':',1)[1].strip()
                line,newline,remain=rest.partition('\n')
                target=expected.pop(test,None)
                check(sep and newline and target and re.findall(r'\bshared\d+\b',line)==[target],
                      'Mismatched shared image')
                part=goal+' = true := by kernel_check_true\n'+remain
            check(not re.search(r'\bshared\d+\b',part) and 'LocalDoubleCut.FiveFrame.test grid5.rotate' in part,
                  'Unrecognized proper-image proof')
            body.append(part)
            frame.append(i)
    check(not expected and len(set(six+frame))==len(six+frame),'Incomplete proper-image breakdown')
    print(f'Chart 5/{key}: {len(six)} Six images, {total} scan blocks, {len(frame)} frame images',flush=True)
    return 'import Levine.ChartWalshProperSix\n'+head+''.join(body)+text[end:]

def prepare(text,rank,key):
    if rank==5:
        if 'private theorem page0 :' in text:
            from recover_pages import rewrite
            text=rewrite(text,key)
        text=rank_five_images(text,key)
    guard=re.search(r'(?m)^private noncomputable def fill := widen (\d+) (\d+) 0$',text)
    check(guard and int(guard[1])==rank+4,'Missing parity width')
    width=int(guard[2])
    support={}
    panels=1
    if width>=12:
        from polar_pages import split
        panels=1<<(width-10)
        groups=min(panels//2,16)
        text,support=split(text,groups=groups)
        check(len(support)==groups+1,'Incomplete parity partition')
    a=text.index('private noncomputable def pool : Star.Pool')
    b=text.index('private theorem valid : ',a)
    c=text.index('private theorem star_ok : ',b)
    d=text.index('\n',c)+1
    body=''.join(divide_pool(text[a:b],text[b:c],text[c:d],rank,key))
    text=text[:a]+body+text[d:]
    text=re.sub(r'(?m)^private (?=(?:noncomputable )?def |theorem )','',text)
    if rank==6:
        check('theorem page0 :' not in text,'Use the full-image planner for 256-page charts')
        plan=ScanPlan(key,max(256,panels),pairs=True)
        # The regular-expression rewrites only touch the payment suffix
        # and added imports. Keep the much larger packet bank out of them.
        first=re.search(r'(?m)^noncomputable def pay\d+_\d+ ',text)
        if first:
            line=text.index('\n')+1
            prefix=text[line:first.start()]
            plan.remember(prefix)
            text=text[:line]+text[first.start():]
        text=plan.transform(text)
        check(plan.paired_images==plan.consumed and not plan.payments,'Unmatched payment group')
        text=optimize(text,set())
        if first:
            edge=re.search(r'(?m)^noncomputable def pay\d+_\d+ ',text).start()
            text=text[:edge]+prefix+text[edge:]
            del prefix,first
    else:
        text=split_tail(text)
    imports,rows=partition(text,rank,key)
    split=None
    if rank==6:
        from recover_narrow import Split
        split=Split(key,panels)
        for row in rows:
            if TAIL.fullmatch(row.name):
                break
            split.remember(row.name,row.body)
        if 'Levine.ChartWalshPairCover' not in imports:
            imports.append('Levine.ChartWalshPairCover')
    return imports,rows,support,split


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


def classify(rows,rank,key,split):
    additions=defaultdict(list)
    names={r.name for r in rows}
    grouped=set()
    used=set()
    joins=[]
    tail=[]
    for row in rows:
        n=row.name
        m=TAIL.fullmatch(n)
        if m:
            p=int(m[1] or 0)
            tail.append(p)
            needle='(Or.inl (Or.inl (by kernel_check_true)))'
            if needle in row.body:
                rotate='rotation6' if rank==6 else f'grid{rank}.rotate'
                test=f'Star.test {rotate} plan pool guard hints bank'
                check(test+' p = true' in row.body and row.body.count(needle)==1,'Unexpected test '+n)
                if split is not None and split.has(p):
                    for tag,symbol,body in split.proof(p):
                        decl=DECL.match(body)
                        check(decl and decl[1]==symbol and symbol not in names,'Duplicate narrow helper '+symbol)
                        names.add(symbol)
                        additions[tag].append(row.replace(symbol,body.rstrip()+'\n'))
                    check(f'narrowResolved{p}' in names,'Missing resolution')
                    joins.append(row.replace(n,row.body.replace(needle,f'(Or.inl (Or.inr narrowResolved{p}))')))
                    continue
                lemma=f'gridTest{p}'
                yield ('direct',p),row.replace(lemma,f'theorem {lemma} : {test} {p} = true := by kernel_check_true\n')
                row=row.replace(n,row.body.replace(needle,f'(Or.inl (Or.inl {lemma}))'))
            joins.append(row)
        elif n in ('index','checked'):
            joins.append(row)
        elif rank==5 and (m:=re.fullmatch(r'six(Paid|Rejected|Live)(\d+)_(\d+)(?:_ok)?',n)):
            name,p,i=m[1],int(m[2]),int(m[3])
            width={'Paid':4,'Rejected':5,'Live':2}[name]
            yield ('proper'+name,p,i//width),row
        elif rank==5 and (m:=re.fullmatch(r'(?:six(?:Bits|Valid|Same|Loops|Paid|Rejected)|ok|resolved)(\d+)(?:_ok)?',n)):
            yield ('resolve',int(m[1])),row
        elif rank==5 and (m:=re.fullmatch(r'(pricesAt|rejectedAt|live)(\d+)_(\d+)(?:_ok)?',n)):
            name,p,i=m[1],int(m[2]),int(m[3])
            width=2 if name=='live' else 4
            yield ('full'+name,p,i//width),row
        elif rank==5 and (m:=re.fullmatch(r'(?:pricesMask|rejectedMask|loopsAt|residual|defaultBits|page)(\d+)(?:_ok)?',n)):
            yield ('page',int(m[1])),row
        elif rank==4 and re.fullmatch(r'shared\d+',n):
            check('kernel_check_true' in row.body,'Bad shared proof')
            grouped.add(n)
        elif rank==4 and (m:=re.fullmatch(r'(?:ok|resolved)(\d+)',n)):
            if refs:=re.findall(r'\bshared\d+\b',row.body):
                check(len(refs)==1 and refs[0] in grouped,'Missing shared leaf')
                used.add(refs[0])
                new,count=re.subn(r'(?m)^( +)(?:exact .*)?\bshared\d+\b.*$',r'\1kernel_check_true',row.body)
                check(count==1 and 'kernel_check_true' in new,'Unrecognized shared proof')
                row=row.replace(n,new)
            yield ('resolve',int(m[1])),row
        elif rank==4 and (m:=re.fullmatch(r'(?:cash|earned)(\d+)',n)):
            yield ('fullCash',int(m[1])//2),row
        elif rank==4 and re.fullmatch(r'region\d+_\d+|allEarned|graphicMask|full',n):
            yield ('fullRegion',n),row
        elif PACKET.fullmatch(n):
            yield ('packet',),row
        elif rank < 6 and (m:=re.fullmatch(r'(?:shared|ok)(\d+)',n)):
            # Keep the kernel reduction and its immediate corollaries together.
            # For rank four this is also the grouping used in Five.stackedTest.
            yield ('resolve',int(m[1])//3),row
        elif m:=PRICE.fullmatch(n):
            p=int(m[1])
            if n.startswith(('pay','triple')):
                yield ('prices',p),row
            elif n.startswith('covered'):
                yield ('paid',p),row
            elif n.endswith('_ok') and '_bits' in n:
                yield ('lookup',p),row
            elif n.endswith('_scan') or n in (f'rest{p}',f'resolved{p}',f'charged{p}'):
                yield ('resolve',p//3),row
            else:
                yield ('mask',p),row
        elif re.fullmatch(r'group\d+(?:_ok)?',n):
            yield ('pool',),row
        elif re.fullmatch(r'merge\d+_\d+(?:_ok)?|pool|star_ok',n):
            yield ('pooljoin',),row
        elif n in ('fill','blocks','casesByBlock','noGraph','blockGate','blockGate_ok'):
            yield ('gate',),row
        elif re.fullmatch(r'ledger\d+.*|rates?\d+.*|exterior\d+.*|planes\d+.*',n):
            yield ('ledger',),row
        elif re.fullmatch(r'scheme\d+|addr\d+|hints|bank',n):
            yield ('schemes',),row
        elif m:=re.fullmatch(r'page(\d+)',n):
            yield ('page',int(m[1])//2),row
        else:
            yield ('base',),row
    check(tail==list(range(66,-1,-1)),'Expected one step for each tail index')
    check([x.name for x in joins[-2:]]==['checked','index'],'Incomplete join')
    check(f'theorem checked : PhysicalChartRanks.Checked (Archive.basis {rank} {key})' in joins[-2].body,
          'Wrong physical chart')
    check(grouped==used,'Orphan shared proof')
    if additions:
        yield from narrow_batches(additions)
    for row in joins:
        yield ('join',),row


def batches(rows):
    for tag,group in groupby(rows,key=lambda item:item[0]):
        kind=tag[0]
        limits={'packet':1_150_000,'pool':1_600_000,'mask':3_000_000,'prices':1_000_000}
        size=checks=0
        buf=[]
        for _,row in group:
            cut=(size>=limits.get(kind,1_500_000) or checks>={'packet':12,'lookup':5,'prices':12}.get(kind,10))
            ok=(kind=='packet' and row.name.startswith('extendPacket') or
                kind=='prices' and re.fullmatch(r'pay\d+_\d+',row.name) or
                kind not in ('packet','prices','join','direct','gate'))
            if buf and cut and ok:
                yield tag,buf
                size=checks=0
                buf=[]
            size+=len(row.body)
            checks+=row.body.count('kernel_check_true')
            buf.append(row)
        if buf:
            yield tag,buf


def build(source,output,rank,key,compare=False):
    check(rank in (4,5,6) and key>=0,'Unexpected rank or key')
    label=f'StarBatch{rank}_{key}'
    mod='Levine.ChartWalshData.'+label
    data=gzip.open(source,'rt').read() if source.suffix=='.gz' else source.read_text()
    data=data.removesuffix(f'\n#print axioms Levine.ChartWalshPrice.{label}.index\n')
    check(not UNSAFE.search(data) and '#print' not in data,'Unexpected source command')
    original=sha256(data.encode()).hexdigest()
    data,fixed=extract_fixed(data,rank,key)
    # Relinquish the original UTF-8 source before the large mask expansion.
    owned=[data]
    del data
    imports,rows,support,split=prepare(owned.pop(),rank,key)
    jobs={}
    def save(path,content):
        if compare or path.exists():
            check(path.is_file() and path.read_bytes()==content,'Changed source '+str(path))
        else:
            path.parent.mkdir(parents=True,exist_ok=True)
            path.write_bytes(content)
    def put(name,text,role,unit,weight,count):
        check(name not in jobs and not UNSAFE.search(text),'Bad module '+name)
        dep=re.findall(r'(?m)^import (\S+)$',text)
        raw=text.encode()
        save(output/'src'/rel(name),raw)
        jobs[name]=dict(role=role,unit=unit,weight=weight,declarations=count,sha256=sha256(raw).hexdigest(),
                        size=len(raw),imports=dep)
    for name,body in support.items():
        put('Levine.FixedSpaces.'+name,body,'parity','base',100,0)
    refs=defaultdict(set)
    deps={}
    leaves=set()
    for i,(body,links,exports) in enumerate(fixed):
        name=f'{mod}Parts.Part{i:03}'
        direct=[f'{mod}Parts.Part{j:03}' for j in links]
        deps[name]=set(direct).union(*(deps[d] for d in direct))
        leaves.difference_update(direct)
        leaves.add(name)
        for symbol in exports:
            refs[symbol].add(name)
        base=[n for n in imports if not n.startswith('Levine.FixedSpaces.Batch')]
        text=''.join(f'import {n}\n' for n in [*base,*direct])+'\n'+body
        put(name,text,'base','base',12+body.count('kernel_check_true'),sum(1 for line in body.splitlines() if DECL.match(line)))
    for i,(tag,group) in enumerate(batches(classify(rows,rank,key,split)),start=len(fixed)):
        kind=tag[0]
        name=mod if kind=='join' else f'{mod}Parts.Part{i:03}'
        code=render(group)
        tokens=set(WORDS.findall(HEX.sub('',code)))
        edges=set().union(*(refs.get(token,()) for token in tokens))
        if kind=='join':
            edges.update(leaves)
        ancestors=set().union(*(deps[d] for d in edges))
        direct=sorted(edges-ancestors)
        deps[name]=edges|ancestors
        leaves.difference_update(edges)
        leaves.add(name)
        for row in group:
            refs[row.name].add(name)
        base=[n for n in imports if not n.startswith('Levine.FixedSpaces.Batch') or
              n.rsplit('.',1)[-1] in tokens or kind=='join']
        text=''.join(f'import {n}\n' for n in [*base,*direct])+'\n'+code
        unit='join' if kind=='join' else f'direct{tag[1]:03}' if kind=='direct' else 'base'
        put(name,text,kind,unit,cost(tag,code,len(group)),len(group))
    check(leaves=={mod},'Incomplete root')
    meta=dict(rank=rank,key=key,root=mod,source=original,jobs=jobs)
    save(output/'plan',''.join(n+'\n' for n in jobs).encode())
    save(output/'manifest.json',(json.dumps(meta,indent=2)+'\n').encode())
    check(set(output.glob('src/**/*.lean'))=={output/'src'/rel(n) for n in jobs},'Unexpected source modules')
    print(f'Chart {rank}/{key}: {len(jobs)} modules, original SHA256 {original}',flush=True)
    print(Counter(x['role'] for x in jobs.values()),flush=True)


if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('chart')
    parser.add_argument('--source',type=Path,required=True)
    parser.add_argument('--output',type=Path,required=True)
    parser.add_argument('--compare',action='store_true')
    args=parser.parse_args()
    check(re.fullmatch(r'[456]/\d+',args.chart),'Use rank/key')
    build(args.source,args.output,*map(int,args.chart.split('/')),args.compare)
