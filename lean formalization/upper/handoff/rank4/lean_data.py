from termanalyze import *
import re
out=p/'RankFourSigned';out.mkdir(exist_ok=True)
settings='set_option maxHeartbeats 0\nset_option maxRecDepth 65536\nset_option exponentiation.threshold 32768\nset_option Elab.async false\n'
rows=json.loads((d/'targetprices.json').read_text())
def nums(xs): return '['+', '.join(str(int(x)) for x in xs)+']'
def packed(xs,n):return sum(int(x)<<(n*i) for i,x in enumerate(xs))
def bitsplanes(ys):
 return '['+', '.join(hex(int.from_bytes(np.packbits((ys>>k)&1,bitorder='little').tobytes(),'little')) for k in range(int(max(ys)).bit_length()))+']'
cuts=sorted({int(c) for r in rows for c in local(r['stars'])[2]})
old={}
for f in sorted((p/'LowSignedSheets').glob('Part*.lean')):
 vals=list(map(int,re.findall(r'entry(\d+)',f.read_text().split(' := #[')[-1])))
 old.update((c,256*int(f.stem[4:])+i) for i,c in enumerate(vals))
new=sorted(set(cuts)-set(old));ids=old|{c:2048+i for i,c in enumerate(new)}
def emit(name,s):(out/f'{name}.lean').write_text(s)
cutblocks=[]
for j in range(0,len(new),64):
 no=f'{j//64:02d}';part=new[j:j+64];cutblocks.append(no)
 s='import Levine.LowSignedBracketMachine\nimport Levine.Quotient.CensusBoolean\n\nnamespace Levine.RankFourSigned.Cuts\nopen LowSigned.Sheets\n'+settings+'\n'
 for c in part:
  lo,hi,ran=width(c)
  s+=f'private def c{c} : Bracket :=\n  ⟨{c}, {bitsplanes(lo)}, {bitsplanes(hi)}, {bitsplanes(ran)}, by kernel_check_true⟩\n\n'
 s+=f'def part{no} : Array Bracket := #[\n  '+', '.join('c'+str(c) for c in part)+']\n\nend Levine.RankFourSigned.Cuts\n'
 emit('Cuts'+no,s)
s='import Levine.LowSignedProfiles\n'+''.join(f'import Levine.RankFourSigned.Cuts{k}\n' for k in cutblocks)+'\nnamespace Levine.RankFourSigned\nopen LowSigned\n\n'
s+='private def cuts : Array (Array Sheets.Bracket) := #['+', '.join('Cuts.part'+k for k in cutblocks)+']\n\n'
s+='''def bank (i : Nat) : Profile :=
  if i < 2048 then profile i else
    let n := i - 2048
    let result := do
      let page ← cuts[n/64]?
      page[n%64]?
    (result.map Sheets.Bracket.profile).getD (profile 0)

end Levine.RankFourSigned
'''
emit('Bank',s)
allw=[]
def prices_for(r):
 ans={int(z):tuple(int(x) for x in weights[k]) for z,k in r['prices'].items()}
 ans.update({int(z):tuple(w) for z,w in r.get('extra',{}).items()})
 return ans
for r in rows:
 for w in prices_for(r).values():
  if w not in allw:allw.append(w)
s='import Levine.LowSignedMatrixProfile\nimport Levine.Quotient.CensusBoolean\n\nnamespace Levine.RankFourSigned\nopen LowSigned\n'+settings+'\n'
for i,w in enumerate(allw):
 e=np.array(w)@M
 s+=f'private def price{i} : MatrixProfile :=\n  ⟨⟨{hex(packed(w,32))}, {hex(packed(e,32))}⟩, by kernel_check_true⟩\n\n'
s+='def prices : Nat → MatrixProfile\n'+''.join(f'  | {i} => price{i}\n' for i in range(len(allw)-1))+f'  | _ => price{len(allw)-1}\n\nend Levine.RankFourSigned\n'
emit('Prices',s)
rblocks=[]; names={};target2name={}
for j in range(0,len(rows),8):
 no=f'{j//8:02d}';rblocks.append(no);rr=rows[j:j+8];sn=[]
 s='import Levine.SignedStarTerminal\nimport Levine.RankFourSigned.Bank\nimport Levine.RankFourSigned.Prices\n\nnamespace Levine.RankFourSigned\nopen SignedStarTerminal\n'+settings+'\n'
 for r in rr:
  tgts={int(z):k for z,k in r['targets'].items()}
  first=min(tgts.values());sn.append(first)
  target2name.update({i:first for i in tgts.values()})
  ss=r['stars'];a,b,cut,neg=local(ss)
  pr=', '.join(f'({z}, {allw.index(w)})' for z,w in sorted(prices_for(r).items()))
  tt=', '.join(f'({z}, {k})' for z,k in sorted(tgts.items()))
  s+=f'private def data{first} : Data :=\n  ⟨⟨{first}, {nums(ss)}, ⟨{len(ss)-1}, {hex(packed(a,4))}, {hex(packed(b,4))}⟩,\n    #{nums(ids[int(c)] for c in cut)}, [{pr}], {nums(sorted(tgts))}⟩, [{tt}]⟩\n\n'
  s+=f'def terminal{first} : Certificate bank prices := ⟨data{first}, by kernel_check_true⟩\n\n'
 s+='end Levine.RankFourSigned\n'
 if no in {'08'}:
  s = s.replace('import Levine.SignedStarTerminal', 'import Levine.SignedStarPairs')
  s = s.replace(', by kernel_check_true⟩', ', Data.checked (by kernel_check_true)⟩')
 emit('Terminals'+no,s)
s='import Levine.PhysicalWideMoves\n'+''.join(f'import Levine.RankFourSigned.Terminals{k}\n' for k in rblocks)+'\nnamespace Levine.RankFourSigned\nopen Anchor CutSpace FiniteGame GraphRelabel GraphRankOne SignedStarTerminal\n'+settings+'\n'
s+='private def terminalTable : Array (Certificate bank prices) := #[\n  '+',\n  '.join(', '.join(f'terminal{target2name[i]}' for i in range(k,min(334,k+8))) for k in range(166,334,8))+']\n\n'
s+='''private def canonical (i : ℕ) := (terminalTable[i - 166]?).getD terminal166

private def orbitTest (q : ℕ) : Bool :=
  let r := 1193 + q
  let k := RawPhysical.targetIndex r
  let m := RawPhysical.move r
  decide (166 ≤ k ∧ k < 334) && decide (RawPhysical.source r).stars.Nodup &&
    PhysicalWideMoves.test m.turns 4 m.hats (RawPhysical.source r).stars (canonical k).val.row.stars

'''
for i in range(0,273,16):
 s+=f'private theorem orbit{i} : SpaceCensus.CensusTable.Holds orbitTest {i} {min(273,i+16)} := by\n  apply SpaceCensus.CensusTable.tile (n := {min(16,273-i)})\n  kernel_check_true\n\n'
def join(ls):
 if len(ls)==1:return ls[0]
 k=len(ls)//2;return f'(SpaceCensus.CensusTable.join {join(ls[:k])} {join(ls[k:])})'
s+='private theorem orbits : SpaceCensus.CensusTable.Holds orbitTest 0 273 :=\n  '+join([f'orbit{i}' for i in range(0,273,16)])+'\n\n'
s+='''/-- Every orientation of any physical graph carrying one of the 266 raw
unsigned layouts from ranks-four records 1193 through 1465 is covered. -/
theorem listed (q : Fin 273) {n : ℕ} {i j : Point → Fin n} {s : List ℕ}
    (pattern : LowStarChart.Pattern i j s)
    (contains : ∀ t ∈ (RawPhysical.source (1193 + q.val)).stars, t ∈ s)
    (f : Word n → Four →ₗ[Bit] Bit) (high : High i j f) : VisibleCensus.Listed i j := by
  obtain ⟨previous, moved⟩ := Bool.and_eq_true_iff.mp (orbits q.val (Nat.zero_le _) q.isLt)
  have distinct := of_decide_eq_true (Bool.and_eq_true_iff.mp previous).2
  exact SignedStarTerminal.listed_of_members (canonical (RawPhysical.targetIndex (1193 + q.val)))
    distinct (PhysicalWideMoves.transport moved) pattern contains f high

end Levine.RankFourSigned
'''
emit('PositiveLayouts',s)
print('rows cuts reused new prices',len(rows),len(cuts),len(cuts)-len(new),len(new),len(allw));(d/'cutids.json').write_text(json.dumps(ids))
