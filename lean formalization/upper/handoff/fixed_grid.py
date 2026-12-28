"""Plan the rank-four fixed-space graphs without checking any search in Python.

The counters below are cost estimates only. For every subdivided root Lean
checks the prefix count, every suffix, and the full range of initial roots.
The chart root and its exact physical index still require Lean verification.
"""
from collections import Counter,defaultdict
from functools import lru_cache
from hashlib import sha256
from itertools import groupby
from pathlib import Path
import argparse,ast,gzip,json,re

from rank6_grid import DECL,UNSAFE,WORDS,HEX,cost,rel
from recovery_grid import extract_fixed,check,prepare,batches,classify,render

# An entry counts one call of skipKnown. Slots of the same four-element
# segment can differ in work by more than four orders of magnitude.
LIMIT=3500

class Estimate:
    def __init__(self,source):
        raw=source.split('private def buckets : Array (List (Nat × Fin 256)) := #',1)[1].split('\n\n',1)[0]
        self.buckets=ast.literal_eval(raw)
        self.allowed=int(re.search(r'private def allowed : Nat := (0x[0-9a-f]+)',source)[1],16)
        self.options=lru_cache(None)(self.available)
        self.count=lru_cache(None)(self.weight)
        self.starts=[(29,w,0,w) for w,_ in self.buckets[0]]
        self.weights=[self.count(*item) for item in self.starts]

    @staticmethod
    def hole(c):
        return ((c+1)&(32767^c)).bit_length()-1

    def available(self,c):
        return [w for w,_ in self.buckets[self.hole(c)] if not w&c]

    def children(self,k,o,c,lo):
        e=self.hole(c)
        for w in self.options(c):
            z=c|(o&w)
            if lo<=w and (self.allowed>>z)&1:
                yield k-1,o^w,z,w if self.hole(z)==e else 0

    def weight(self,k,o,c,lo):
        if not k or c==32767:
            return 1
        return 1+sum(self.count(*child) for child in self.children(k,o,c,lo))

    def cuts(self,j):
        states=[self.starts[j]]
        for depth in (1,2):
            states=[s for t in states for s in (self.children(*t) if t[0] and t[2]!=32767 else [t])]
            costs=[self.count(*s) for s in states]
            if costs and max(costs)<=LIMIT:
                return depth,costs
        raise ValueError(f'No economical cut at start {j}')

    def release(self):
        self.options.cache_clear()
        self.count.cache_clear()

def intervals(costs):
    a=load=0
    for i,t in enumerate(costs):
        check(0<t<=LIMIT,'Unsplit graph test')
        if load+t>LIMIT:
            yield a,i
            a=i
            load=0
        load+=t
    if load:
        yield a,len(costs)

def joined(names):
    check(names,'Empty segment')
    if len(names)==1:
        return names[0]
    split=len(names)//2
    return '(combine '+joined(names[:split])+' '+joined(names[split:])+')'

def proof(name,goal,a,b):
    return (f'theorem {name} : Segment {goal} {a} {b} :=\n'
            f'  @segment _ {a} {b-a} (by kernel_check_true)\n\n')

def blockify(graph, size=32):
    """Bound the cost of looking up a terminal in the kernel.

    A two-level table keeps both array lookups short. The public rows
    array is defined from this lookup, and record_fast proves agreement
    for every legal index. Each leaf also checks the index bound.
    """
    pat=r'(?ms)^def rows : Array \(List Nat\) := #\[\n(.*?)\]\n\ndef record .*?^def terminal '
    m=re.search(pat,graph)
    if not m:raise ValueError('Unrecognized fixed-space rows')
    entries=m[1].split(',\n')
    if not all(e.startswith('  [') and e.endswith(']') for e in entries):
        raise ValueError('Unexpected layout')
    n=len(entries)
    blocks=['  #[\n'+',\n'.join(entries[i:i+size])+']' for i in range(0,n,size)]
    payload=',\n'.join(blocks)
    replacement=f'''def blocks : Array (Array (List Nat)) := #[
{payload}]

def fastRow (i : Nat) : List Nat :=
  ((blocks[i/{size}]?).getD #[])[i%{size}]?.getD []

def rows : Array (List Nat) := Array.ofFn (fun i : Fin {n} => fastRow i.val)

def record (i : Nat) := rows[i]?.getD []

theorem record_fast {{i : Nat}} (sm : i < {n}) : record i = fastRow i := by
  unfold record
  rw [Array.getElem?_eq_getElem (by simpa [rows] using sm)]
  simp [rows]

def leaf (s : List Nat) := decide (index.find s < {n}) && (fastRow (index.find s) == s)

def locate (s : List Nat) := index.find s

theorem exact_row (s : List Nat) (pass : leaf s = true) : record (locate s) = s := by
  unfold leaf at pass
  obtain ⟨small, same⟩ := Bool.and_eq_true _ _ |>.mp pass
  exact (record_fast (of_decide_eq_true small)).trans (beq_iff_eq.mp same)

def terminal '''
    return graph[:m.start()]+replacement+graph[m.end():],n
def blocked_routes(routing, n, chart, size=32):
    """Use the same fast lookup for a route and recover the original Segment."""
    match=re.search(r'(?ms)^private def routes : Array Route := #\[\n(.*?)\]\n\ndef route \(i : Nat\).*?^def check := test rows route (\w+)\.select\n',routing)
    if not match or match[2]!=chart:raise ValueError('Unrecognized route table')
    entries=match[1].split(',\n')
    if len(entries)!=n or not all(e.startswith('  ⟨') and e.endswith('⟩') for e in entries):
        raise ValueError('Incorrect number of routes')
    blocks=['  #[\n'+',\n'.join(entries[i:i+size])+']' for i in range(0,n,size)]
    payload=',\n'.join(blocks)
    replacement=f'''private def routes : Array (Array Route) := #[
{payload}]

def route (i : Nat) := ((routes[i/{size}]?).getD #[])[i%{size}]?.getD default

def check (i : Nat) :=
  let t := route i
  PhysicalWideMoves.test t.turns 4 t.names (fastRow i) ({chart}.select t.target).stars

theorem asSegment (passed : Segment check 0 {n}) :
    Segment (test rows route {chart}.select) 0 rows.size := by
  intro i lo hi
  have bound : i < {n} := by simpa [rows] using hi
  have same : rows[i]?.getD [] = fastRow i := record_fast bound
  unfold test
  rw [same]
  exact passed i lo bound
'''
    return routing[:match.start()]+replacement+routing[match.end():]

def split_row(name,sections,meter,selector,put):
    check(len(sections)==3,'Bad row fragments '+name)
    graph,valid,routing=sections
    head=graph[:graph.index('def target :')]
    end=f'end Levine.FixedSpaces.{name}\n\n'
    a=graph.index('private theorem part0 :')
    b=graph.index('theorem run :')
    base=graph[:a]
    for decl in ('def allowed ', 'def terminal ', 'theorem possible '):
        check(base.count('private '+decl)==1,'Missing '+decl)
        base=base.replace('private '+decl,decl)
    base,nrows=blockify(base)
    start=put(base+end,[],[],'rowData')
    original=graph[a:b]
    parts=list(re.finditer(
        r'private theorem part(\d+) : Segment \(table.targetSlot allowed terminal\) (\d+) (\d+) :=\n'
        r'  @segment _ (\d+) (\d+) \(by kernel_check_true\)\s*',original))
    check(parts and ''.join(m[0] for m in parts)==original,'Unexpected target test')
    starts=[]
    stop=0
    for m in parts:
        i,lo,hi,x,n=map(int,m.groups())
        check(i==lo==x==stop and hi==lo+n,'Nonconsecutive search')
        starts.append(i)
        stop=hi
    run=graph[b:]
    check(stop==len(meter.weights) and f'(n := {stop})' in run and
          re.findall(r'\bpart\d+\b',run)==[f'part{i}' for i in starts],'Bad target interval or join')
    checks=[]
    target='(table.targetSlot allowed terminal)'
    for i in starts:
        finish=next((j for j in starts if j>i),stop)
        weights=meter.weights[i:finish]
        if sum(weights)<=LIMIT:
            checks.append((sum(weights),proof(f'part{i}',target,i,finish)))
            continue
        # Reuse the original target statement and the original combine tree.
        # The new theorem at each original start has precisely its old type.
        names=[]
        for j in range(i,finish):
            label=f'startAt{j}'
            names.append(label)
            weight=meter.weights[j]
            if weight<=LIMIT:
                checks.append((weight,proof(label,target,j,j+1)))
                continue
            depth,costs=meter.cuts(j)
            prefix=f'(table.unsignedPrefixSlot allowed terminal {depth} {j})'
            items=[]
            for lo,hi in intervals(costs):
                part=f'suffixAt{j}_{lo}'
                items.append(part)
                checks.append((sum(costs[lo:hi]),proof(part,prefix,lo,hi)))
            checks.append((0,f'theorem {label} : Segment {target} {j} {j+1} :=\n'
                           f'  table.target_of_unsigned_prefixes allowed terminal {depth} {j} {len(costs)}\n'
                           f'    (by kernel_check_true) {joined(items)}\n\n'))
        checks.append((0,f'theorem part{i} : Segment {target} {i} {finish} :=\n  {joined(names)}\n\n'))
    targets=[]
    glue=[]
    buf=[]
    load=0
    for weight,code in checks:
        if not weight:
            glue.append(code)
            continue
        if buf and load+weight>LIMIT:
            targets.append(put(head+''.join(buf)+end,[start],[],'rowSearch'))
            buf=[]
            load=0
        buf.append(code)
        load+=weight
    if buf:
        targets.append(put(head+''.join(buf)+end,[start],[],'rowSearch'))
    done=put(head+''.join(glue)+run+valid,targets,[],'rowJoined')
    pos=routing.index('private theorem block0 :')
    last=routing.index('theorem safe :')
    header=routing[:routing.index('private def routes :')]
    key=routing[:pos].replace('private def route (','def route (').replace('private def check :=','def check :=')
    chart='Chart'+name.removeprefix('Row').split('_',2)[0]+'_'+name.split('_',2)[1]
    key=blocked_routes(key,nrows,chart)
    routes=put(key+end,[start,selector],[],'rowRoutes')
    chunks=re.split(r'(?m)^(?=private theorem block\d+ :)',routing[pos:last])[1:]
    check(chunks and ''.join(chunks)==routing[pos:last],'Missing route check')
    checked=[]
    for off in range(0,len(chunks),6):
        text=''.join(chunks[off:off+6]).replace('private theorem block','theorem block')
        checked.append(put(header+text+end,[routes],[],'rowTests'))
    endproof,count=re.subn(rf'(?m)^(    route {chart}\.select )(.+)$',r'\1(asSegment \2)',routing[last:])
    check(count==1,'Missing final routed segment')
    return put(header+endproof,[done,*checked],[name],'rowSafe')

def refine(text,rank,key):
    text,old=extract_fixed(text,rank,key)
    check(old,'Missing graph')
    new=[]
    def put(body,links,exports,role='base'):
        i=len(new)
        check(all(0<=j<i for j in links),'Forward import')
        new.append((body,links,exports,role))
        return i
    row=f'Row4_{key}_'
    begin=next(i for i,(_,_,out) in enumerate(old) if any(n.startswith(row) for n in out))
    selector=begin-1
    check(old[selector][2]==[f'Chart4_{key}'],'Bad destination table')
    for item in old[:begin]:
        put(*item)
    sections=[]
    for body,links,exports in old[begin:]:
        check(links==[selector],'Unexpected row dependency')
        for part in re.split(r'(?m)^(?=namespace Levine\.FixedSpaces\.)',body):
            if part:
                sections.append((part.splitlines()[0].split('.')[-1],part))
    small=[]
    load=0
    def flush():
        if small:
            put(''.join(x[1] for x in small),[selector],[x[0] for x in small],'rowSmall')
            small.clear()
    for name,units in groupby(sections,key=lambda x:x[0]):
        bodies=[part for _,part in units]
        if not name.startswith(row):
            check(name==f'Chart4_{key}Relabel','Unexpected relabel')
            flush()
            put(''.join(bodies),[selector],[name])
            continue
        estimate=Estimate(bodies[0])
        try:
            weight=sum(estimate.weights)
            if weight+load>LIMIT or len(small)>=4:
                flush()
                load=0
            if weight>LIMIT:
                split_row(name,bodies,estimate,selector,put)
            else:
                small.append((name,''.join(bodies)))
                load+=weight
        finally:
            estimate.release()
    check(not small and [sym for _,_,out,_ in new for sym in out]==[sym for _,_,out in old for sym in out],
          'Changed fixed-space exports')
    return text,new

def build(source,output,rank,key,compare=False):
    check(rank==4 and key in (15,39,161),'Unexpected rank or key')
    label=f'StarBatch{rank}_{key}'
    mod='Levine.ChartWalshData.'+label
    data=gzip.open(source,'rt').read() if source.suffix=='.gz' else source.read_text()
    data=data.removesuffix(f'\n#print axioms Levine.ChartWalshPrice.{label}.index\n')
    check(not UNSAFE.search(data) and '#print' not in data,'Unexpected source command')
    original=sha256(data.encode()).hexdigest()
    data,fixed=refine(data,rank,key)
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
    for i,(body,links,exports,role) in enumerate(fixed):
        name=f'{mod}Parts.Part{i:03}'
        direct=[f'{mod}Parts.Part{j:03}' for j in links]
        deps[name]=set(direct).union(*(deps[d] for d in direct))
        leaves.difference_update(direct)
        leaves.add(name)
        for symbol in exports:
            refs[symbol].add(name)
        base=[n for n in imports if not n.startswith('Levine.FixedSpaces.Batch')]
        if role=='rowData':
            base.append('Levine.GraphSpanUnsignedSplit')
        text=''.join(f'import {n}\n' for n in [*base,*direct])+'\n'+body
        put(name,text,role,'base',12+body.count('kernel_check_true'),sum(1 for line in body.splitlines() if DECL.match(line)))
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
