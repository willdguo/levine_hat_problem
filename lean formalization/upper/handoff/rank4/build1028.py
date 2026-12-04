from termanalyze import *
import re
folder=p/'RankFourSigned'/'Chart1028';folder.mkdir(exist_ok=True)
ns='Levine.RankFourSigned.Chart1028'
settings='set_option maxHeartbeats 0\nset_option maxRecDepth 65536\nset_option exponentiation.threshold 32768\nset_option Elab.async false\n'
def file(name,imports,body):
 s=''.join('import '+imp+'\n' for imp in imports)+f'\nnamespace {ns}\n'+settings+'\n'+body+f'\nend {ns}\n'
 (folder/(name+'.lean')).write_text(s)
def seq(xs):return '['+', '.join(map(str,xs))+']'
def pack(xs,bits):return sum(int(x)<<(bits*i) for i,x in enumerate(xs))
def plane(values):return '['+', '.join(hex(int.from_bytes(np.packbits((values>>b)&1,bitorder='little').tobytes(),'little')) for b in range(int(max(values)).bit_length()))+']'
def key(ss):return len(ss)+16*pack(ss,15)
def perfect(keys):
 n=len(keys);size=n*2+1;bins=n//3+1
 modulo=[2305843009213693951,2305843009213693921,2305843009213693907]
 bk=[[] for _ in range(bins)];seeds=[0]*bins;locations=[-1]*size
 for i,k in enumerate(keys):bk[(k%modulo[0])%bins].append((i,k))
 for b,vs in sorted(enumerate(bk),key=lambda p:-len(p[1])):
  for seed in range(65536):
   loc=[((k%modulo[1])+seed*(1+(k%modulo[2])%(size-1)))%size for i,k in vs]
   if len(set(loc))==len(vs) and all(locations[q]<0 for q in loc):
    seeds[b]=seed
    for q,(i,k) in zip(loc,vs):locations[q]=i
    break
  else:raise ValueError(b)
 return f'⟨{bins}, {size}, {hex(pack(seeds,16))}, {hex(pack((max(x,0) for x in locations),16))}⟩'
starrows=json.loads((d/'nonterminal1028.json').read_text());cid={int(c):v for c,v in json.loads((d/'cutids.json').read_text()).items()}
new=sorted({int(c) for row in starrows for c in local(row['stars'])[2]}-set(cid))
s='open LowSigned.Sheets\n\n'
for c in new:
 low,high,spread=width(c)
 s+=f'private def c{c} : Bracket :=\n  ⟨{c}, {plane(low)}, {plane(high)}, {plane(spread)}, by kernel_check_true⟩\n\n'
s+='private def extra : Array Bracket := #'+seq('c'+str(c) for c in new)+'\n\n'
s+='''def profiles (i : ℕ) : LowSigned.Profile :=
  if i < 8192 then RankFourSigned.bank i else
    (extra[i-8192]?.map Bracket.profile).getD (RankFourSigned.bank 0)
'''
file('Profiles',['Levine.RankFourSigned.Bank'],s);cid.update({c:8192+i for i,c in enumerate(new)})
s='open SignedStarTerminal\n\n'
for i,row in enumerate(starrows):
 ss=row['stars'];a,b,cut,_=local(ss)
 s+=f'private def row{i} : Data :=\n  ⟨⟨{i}, {seq(ss)}, ⟨{len(ss)-1}, {hex(pack(a,4))}, {hex(pack(b,4))}⟩,\n    #{seq(cid[int(c)] for c in cut)}, [], []⟩, []⟩\n'
 s+=f'private def certificate{i} : Certificate profiles RankFourSigned.prices :=\n  ⟨row{i}, by kernel_check_true⟩\n\n'
s+='private def localTargets : Array (Certificate profiles RankFourSigned.prices) := #'+seq(f'certificate{i}' for i in range(len(starrows)))+'\n\n'
s+='''def localCertificate (i : ℕ) := (localTargets[i]?).getD certificate0
'''
file('Negatives',['Levine.SignedStarTerminal','Levine.RankFourSigned.Chart1028.Profiles','Levine.RankFourSigned.Prices'],s)
src=Path(p/'RankFourSigned/PositiveLayouts.lean');src.write_text(src.read_text().replace('private def canonical (i : ℕ)','def canonical (i : ℕ)').replace('ranks-four records','rank-four records'))
links=json.loads((d/'links1028.json').read_text())['leaves'];s='open Anchor CutSpace FiniteGame GraphRankOne GraphRelabel\n\n'
s+='''structure Move where
  target : ℕ
  turns : List (Fin 4)
  hats : ℕ
  deriving Inhabited

private def targetStars (i : ℕ) :=
  if i < 166 then (localCertificate i).val.row.stars
  else (RankFourSigned.canonical i).val.row.stars

'''
moves=[(max(v['k'],-1-v['k']),v['turns'],pack(v['names'],4)) for v in links]
for k in range(0,len(moves),48):
 s+=f'private def moves{k//48} : Array Move := #[\n  '+',\n  '.join(f'⟨{i}, {seq(w)}, {hex(names)}⟩' for i,w,names in moves[k:k+48])+']\n\n'
s+='private def moves := #'+seq('moves'+str(i//48) for i in range(0,len(moves),48))+'\n\n'
s+='private def proposal : GraphCutSpan.LayoutIndex := '+perfect([key(v['stars']) for v in links])+'\n\n'
s+='''private def move (s : List ℕ) : Move :=
  let k := proposal.find s
  (moves[k/48]!).getD (k%48) default

def routed (s : List ℕ) : Bool :=
  let t := move s
  PhysicalWideMoves.test t.turns 4 t.hats s (targetStars t.target)

theorem route_sound {s : List ℕ} (pass : routed s = true) {n : ℕ} {i j : Point → Fin n}
    (pattern : LowStarChart.Pattern i j s) (f : Word n → Four →ₗ[Bit] Bit)
    (high : High i j f) : VisibleCensus.Listed i j := by
  let t := move s
  have moved : LowUnsigned.Transport s (targetStars t.target) := PhysicalWideMoves.transport pass
  unfold targetStars at moved
  split at moved
  · exact SignedStarTerminal.listed (localCertificate t.target) moved pattern.carries f high
  · exact SignedStarTerminal.listed (RankFourSigned.canonical t.target) moved pattern.carries f high
'''
file('Routes',['Levine.GraphSpanMachine','Levine.RankFourSigned.Chart1028.Negatives','Levine.RankFourSigned.PositiveLayouts'],s)
priceInfo=json.loads((d/'prices1028.json').read_text())
B=list(map(int,(d/'quotients.data').read_text().splitlines()[1028].split()[2:]))
def section(x):return sum((x>>j&1)<<(v-1) for j,v in enumerate(v for v in range(1,16) if v&(v-1)))
def span(B):
 ss=[0]
 for v in B:ss+=[w^v for w in ss]
 return ss
E=[section(x)^int(v) for x in span(B) for v in qs]
bucketmatrix=bits(np.array(E)[:,None]&qs,15)@M.T
s='''open Anchor CutSpace FiniteGame GraphRelabel QuotientBridge SpaceCensus PhysicalCutMasks

private abbrev columns := ChartPackedColumns.columns 4 1028

private theorem valid_at (price : Exterior.Certificate)
    (base : price.valid (r := 4) 0 columns = true) (m : ℕ)
    (gain : 0 ≤ price.gain (r := 4) m) : price.valid (r := 4) m columns = true :=
  Bool.and_eq_true_iff.mpr ⟨(Bool.and_eq_true_iff.mp base).1, decide_eq_true gain⟩

private structure PaidMask where
  mask : ℕ
  price : Exterior.Certificate
  checked : price.valid (r := 4) mask columns = true

'''
ms=[]
for i,(w,hexes) in enumerate(priceInfo['prices']):
 tops=(bucketmatrix@w).max(1)
 s+=f'private def price{i} : Exterior.Certificate := ⟨{hex(pack(w,16))}, {hex(pack(tops,32))}⟩\n\n'
 s+=f'private theorem valid{i} : price{i}.valid (r := 4) 0 columns = true := by kernel_check_true\n\n'
 for h in hexes:ms.append((int(h,16),i))
for k in range(0,len(ms),32):
 s+=f'private def masks{k//32} : Array PaidMask := #[\n  '+',\n  '.join(f'⟨{hex(m)}, price{i}, valid_at price{i} valid{i} _ (by decide +kernel)⟩' for m,i in ms[k:k+32])+']\n\n'
s+='private def masks := #'+seq('masks'+str(k//32) for k in range(0,len(ms),32))+'\n\n'
s+='private def maskIndex : GraphCutSpan.LayoutIndex := '+perfect([key([m]) for m,i in ms])+'\n\n'
s+='''private def proposal (m : ℕ) : PaidMask :=
  let k := maskIndex.find [m]
  ((masks[k/32]?).bind (fun part => part[k%32]?)).getD masks0[0]

def paid (m : ℕ) := (proposal m).mask == m

theorem paid_sound {m n : ℕ} {i j : Point → Fin n} (hit : paid m = true)
    (image : LinearMap.range (projected i j) = decode (Archive.basis 4 1028))
    (rep : Represents 4 1028 m i j)
    (rank : Module.finrank Bit (decode (Archive.basis 4 1028)) = 4)
    (f : Word n → Four →ₗ[Bit] Bit) : ¬High i j f := by
  let p := proposal m
  have same : p.mask = m := beq_iff_eq.mp hit
  have valid : p.price.valid (r := 4) m columns = true := same ▸ p.checked
  exact p.price.rejects rep image rank (field 1028) (field_read 1028)
    columns (ChartPackedColumns.columns_read 4 1028) valid f
'''
file('MaskPrices',['Levine.GraphSpanMachine','Levine.PhysicalExteriorCertificates','Levine.ChartEdgeColumns','Levine.Quotient.CensusBoolean'],s)
s='open GraphCutSpan\n\n'
s+='private def families : Array (List ℕ) := #[\n  '+',\n  '.join(seq([w for w in E if w and (w&-w)==1<<e]) for e in range(15))+']\n\n'
tags=[0]*32768
for ix,w in enumerate(E):tags[w]=ix
s+='private def tagData : Array ℕ := #'+seq(hex(pack(tags[k:k+128],8)) for k in range(0,len(tags),128))+'\n\n'
peak=pop[np.array(E)[:,None]&qs].max(1);mark=[]
for z in E:
 vals=[int(z&val) for val in qs];best=max(int(v).bit_count() for v in vals);cover=0
 for v in vals:
  if int(v).bit_count()==best:cover|=v
 mark.append(cover)
s+='def chart : Chart 4 where\n  family e := families[e]!\n  tag t := ⟨(tagData[t / 128]! >>> (8 * (t % 128))) % 256, Nat.mod_lt _ (by decide)⟩\n'
s+='  full := '+(f'some {E.index(32767)}' if 32767 in E else 'none')+'\n'
s+='  peaks := ⟨'+', '.join(hex(pack((int(v)>>k&1 for v in peak),1)) for k in range(4))+'⟩\n'
s+='  marks := [(0, 0), '+', '.join(f'({i+1}, {hex(pack((v>>i&1 for v in mark),1))})' for i in range(15))+']\n'
file('Chart',['Levine.GraphSpanMachine'],s)
print('files:',len(list(folder.glob('*.lean'))),'negative orbits',len(starrows),'masks',len(ms),'links',len(links))
