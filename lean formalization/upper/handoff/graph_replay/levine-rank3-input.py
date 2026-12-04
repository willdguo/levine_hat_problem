from pathlib import Path
import runpy,sys,itertools
p=runpy.run_path('/private/tmp/levine-rank3-replay.py');globals().update((k,v) for k,v in p.items() if not k.startswith('_'))
def chart_decl(k):
 B,E,fam,states=chart(k);r=len(B);d=r+4; marks=sorted(set(states.values())-{-2,-1,16});hwidth=d if d%8==0 else 8*((d+7)//8);base=1<<d
 if 16 in states.values():raise ValueError('needs oriented leaves')
 piv=[]; rows=[0]*base
 for j in range(15):
  extra=[row+((x>>j&1)<<len(piv)) for x,row in zip(E,rows)]
  if len(set(extra))>len(set(rows)):rows=extra;piv.append(j)
 table=sum(idx<<(hwidth*j) for idx,j in enumerate(rows));assert len(piv)==d
 bitcode=' + '.join(f'(((t >>> {p}) % 2) <<< {j})' for j,p in enumerate(piv));tag=f'fun t => GraphicMinor.Codes.fromNat {d} (({hex(table)} >>> ({hwidth} * ({bitcode}))) % {base})'
 famVals=['['+','.join(str(E[j]) for j in l)+']' for l in fam];buckets='#['+','.join(famVals)+']';val=[cost(t) for t in E];peaks=[slots([x[0]>>j&1 for x in val],base) for j in range(4)];win=[slots([x[1]>>j&1 for x in val],base) for j in range(15)];full=f'some {E.index(32767)}' if 32767 in E else 'none';ma='['+','.join(f'({a},{hex(win[a-1]) if a else 0})' for a in marks)+']';return f'''def row{k} : Chart {r} where
  family := fun e => {buckets}[e]?.getD []
  tag := {tag}
  full := {full}
  peaks := ⟨{','.join(map(hex,peaks))}⟩
  marks := {ma}
'''
if __name__=='__main__':
 k=int(sys.argv[1]);out=Path(sys.argv[2]);out.write_text('import Levine.GraphSpanMachine\nimport Levine.Quotient.CensusBoolean\n\nnamespace Levine.GraphCutSpan\nset_option maxRecDepth 65536\nset_option maxHeartbeats 0\nset_option Elab.async false\n'+chart_decl(k)+f'\ntheorem replay{k} : row{k}.run (fun _ => false)=true := by kernel_check_true\nend Levine.GraphCutSpan\n')
