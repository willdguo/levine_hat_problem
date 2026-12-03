"""Choose exact price rows that can share the envelopes for two arrow slots."""
from collections import defaultdict
from heapq import heapify, heappop, heappush
from itertools import combinations
from pathlib import Path
import argparse
import re
from assemble import checked_batches, ledger, source
from ledger import cells
from orbits import checked_ranges
from replay import imports
from sibling_witness import lean_edges, tag


def families(n,tickets,indices,minimum):
    candidates=defaultdict(list)
    for i in indices:
        edges,price,_=tickets[i]
        if len(edges)<2:continue
        dim=max(n,1+max(max(h,t)for _,h,t in edges))
        for x,y in combinations(range(len(edges)),2):
            left,right=edges[x],edges[y]
            prefix=tuple(sorted(edges[:x]+edges[x+1:y]+edges[y+1:]))
            prefix_size=max([n,*[1+max(h,t)for _,h,t in prefix]])
            # Order the two arrows canonically, placing a fresh maximal hat in
            # the first when it is absent from both the prefix and the second.
            if (max(prefix_size,1+max(left[1:]))!=dim or
                    max(prefix_size,1+max(right[1:]))==dim and right[0]<left[0]):
                first,second=y,x
            else:first,second=x,y
            if max(prefix_size,1+max(edges[first][1:]))<dim:continue
            key=prefix,edges[first][0],edges[second][0],price,dim
            candidates[key].append((i,first,second))
    keys=list(candidates)
    queue=[(-len(candidates[k]),i)for i,k in enumerate(keys)if len(candidates[k])>=minimum]
    heapify(queue);out=[];remaining=set(indices)
    while queue:
        old,k=heappop(queue);key=keys[k]
        group=[v for v in candidates[key]if v[0]in remaining]
        if len(group)==-old:
            out.append((key,group));remaining.difference_update(i for i,_,_ in group)
        elif len(group)>=minimum:heappush(queue,(-len(group),k))
    return out,sorted(remaining)


def sample(where,row,count):
    n,tickets=cells(row);known=checked_ranges(row,len(tickets));indices=[i for i,v in enumerate(known)if not v]
    groups,left=families(n,tickets,indices,50)
    code=f'{row:04}';L=f'PriceData.ledger{code}';base=f'ClassNumbers.base{code}'
    original=next(m for k,m in checked_batches.items()if k.startswith('batch'+code+'_'))
    numbers=next(m for m in imports(original)if 'BookPairClassNumbers' in m)
    a=int(re.search(r'Projected\.batch \d+ (\d+) ',source(original).read_text())[1])
    dependencies=[numbers,ledger[code],'Levine.BookPairSiblingKeyMachine','Levine.BookPairProgress.TwoArrowMachine',
                  'Levine.BookPairNumerals','Levine.Quotient.CensusBoolean']
    header=''.join(f'import {f}\n'for f in dependencies)+'\nnamespace Levine.BookPair.CompareTwoArrows\nset_option maxHeartbeats 0\nset_option maxRecDepth 65536\nset_option Elab.async false\n'
    orig=header;new=header;tested=0
    for k,((prefix,u,v,p,dim),group) in enumerate(groups[:count]):
        # Cap the benchmarking sample to limit concurrent kernel memory.
        group=group[:320];tested+=len(group)
        ids=[i for i,_,_ in group]
        old=f'old{k}'
        orig+=f'def {old} : List Nat := ['+','.join(map(str,ids))+']\n'
        orig+=f'theorem {old}OK : {old}.all (fun i=>Projected.ticket {n} {a} {base} ({L}.numericTicket (i%{L}.ticketCount)))=true := by kernel_check_true\n'
        name=f'family{k}';new+=f'def {name}Pre : List Projected.Edge := {lean_edges(prefix)}\n'
        for sign in ['true','false']:
            new+=f'def {name}{sign} := book_nat% TwoArrow.proposal {n} {a} {base} {name}Pre {p} {dim} {u} {v} {sign}\n'
        new+=f'def {name} : TwoArrow.Group := ⟨{name}Pre,{u},{v},{p},{dim},{name}true,{name}false⟩\n'
        new+=f'theorem {name}OK : {name}.valid {n} {a} {base}=true := by kernel_check_true\n'
        firsts=defaultdict(lambda:defaultdict(list))
        for i,f,z in group:
            es=tickets[i][0];_,h,t=es[f];_,r,s=es[z]
            firsts[h,t][es[:z],es[z+1:]].append(256*i+16*r+s)
        for ix,((h,t),shapes) in enumerate(firsts.items()):
            parent=f'{name}Part{ix}';cap=parent+'Bound'
            new+=f'def {cap} := book_nat% TwoArrow.candidate {name} {h} {t}\n'
            new+=f'theorem {cap}OK : TwoArrow.approves {name} {h} {t} {cap}=true := by kernel_check_true\n'
            new+=f'def {parent} := TwoArrow.following {name} {h} {t} {cap}\n'
            for ix2,((before,after),rows) in enumerate(shapes.items()):
                family=f'{parent}Shape{ix2}';key=tag(before+((v,0,0),)+after)
                new+=f'def {family} : Sibling.KeyShape := ⟨{lean_edges(before)},{lean_edges(after)},{key},{2048**len(before)}⟩\n'
                new+=f'theorem {family}OK : {family}.valid {parent} {n}=true := by kernel_check_true\n'
                new+=f'def {family}Rows : List Nat := ['+','.join(map(str,rows))+']\n'
                new+=f'theorem {family}RowsOK : {family}Rows.all (fun z=>{family}.accept {parent} {L} ((z/256)%{L}.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true\n'
    for label,body in [('Original',orig),('Grouped',new)]:
        (where/f'BookTwoArrows{label}.lean').write_text(body+'end Levine.BookPair.CompareTwoArrows\n')
    print('row',row,'tested',tested,'covered',len(indices)-len(left),'of',len(indices),flush=True)

if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__);p.add_argument('directory',type=Path);p.add_argument('row',type=int);p.add_argument('--count',default=1,type=int)
    o=p.parse_args();sample(o.directory,o.row,o.count)
