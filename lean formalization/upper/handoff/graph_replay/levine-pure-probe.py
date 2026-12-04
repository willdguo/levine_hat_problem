import runpy, sys
from pathlib import Path
X=runpy.run_path('/private/tmp/levine-rank3-input.py');globals().update((k,v) for k,v in X.items() if not k.startswith('_'))
k=int(sys.argv[1]);B,E,F,st=chart(k);tidx=int(sys.argv[2]) if len(sys.argv)>2 else -1
v=Path('lean formalization/upper/Levine/GraphSpanPrices.lean').read_text().split('private def byte')[1].split('private def bitCount')[0].strip();D=[('('+str(E[j])+','+str(j)+')') for j in range(128)];fams='#[ '+',\n'.join('['+','.join(D[j] for j in bucket)+']' for bucket in F)+' ]';ps=[cost(e) for e in E];planes=[slots([x[0]>>j&1 for x in ps]) for j in range(4)];win=[slots([x[1]>>j&1 for x in ps]) for j in range(15)];listed=sorted(set(st.values())-{-2,-1,16});assert 16 not in st.values();marks='['+','.join('('+str(a)+','+hex(win[a-1] if a else 0)+')' for a in listed)+']';half='#[ '+','.join(hex(((1<<128)-1)//((1<<(1<<j))+1)) for j in range(7))+' ]';text='''import Lean.Elab.Tactic
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false
namespace P
private def withNat {α : Type} (n : Nat) (f : Nat → α) : α := match n with | 0 => f 0 | i+1 => f (i+1)
private def byte BYTE
private def pop : Nat → Nat → Nat
| 0, _ => 0
| n+1, x => byte x + pop n (x >>> 8)
private def masks : Array Nat := HALF
private def swap (a m : Nat) := let z := 2^a; let lo := masks[a]!; ((m &&& lo) <<< z) ||| ((m >>> z) &&& lo)
private def shift (n : Nat) : Nat → Nat → Nat
| 0,m => m
| d+1,m => let b := n.testBit d; if b then withNat (swap d m) (shift n d) else shift n d m
private def fam : Array (List (Nat × Nat)) := FAM
private def approve (m : Nat) :=
  !(List.range 8).all (fun q => (m >>> (16*q)) % 65536 != 0) ||
  let c := pop 16 m
  let w := (pop 16 (m &&& P0)) + 2 * pop 16 (m &&& P1) + 4 * pop 16 (m &&& P2) + 8 * pop 16 (m &&& P3)
  MARK.any (fun (a,e) => decide (5*(w+pop 16 (m &&& e)) ≤ (if a==0 then 30 else 32)*c))
private def visit : Nat → Nat → Nat → Nat → Nat → Nat → Bool
| 0, _, _, _, _, m => approve m
| d+1, once, closed, last, lower, m =>
  if closed == 32767 then approve m else
  let v := ((closed+1) &&& (32767 ^^^ closed)).log2
  (fam[v]!).all (fun (t,i) => if (t &&& closed) == 0 && (v != last || decide (lower ≤ t)) then
    withNat (once ^^^ t) fun o => withNat (closed ||| (once &&& t)) fun c =>
     withNat (m ||| shift i 7 m) fun x => visit d o c v t x
    else true)
open Lean Elab Tactic Meta
elab "kernel_check_true" : tactic => do
  let goal ← getMainGoal
  goal.assign (← mkEqRefl (mkConst ``Bool.true))
  replaceMainGoal []
'''.replace('BYTE',v.replace('ℕ','Nat')).replace('HALF',half).replace('FAM',fams).replace('MARK',f'({marks} : List (Nat × Nat))')
for j in range(4):text=text.replace('P'+str(j),hex(planes[j]));
if tidx>=0:
 idx=F[0][tidx];t=E[idx];sig=f'visit 29 {t} 0 0 {t} {1+(1<<idx)}'
else:sig='visit 30 0 0 15 0 1'
text+=f'\ntheorem paid : {sig} = true := by kernel_check_true\nend P\n';Path(f'/private/tmp/levine-pure-pilot{k}-{tidx}.lean').write_text(text)
