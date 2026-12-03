import Levine.RankSevenCoreScore
import Levine.LowSignedMachine

/-! A formal character can be added to the orientation of every marked
edge. Reversing all marked edges is also allowed. On a crossing tested by
`t`, addition of `t` interchanges the two possible values of the sign. -/

namespace Levine.RankSeven.CoreScore

open Anchor CutSpace FiniteGame Quotient QuotientBridge GradientMask WeightedCuts SpaceCensus Finset
open scoped BigOperators Classical
open private align pop_sum from Levine.RankSevenCoreScore

theorem word_bits {n : ℕ} (f : Fin n→Bool) (j : Fin n) : (LowSigned.bits f).testBit j.val=f j := by
  have eq : LowSigned.bits f=encode (fun t=>if f t then (1:Bit) else 0) := by
    simp only [LowSigned.bits,encode,List.sum_ofFn]
    apply sum_congr rfl
    intro u _
    by_cases h:f u=true <;> simp [h]
  rw [eq,encode_testBit]
  cases f j <;> decide

def switched (b shift t : Four) (rev : Bool) : Four := if rev then b+shift+t else b+shift

private theorem add_label (a b : Four) (v : Point) : member (a+b) v=(member a v ^^ member b v) := by
  rw [member,QuotientBridge.dot_add]
  exact (by decide : ∀ p q : Bit,decide (p+q≠0)=(decide (p≠0) ^^ decide (q≠0))) _ _

private theorem switched_label (b shift t : Four) (rev : Bool) (v : Point) :
    member (switched b shift t rev) v=((member b v ^^ member shift v) ^^ (rev && member t v)) := by
  cases rev <;> simp [switched,add_label]

theorem switched_bound {n : ℕ} (d : Levine.Catalogue.Diagram n) (x : Word n) (a b shift : Four)
    (rev : Bool) (cut marked ref : ℕ) (hc : cutBits cut=active d.first d.second x)
    (hf : ∀ v : Point,cutBits cut v=true → cutBits marked v=true →
      x (d.first v)=(cutBits ref v ^^ member shift v ^^ rev)) :
    hitsAt (fun _=>1) d.first d.second x a-hitsAt (fun _=>1) d.first d.second x b ≤
      8*signedTerm cut marked ref (Ambient.fourCode (a+b)) (Ambient.fourCode (switched b shift (a+b) rev)) := by
  let first := LowSigned.bits (fun j : Fin 15=>x (d.first (numbered j)))
  have fst (v : Point) : cutBits first v=x (d.first v) := by
    simp only [cutBits,first,word_bits,numbered.apply_symm_apply]
  apply (signed_bound d x a b cut marked first hc (fun v _=>fst v)).trans_eq
  apply congrArg (8*·)
  dsimp only [signedTerm]
  apply congrArg (fun v:ℤ=>(pop15 (cut &&& simplexMask (Ambient.fourCode (a+b)).val):ℤ)-2*v)
  rw [pop_sum,pop_sum]
  apply sum_congr rfl
  intro v _
  apply congrArg indicator
  have andBits (m k : ℕ) : cutBits (m &&& k) v=(cutBits m v && cutBits k v) := Nat.testBit_and ..
  have xorBits (m k : ℕ) : cutBits (m ^^^ k) v=(cutBits m v ^^ cutBits k v) := Nat.testBit_xor ..
  simp only [andBits,xorBits,fst,align,switched_label]
  exact (by decide : ∀ c h m p n s z r : Bool,(c=true → m=true → p=(n ^^ s ^^ r)) →
    (c && h && m && (p ^^ z))=(c && h && m && (n ^^ (z ^^ s ^^ (r && h))))) _ _ _ _ _ _ _ _ (hf v)

end Levine.RankSeven.CoreScore
