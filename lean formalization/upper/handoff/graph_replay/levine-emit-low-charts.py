from pathlib import Path
import runpy,sys,json,contextlib,io,concurrent.futures,collections
P=runpy.run_path('/private/tmp/levine-rank3-replay.py');globals().update((k,v) for k,v in P.items() if not k.startswith('_'))
folder=Path('/private/tmp/levine-low-r3-leaves');out=Path('lean formalization/upper/Levine/RankThreeLowCharts');out.mkdir(exist_ok=True)
paid=set(json.loads((folder/'paid-237.json').read_text()));openCharts=set(json.loads((folder/'open-419.json').read_text())); universe=sorted(paid|openCharts)
def packed(xs,width):return sum(v<<(width*j) for j,v in enumerate(xs))
def index(keys):
 if not keys:return (1,1,0,0)
 A,B,C=2305843009213693951,2305843009213693921,2305843009213693907;n=len(keys);bins=n//3+1
 size=max(3,int(n*1.4))
 while True:
  if any(size%d==0 for d in range(2,1+int(size**.5))):size+=1;continue
  grp=[[] for _ in range(bins)]
  for i,h in enumerate(keys):grp[(h%A)%bins].append((i,(h%B)%size, 1+(h%C)%(size-1)))
  order=sorted(range(bins),key=lambda g:-len(grp[g]));ids=[-1]*size;seeds=[0]*bins
  for b in order:
   entries=grp[b];found=False
   for seed in range(min(65536,size)):
    pt=[(v+seed*t)%size for i,v,t in entries]
    if len(set(pt))==len(pt) and all(ids[j]<0 for j in pt):
     for (i,_,_),j in zip(entries,pt):ids[j]=i
     seeds[b]=seed;found=True;break
   if not found:break
  else:
   return bins,size,packed(seeds,16),packed([max(z,0) for z in ids],16)
  size+=1

def row(k):
 with contextlib.redirect_stdout(io.StringIO()):B,E,fam,states=chart(k)
 d=7;r=3;marks=sorted(set(states.values())-{-1,-2,16});piv=[];rows=[0]*128
 for j in range(15):
  extra=[row+((x>>j&1)<<len(piv)) for x,row in zip(E,rows)]
  if len(set(extra))>len(set(rows)):rows=extra;piv.append(j)
 assert len(piv)==7
 address=packed([rows.index(j) for j in range(128)],8);bitcode=' + '.join(f'(((t >>> {p}) % 2) <<< {j})' for j,p in enumerate(piv));tag=f'fun t => ⟨({hex(address)} >>> (8*({bitcode}))) % 128, Nat.mod_lt _ (by decide)⟩';val=[cost(t) for t in E];peaks=[slots([x[0]>>j&1 for x in val]) for j in range(4)];win=[slots([x[1]>>j&1 for x in val]) for j in range(15)];full=f'some {E.index(32767)}' if 32767 in E else 'none';ma='['+','.join(f'({a},{hex(win[a-1]) if a else 0})' for a in marks)+']';pairs='#[\n  '+',\n  '.join('['+','.join('('+str(E[j])+','+str(j)+')' for j in lst)+']' for lst in fam)+']';text=f'''private def slots{k} : Array (List (Nat × Fin 128)) := {pairs}

def row{k} : Kernel.Table 3 where
  bucket := fun e => slots{k}[e]?.getD []
  chart := {{
    family := fun e => (slots{k}[e]?.getD []).map Prod.fst
    tag := {tag}
    full := {full}
    peaks := ⟨{','.join(map(hex,peaks))}⟩
    marks := {ma} }}
'''
 if k in openCharts:
  layouts=json.loads((folder/f'chart-{k}.json').read_text());keys=[len(xs)+16*packed(sorted(xs),15) for xs in layouts];assert len(set(keys))==len(keys),(k,len(set(keys)),len(keys));bins,size,seeds,ids=index(keys);text+=f'\ndef index{k} : LayoutIndex := ⟨{bins}, {size}, {hex(seeds)}, {hex(ids)}⟩\n'
 return text

def main():
 for lo in range(0,len(universe),12):
  pageid=f'{lo//12:02}';ks=universe[lo:lo+12];ls=['import Levine.GraphSpanKernel','', 'namespace Levine.RankThreeLowCharts','open GraphCutSpan','set_option maxRecDepth 65536','']
  for k in ks:ls.extend([row(k),''])
  ls.append('end Levine.RankThreeLowCharts\n');(out/f'Data{pageid}.lean').write_text('\n'.join(ls));print(lo,ks[-1],flush=True)
if __name__=='__main__':main()
