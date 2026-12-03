"""Write Lean inputs for the ticket-isometry audit of an individual diagram."""
import argparse
from collections import defaultdict
import re
from pathlib import Path
from assemble import checked_batches, ledger, models, source, store
from orbits import compute, checked_ranges, inverse, load
from replay import current, imports
from symmetry import raw
from groups import batches
from ledger import cells
from sibling_witness import lean_edges,tag

def packed(xs,width):
    return hex(sum(x << (width*i) for i,x in enumerate(xs)))

def vector(xs):
    return '!['+','.join(map(str,xs))+']'

def checked_spans(j):
    out=[]
    for key,mod in sorted(checked_batches.items()):
        if key.startswith(f'batch{j:04}_') and current(mod):
            m=re.search(r'theorem '+key+r'\s*:\s*Projected\.batch\s+\d+\s+\d+\s+\S+\s+\S+\s+(\d+)\s+(\d+)\s+(\d+)\s*=',source(mod).read_text())
            if m:
                step,start,span=map(int,m.groups())
                out.append((mod,key,step,start,span))
    return out

def emit(r):
    j,n=r['row'],r['n']
    code=f'{j:04}'
    root=f'Levine.BookPairProgress.Orbits.Row{code}'
    namespace=f'Levine.BookPair.Verified.Orbit{code}'
    S,L=f'(catalogue {j})',f'PriceData.ledger{code}'
    cn=f'ClassNumbers.base{code}'
    cm=f'ClassModels.verified{code}'
    model=models['verified'+code]
    axis=re.search(r'Projected\.batch\s+\d+\s+(\d+)\s+',source(next(mod for k,mod in checked_batches.items() if k.startswith('batch'+code+'_'))).read_text())[1]
    inputs=f'{S} {L} ClassNumbers.cap{code} {n} {axis} {cn} {cm}.1 {cm}.2.1 {cm}.2.2.1 {cm}.2.2.2'
    created=set()
    def write(part,dependencies,body,pure=False):
        headers=''.join(f'import {mod}\n'for mod in sorted(set(dependencies)))
        opened='open PriceSearch' if pure else 'open SevenProduct PriceSearch TicketIsometry'
        store(f'{root}.{part}',headers+f'\nnamespace {namespace}\n{opened}\n'
              +'set_option maxRecDepth 65536\nset_option maxHeartbeats 0\nset_option Elab.async false\n\n'
              +body+f'\nend {namespace}\n')
        created.add(part)
    def combined(name,parts):
        expr=lambda k,op:parts[0][k] if len(parts)==1 else fold([p[k]for p in parts],op)
        mask,proof=name+'Mask',name+'Paid'
        return (f'def {mask} := book_nat% {expr(0,lambda a,b:f"({a} ||| {b})")}\n'
                +f'theorem {proof} : Sibling.Covers {S} {L} 0 {mask} :=\n  '
                +expr(1,lambda a,b:f'(Sibling.unite {a} {b})')+'\n\n'),(mask,proof)
    orig=ledger[code];generic='Levine.BookPairProgress.TicketOrbitReferences'
    example=next(mod for k,mod in checked_batches.items()if k.startswith('batch'+code+'_'))
    baseline=next(m for m in imports(example) if 'BookPairClassNumbers' in m)
    numerals='Levine.BookPairNumerals';kernel='Levine.Quotient.CensusBoolean'
    knownFlags=checked_ranges(j,r['original'])
    reps=[idx for idx,_ in r['representatives'] if not knownFlags[idx]]
    flags=bytearray((len(knownFlags)+7)//8)
    for idx,certified in enumerate(knownFlags):
        if certified:flags[idx//8]|=1<<(idx%8)
    for idx in reps:flags[idx//8]|=1<<(idx%8)
    countMoves=len(r['moves'])
    rawcodes=[]
    for a,h in r['moves']:
        _,slots,flip,_=r['group'][a]
        rawcodes.append(f'⟨{packed(h,4)},{packed(slots,3)},{flip}⟩')
    rawtable='private def rawCodes : Array OrbitMachine.Permutation := #[\n  '+',\n  '.join(rawcodes)+']\n'
    rawtable+=f'def rawPick (i : Fin {countMoves}) := rawCodes[i.val]?.getD ⟨0,0,0⟩\n'
    rawtable+=f'def rawMotion (i : Nat) := rawPick (Fin.ofNat {countMoves} i)\n'
    rawtable+=f'def requiredMask := {hex(int.from_bytes(flags,"little"))}\n'
    write('References',['Levine.BookPairProgress.TicketOrbitMachine'],rawtable,pure=True)
    rates,_=raw(j)
    actions=f'private def values : State → Fin {n} → Int := '+vector(vector(rates[v][i] for v in range(n)) for i in range(32))+'\n'
    actions+=f'private theorem readValues (i : State) (v : Fin {S}.count) : {S}.coefficient i v=values i v :=\n  (by decide +kernel : ∀ (s : State) (t : Fin {S}.count),{S}.coefficient s t=values s t) i v\n\n'
    for a,(h,s,f,q) in enumerate(r['group']):
        full=tuple(h)+tuple(range(n,16))
        actions+=f'''private def old{a} : Fin {n} ≃ Fin {n} where
  toFun := {vector(h)}
  invFun := {vector(inverse(h))}
  left_inv := by decide +kernel
  right_inv := by decide +kernel

private def state{a} (i : State) : State := Fin.ofNat 32 (entry 5 {packed(q,5)} i.val)
private def core{a} : Motion {S} where
  hats := hatPermutation {packed(full,4)} {packed(inverse(full),4)} (by decide +kernel) (by decide +kernel)
  old := old{a}
  slot := fun u=>Fin.ofNat 8 (entry 3 {packed(s,3)} u.val)
  reverse := fun u=>({f}:Nat).testBit u.val
  frequency := state{a}
  oldHats := by decide +kernel
  coefficient := fun i v => (readValues i v).trans
    (((by decide +kernel : ∀ (x : State) (y : Fin {n}),values x y=values (state{a} x) (old{a} y)) i v).trans
      (readValues (state{a} i) (old{a} v)).symm)
  phase := by decide +kernel

'''
    for i,(a,h) in enumerate(r['moves']):
        actions+=f'private def move{i} := core{a}.fresh (hatPermutation {packed(h,4)} {packed(inverse(h),4)} (by decide +kernel) (by decide +kernel)) (by decide +kernel)\n'
    actions+='\nprivate def moves : Array (Motion '+S+') := #['+','.join(f'move{i}'for i in range(len(r["moves"])))+']\n'
    actions+=f'private def pick (i : Fin {countMoves}) : Motion {S} := moves[i.val]?.getD core0\n'
    actions+=f'def motion (i : Nat) := pick (Fin.ofNat {countMoves} i)\n'
    actions+=f'''theorem agreement (i : Nat) : Agree (motion i) (rawMotion i) := by
  let k := Fin.ofNat {countMoves} i
  exact ⟨(by decide +kernel : ∀ (j : Fin {countMoves}) (v : Hat),((pick j).hats v).val=(rawPick j).hat v.val) k,
    (by decide +kernel : ∀ (j : Fin {countMoves}) (u : Fin 8),(pick j).slot u=(rawPick j).slot u) k,
    (by decide +kernel : ∀ (j : Fin {countMoves}) (u : Fin 8),(pick j).reverse u=(rawPick j).reverse.testBit u.val) k⟩
'''
    write('Actions',[generic,root+'.References','Levine.BookPairCatalogue'],actions)
    # Old numerical shards discharge their complete intervals, including their
    # wrapped prefix in the final interval.
    known=checked_spans(j);old=[];text=''
    for k,(mod,key,step,start,span) in enumerate(known):
        size=step*span;lo=step*start
        text+=f'private def oldMask{k} := book_nat% ((2^{size}-1) <<< {lo})\n'
        text+=f'private theorem oldPaid{k} : Sibling.Covers {S} {L} 0 oldMask{k} :=\n  shift (of_windows {S} {L} {step} {start} {span} (by decide)\n'
        text+=f'    (Projected.paidWindow_of_batch {S} {L} {n} {axis} {cn} ClassNumbers.cap{code}\n      {cm}.1 {cm}.2.1 {cm}.2.2.1 {cm}.2.2.2 {step} {start} {span} IntegerChecks.{key}))\n'
        old.append((f'oldMask{k}',f'oldPaid{k}'))
    if not old:
        text+=f'private theorem oldZero : Sibling.Covers {S} {L} 0 0 := empty _ _\n'
        old=[('0','oldZero')]
    add,(m,v)=combined('previous',old)
    text+=add+f'def knownMask := book_nat% ({m} ||| ({m} >>> {L}.ticketCount))\n'
    text+=f'theorem knownPaid : Sibling.Covers {S} {L} 0 knownMask := include_wrap {v}\n'
    write('Known',[generic,numerals,model,orig,*[s[0]for s in known]],text)
    groups=[];directModules=[];summaries=[]
    siblings=[];direct_positions=reps
    if j in (8131,8227):
        _,tickets=cells(j)
        siblings,direct_positions=batches(n,tickets,reps,40)
    for begin in range(0,len(siblings),16):
        tagname=f'DirectSiblings{begin//16:03}'
        staged='';certs='';parts=[]
        for offset,((pre,u,p),members) in enumerate(siblings[begin:begin+16],begin):
            key=f'family{offset}'
            dim=max([n,*[1+max(h,t)for _,h,t in pre]])
            staged+=f'private def {key}Prefix : List Projected.Edge := {lean_edges(pre)}\n'
            staged+=f'private def {key}Caps := book_nat% SiblingCandidates.propose {n} {axis} {cn} {key}Prefix {p} {dim} {u}\n'
            staged+=f'def {key} : Sibling.Group := ⟨{key}Prefix,{u},{p},{dim},{key}Caps⟩\n'
            staged+=f'theorem {key}Valid : {key}.valid {n} {axis} {cn}=true := by kernel_check_true\n'
            shapes=defaultdict(list)
            for i,pos in members:
                terms=tickets[i][0]
                _,a,b=terms[pos]
                shapes[terms[:pos],terms[pos+1:]].append(256*i+16*a+b)
            for k,((front,back),entries)in enumerate(shapes.items()):
                cell=f'{key}Shape{k}';rowskey=f'{cell}Rows'
                keycode=tag(front+((u,0,0),)+back)
                staged+=f'def {cell} : Sibling.KeyShape := ⟨{lean_edges(front)},{lean_edges(back)},{keycode},{2048**len(front)}⟩\n'
                staged+=f'theorem {cell}Valid : {cell}.valid {key} {n}=true := by kernel_check_true\n'
                staged+=f'def {rowskey} : List Nat := ['+','.join(map(str,entries))+']\n'
                staged+=f'theorem {cell}Accepted : {rowskey}.all (fun z=>{cell}.accept {key} {L} ((0+z/256)%{L}.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true\n'
                mk=f'{cell}Mask';pf=f'{cell}Paid'
                certs+=f'private def {mk} := book_nat% Sibling.marks ({rowskey}.map (·/256))\n'
                certs+=f'private theorem {pf} : Sibling.Covers {S} {L} 0 {mk} :=\n  Sibling.from_shape {inputs} {key} {cell} 0 {rowskey} {key}Valid {cell}Valid {cell}Accepted\n'
                parts.append((mk,pf))
        st,pair=combined(tagname,parts)
        write(tagname+'Numbers',[baseline,orig,kernel,numerals,'Levine.BookPairProgress.SiblingCandidates','Levine.BookPairSiblingKeyMachine'],staged,pure=True)
        summaries.append(certs+st)
        directModules.append(f'{root}.{tagname}Numbers')
        groups.append(pair)
    for begin in range(0,len(direct_positions),1536):
        t='';numeric='';parts=[];partName=f'Direct{begin//1536:03}'
        for a in range(begin,min(begin+1536,len(direct_positions)),96):
            k=a//96;ids=direct_positions[a:a+96]
            numeric+=f'def indices{k} : List Nat := ['+','.join(map(str,ids))+']\n'
            numeric+=f'theorem amount{k} : indices{k}.all (fun i=>Projected.ticket {n} {axis} {cn} ({L}.numericTicket ((0+i)%{L}.ticketCount)))=true := by kernel_check_true\n\n'
            t+=f'private def marks{k} := book_nat% Sibling.marks indices{k}\n'
            t+=f'private theorem exact{k} : Sibling.Covers {S} {L} 0 marks{k} :=\n  Sibling.from_direct {inputs} 0 indices{k} amount{k}\n\n'
            parts.append((f'marks{k}',f'exact{k}'))
        st,p=combined(partName,parts)
        write(partName+'Numbers',[baseline,orig,kernel],numeric,pure=True)
        summaries.append(t+st)
        directModules.append(f'{root}.{partName}Numbers')
        groups.append(p)
    bank,bankPair=combined('sources',[('knownMask','knownPaid')]+groups)
    bank+=f'theorem requiredPaid : Sibling.Covers {S} {L} 0 requiredMask := restrict_sources sourcesPaid (by decide +kernel)\n'
    bankdeps=[root+'.Known',root+'.References',*directModules]
    if siblings:bankdeps.append('Levine.BookPairSiblingKeys')
    write('Bank',bankdeps,''.join(summaries)+bank)
    # Every recorded position is compared with one of those certified sources.
    # Each block contains the exact original ledger positions in increasing order.
    missing=[i for i,good in enumerate(knownFlags) if not good]
    runs=[]
    for i in missing:
        if runs and i==runs[-1][0]+runs[-1][1]:
            runs[-1]=(runs[-1][0],runs[-1][1]+1)
        else:
            runs.append((i,1))
    dense=j in (1,4)
    if dense:
        blocks=[(v+start,list(range(v+start,v+min(start+128,length))))for v,length in runs for start in range(0,length,128)]
    else:
        covered=set(reps)
        by_bucket={}
        for pos in missing:
            if pos not in covered:
                by_bucket.setdefault((pos//4096)*4096,[]).append(pos)
        blocks=[(lo,indices[start:start+128])for lo,indices in by_bucket.items()
                for start in range(0,len(indices),128)]
    proofModules=[];proofs=[];bridges=[]
    for g in range(0,len(blocks),64):
        lab=f'Checks{g//64:03}';out='';semantic='';parts=[]
        for i,(lo,positions) in enumerate(blocks[g:g+64],g):
            count=len(positions)
            values=[]
            for k in positions:
                orbit,motion=r['claims'][k]
                assert motion<256
                idx=r['representatives'][orbit][0]
                values.append(256*idx+motion+((k-lo)<<32 if not dense else 0))
            if dense:
                packet=packed(values,32)
                out+=f'def chunk{i} := {packet}\ntheorem references{i} : OrbitMachine.claims {n} rawMotion {L} requiredMask {lo} {count} chunk{i}=true := by kernel_check_true\n'
                semantic+=f'private def shape{i} := book_nat% ((2^{count}-1) <<< {lo})\n'
                semantic+=f'private theorem check{i} : Sibling.Covers {S} {L} 0 shape{i} :=\n  shift (of_integer_claims {S} {n} {cm}.1 rawMotion motion agreement {L} requiredMask {lo} {count} chunk{i} requiredPaid references{i})\n'
            else:
                encoded='['+','.join(hex(v)for v in values)+']'
                out+=f'def chunk{i} : List Nat := {encoded}\ntheorem references{i} : OrbitMachine.sparseClaims {n} rawMotion {L} requiredMask {lo} chunk{i}=true := by kernel_check_true\n'
                semantic+=f'private def shape{i} := book_nat% (Sibling.marks (chunk{i}.map (· >>> 32)) <<< {lo})\n'
                semantic+=f'private theorem check{i} : Sibling.Covers {S} {L} 0 shape{i} :=\n  shift (of_scattered_claims {S} {n} {cm}.1 rawMotion motion agreement {L} requiredMask {lo} chunk{i} requiredPaid references{i})\n'
            parts.append((f'shape{i}',f'check{i}'))
        st,p=combined(lab,parts)
        write(lab,[root+'.References',orig,kernel],out,pure=True)
        bridges.append(semantic+st)
        proofModules.append(f'{root}.{lab}');proofs.append(p)
    st,(mask,pf)=combined('validated',[bankPair,*proofs])
    st+=f'theorem numeric{code} (i : Fin {L}.ticketCount) :\n    Supported {S} ({L}.ticket i).terms ({L}.ticket i).price ({L}.ticket i).ceiling :=\n  complete {S} {L} {mask} {pf} (by decide +kernel) i\n'
    write('Complete',[root+'.Bank',root+'.Actions',*proofModules],''.join(bridges)+st)
    # Previous versions emitted individual proof wrappers. Only inputs
    # reached by the regenerated diagram are part of this certificate.
    for old in source(root+'.Complete').parent.glob('*.lean'):
        if old.stem not in created and re.fullmatch(r'(?:Direct(?:Siblings)?\d+(?:Numbers)?|Checks\d+)',old.stem):
            if f'namespace {namespace}\n' not in old.read_text():
                raise RuntimeError(f'Unrecognized generated source {old}')
            old.unlink()
    print('row',j,'direct representatives',len(direct_positions),'prefix families',len(siblings),'check modules',len(directModules),'+',len(proofModules),flush=True)

def fold(xs,combine):
    while len(xs)>1:
        xs=[combine(xs[i],xs[i+1])if i+1<len(xs)else xs[i]for i in range(0,len(xs),2)]
    return xs[0]

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('rows',nargs='+',type=int)
    parser.add_argument('--cache',type=Path)
    args=parser.parse_args()
    for j in args.rows:
        f=args.cache/f'row{j:04}.json.gz' if args.cache else None
        record=load(f) if f and f.exists() else compute(j)
        emit(record)
