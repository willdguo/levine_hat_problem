"""Write the direct and shared-prefix checks for the same selected tickets."""
import argparse
from collections import defaultdict
from pathlib import Path
import re
from assemble import checked_batches,ledger,source
from replay import imports
from ledger import cells
from groups import report
from symmetry import raw

def cap_generator(j):
    import numpy as np
    hats,phase=raw(j)
    n=len(hats)
    old=np.arange(1<<n,dtype=np.int32)
    bits=(old[:,None]>>np.arange(n,dtype=np.int32)[None,:])&1
    base=bits@np.asarray(hats,dtype=np.int32)
    signs=1-2*((np.asarray(phase,dtype=np.int32)[:,None]>>np.arange(8,dtype=np.int32)[None,:])&1)
    def caps(prefix,slot,price,dim):
        w=np.arange(1<<dim,dtype=np.int32)
        scores=262144+price*base[w%len(old)]
        for u,h,t in prefix:
            diff=((w>>h)&1)-((w>>t)&1)
            scores+=96*diff[:,None]*signs[None,:,u]
        packed=np.stack((scores[:,signs[:,slot]==1].max(axis=1),scores[:,signs[:,slot]==-1].max(axis=1)),axis=1)
        return int.from_bytes(packed.astype('<u4').tobytes(),'little')
    return caps

def lean_edges(ts):
    return '['+','.join(f'({u},{h},{t})'for u,h,t in ts)+']'

def tag(ts):
    z=1
    for u,h,t in reversed(ts):
        z=2048*z+256*u+16*h+t
    return z

def write_examples(directory,cache,j,count):
    n,tickets=cells(j)
    groups,_=report(j,cache,12)
    code=f'{j:04}';L=f'PriceData.ledger{code}';base=f'ClassNumbers.base{code}'
    integer=next(m for k,m in checked_batches.items()if k.startswith('batch'+code+'_'))
    numbers=next(m for m in imports(integer)if 'BookPairClassNumbers' in m)
    a=int(re.search(r'Projected\.batch \d+ (\d+) ',source(integer).read_text())[1])
    files=[numbers,ledger[code],'Levine.BookPairSiblingKeyMachine','Levine.BookPairProgress.SiblingCandidates',
           'Levine.BookPairNumerals','Levine.Quotient.CensusBoolean']
    header=''.join(f'import {f}\n'for f in files)+'\nnamespace Levine.BookPair.CompareSiblings\nset_option maxHeartbeats 0\nset_option maxRecDepth 65536\nset_option Elab.async false\n'
    old=header;new=header;literal=[]
    native=cap_generator(j)
    for idx,((prefix,u,p),members) in enumerate(groups[:count]):
        dim=max([n,*[1+max(h,t)for _,h,t in prefix]])
        ids=[i for i,_ in members]
        old+=f'private def ids{idx} : List Nat := ['+','.join(map(str,ids))+']\n'
        old+=f'private theorem original{idx} : ids{idx}.all (fun i=>Projected.ticket {n} {a} {base} ({L}.numericTicket (i%{L}.ticketCount)))=true := by kernel_check_true\n'
        new+=f'private def pre{idx} : List Projected.Edge := {lean_edges(prefix)}\n'
        new+=f'private def cap{idx} := book_nat% SiblingCandidates.propose {n} {a} {base} pre{idx} {p} {dim} {u}\n'
        literal.append((idx,hex(native(prefix,u,p,dim))))
        new+=f'private def grp{idx} : Sibling.Group := ⟨pre{idx},{u},{p},{dim},cap{idx}⟩\n'
        new+=f'private theorem valid{idx} : grp{idx}.valid {n} {a} {base}=true := by kernel_check_true\n'
        shapes=defaultdict(list)
        for i,pos in members:
            terms=tickets[i][0]
            _,h,t=terms[pos]
            shapes[terms[:pos],terms[pos+1:]].append(256*i+16*h+t)
        for k,((front,back),zs)in enumerate(shapes.items()):
            key=tag(front+((u,0,0),)+back);scale=2048**len(front)
            label=f'{idx}_{k}'
            new+=f'private def shape{label} : Sibling.KeyShape := ⟨{lean_edges(front)},{lean_edges(back)},{key},{scale}⟩\n'
            new+=f'private theorem shapeOK{label} : shape{label}.valid grp{idx} {n}=true := by kernel_check_true\n'
            new+=f'private def rows{label} : List Nat := ['+','.join(map(str,zs))+']\n'
            new+=f'private theorem tests{label} : rows{label}.all (fun z=>shape{label}.accept grp{idx} {L} ((z/256)%{L}.ticketCount) ((z/16)%16) (z%16))=true := by kernel_check_true\n'
    witness=new
    for idx,num in literal:
        witness=re.sub(r'private def cap'+str(idx)+r' := book_nat% [^\n]+',f'private def cap{idx} := {num}',witness)
    for name,text in [('Original',old),('Grouped',new),('Literal',witness)]:
        (directory/f'BookSibling{name}.lean').write_text(text+'end Levine.BookPair.CompareSiblings\n')

if __name__=='__main__':
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('directory',type=Path)
    parser.add_argument('cache',type=Path)
    parser.add_argument('row',type=int)
    parser.add_argument('--count',type=int,default=5)
    args=parser.parse_args()
    write_examples(args.directory,args.cache,args.row,args.count)
