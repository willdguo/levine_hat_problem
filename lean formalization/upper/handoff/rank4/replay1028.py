from pathlib import Path
import sys,re,json
from termanalyze import *
folder=p/'RankFourSigned'/'Chart1028'
ns='Levine.RankFourSigned.Chart1028'
def seq(xs):return '['+', '.join(map(str,xs))+']'
def pack(xs,bits):return sum(int(x)<<(bits*i) for i,x in enumerate(xs))
def key(xs):return len(xs)+16*pack(xs,15)
def index(keys):
 n=len(keys);size=n*2+1;bins=n//3+1
 mod=[2305843009213693951,2305843009213693921,2305843009213693907]
 bk=[[] for _ in range(bins)];seed=[0]*bins;locs=[-1]*size
 for i,k in enumerate(keys):bk[k%mod[0]%bins].append((i,k))
 for b,vs in sorted(enumerate(bk),key=lambda p:-len(p[1])):
  for s in range(65536):
   loc=[((k%mod[1])+s*(1+(k%mod[2])%(size-1)))%size for i,k in vs]
   if len(set(loc))==len(vs) and all(locs[q]<0 for q in loc):
    seed[b]=s
    for q,(i,k) in zip(loc,vs):locs[q]=i
    break
  else:raise ValueError(b)
 return f'⟨{bins}, {size}, {hex(pack(seed,16))}, {hex(pack((max(0,v) for v in locs),16))}⟩'
prices=json.loads((d/'prices1028.json').read_text())['prices'];ms=[int(m,16) for w,grp in prices for m in grp]
ls=[r['stars'] for r in json.loads((d/'links1028.json').read_text())['leaves']]
# Each 15-bit star list is packed with a nonzero terminator, separate from
# the hash key. Equality of decoded masks or lists verifies every lookup.
s=f'''import Levine.RankFourSigned.Chart1028.Chart
import Levine.Quotient.CensusBoolean

namespace {ns}
open GraphCutSpan
set_option maxHeartbeats 0
set_option maxRecDepth 65536
set_option Elab.async false

'''
for label,values,keys,n in [('mask',ms,[key([m]) for m in ms],len(ms)),('leaf',[len(row)+(pack(row,15)<<4) for row in ls],[key(s) for s in ls],len(ls))]:
 for j in range(0,n,64):
  s+=f'private def {label}Page{j//64} : Array Nat := #[\n  '+',\n  '.join(hex(x) for x in values[j:j+64])+']\n'
 s+=f'\nprivate def {label}Pages := #'+seq(label+'Page'+str(j//64) for j in range(0,n,64))+'\n'
 s+=f'private def {label}Index : LayoutIndex := {index(keys)}\n'
 s+=f'private def {label}Code (i : Nat) : Nat := ({label}Pages[i/64]!).getD (i%64) 0\n\n'
s+=f'''def maskId (m : Nat) : Fin {len(ms)} := Fin.ofNat {len(ms)} (maskIndex.find [m])

def knownMask (m : Nat) := maskCode (maskId m).val == m

def recordedMask (i : Fin {len(ms)}) := maskCode i.val

def leafId (s : List Nat) : Fin {len(ls)} := Fin.ofNat {len(ls)} (leafIndex.find s)

def recordedLeaf (i : Fin {len(ls)}) :=
  let q := leafCode i.val
  (List.range (q%16)).map (fun k => (q >>> (4+15*k))%32768)

def knownLeaf (s : List Nat) := recordedLeaf (leafId s) == s

def accepts (m : Nat) (s : List Nat) := knownMask m || knownLeaf s

def table : Kernel.Table 4 := ⟨chart, fun e => (chart.family e).map (fun t => (t, chart.tag t))⟩

theorem table_agrees : table.agrees = true := by kernel_check_true
end {ns}
'''
(folder/'Membership.lean').write_text(s)
f=folder/'Chart.lean';s=f.read_text().replace('import Levine.GraphSpanMachine','import Levine.GraphSpanKernel').replace('ℕ','Nat');f.write_text(s)
f=folder/'MaskPrices.lean';s=f.read_text().replace('import Levine.GraphSpanMachine','import Levine.RankFourSigned.Chart1028.Membership');lo=s.index('private def maskIndex');hi=s.index('theorem paid_sound',lo)
s=s[:lo]+'''private def entry (k : Fin 1014) : PaidMask :=
  ((masks[k.val/32]?).bind (fun part => part[k.val%32]?)).getD masks0[0]

private theorem reads : ∀ i : Fin 1014, (entry i).mask = recordedMask i := by decide +kernel

'''+s[hi:]
s=s.replace('(hit : paid m = true)','(hit : knownMask m = true)').replace('let p := proposal m','let p := entry (maskId m)').replace('have same : p.mask = m := beq_iff_eq.mp hit','have same : p.mask = m := (reads _).trans (beq_iff_eq.mp hit)')
f.write_text(s)
f=folder/'Routes.lean';s=f.read_text().replace('import Levine.GraphSpanMachine','import Levine.RankFourSigned.Chart1028.Membership');lo=s.index('private def proposal');hi=s.index('theorem route_sound',lo)
s=s[:lo]+'''private def moveAt (i : Fin 960) : Move := (moves[i.val/48]!).getD (i.val%48) default

private def routeTest (k : Nat) : Bool :=
  let i := Fin.ofNat 960 k
  let t := moveAt i
  PhysicalWideMoves.test t.turns 4 t.hats (recordedLeaf i) (targetStars t.target)

'''+s[hi:]
parts=[]
for j in range(0,960,12):
 parts.append(f'route{j}')
 frag=f'private theorem route{j} : SpaceCensus.CensusTable.Holds routeTest {j} {j+12} := by\n  apply SpaceCensus.CensusTable.tile (n := 12)\n  kernel_check_true\n\n'
 s=s.replace('theorem route_sound',frag+'theorem route_sound')
def join(ls):
 if len(ls)==1:return ls[0]
 k=len(ls)//2;return f'(SpaceCensus.CensusTable.join {join(ls[:k])} {join(ls[k:])})'
s=s.replace('theorem route_sound','private theorem routes : SpaceCensus.CensusTable.Holds routeTest 0 960 :=\n  '+join(parts)+'\n\ntheorem route_sound')
s=s.replace('(pass : routed s = true)','(pass : knownLeaf s = true)').replace('let t := move s\n  have moved : LowUnsigned.Transport s (targetStars t.target) := PhysicalWideMoves.transport pass','''let id := leafId s
  let t := moveAt id
  have certified := routes id.val (Nat.zero_le _) id.isLt
  have rep : Fin.ofNat 960 id.val = id := Fin.ext (Nat.mod_eq_of_lt id.isLt)
  unfold routeTest at certified
  rw [rep] at certified
  have exactLeaf : recordedLeaf id = s := beq_iff_eq.mp pass
  have moved : LowUnsigned.Transport s (targetStars t.target) :=
    exactLeaf ▸ PhysicalWideMoves.transport certified''')
f.write_text(s)
# Store both the edge and its chart address in each search bucket. Their
# pointwise equality to the separately defined family and tag is checked.
basis = [1, 10, 80, 640]
def chart_word(address):
    q = 0
    for j, b in enumerate(basis):
        if (address >> (4 + j)) & 1:
            q ^= b
    pivots = int(qs[address & 15])
    positions = [v for v in range(1, 16) if v & (v-1)]
    return pivots ^ sum(((q >> j) & 1) << (v-1) for j, v in enumerate(positions))
words = [chart_word(x) for x in range(256)]
buckets = ['[' + ', '.join(f'({w}, {x})' for x, w in enumerate(words) if w and (w & -w) == 1 << e) + ']'
           for e in range(15)]
f = folder / 'Membership.lean'
s = f.read_text().replace(
    'def table : Kernel.Table 4 := ⟨chart, fun e => (chart.family e).map (fun t => (t, chart.tag t))⟩',
    'private def buckets : Array (List (Nat × Fin 256)) := #[\n  ' + ',\n  '.join(buckets) + ']\n\n'
    + 'def table : Kernel.Table 4 := ⟨chart, fun e => buckets[e]!⟩')
f.write_text(s)
