import Levine.RankSevenData.CoreSwitch

/-! An exterior price assigns a nonnegative weight to each of the fifteen
formal labels. The corresponding weight of a signed edge is the sum over
the exteriors containing it. The marked crossing penalty remains valid
edge by edge for every choice of exterior weights. -/

namespace Levine.RankSeven.WeightedCore

open Anchor CutSpace FiniteGame QuotientBridge GradientMask WeightedCuts SpaceCensus Finset
open scoped BigOperators Classical
open private align from Levine.RankSevenCoreScore
open private add_label switched_label from Levine.RankSevenData.CoreSwitch

def count (w : Point→ℕ) (m : ℕ) : ℤ := ∑ v,edgeWeight w v*indicator (cutBits m v)

def term (w : Point→ℕ) (cut marked first : ℕ) (t b : Fin 16) : ℤ :=
  let support:=cut &&& Quotient.simplexMask t.val
  count w support - 2*count w (support &&& marked &&& (first ^^^ Quotient.simplexMask b.val))

theorem bound {n : ℕ} (d : Levine.Catalogue.Diagram n) (w : Point→ℕ) (x : Word n)
    (a b shift : Four) (rev : Bool) (cut marked ref : ℕ) (hc : cutBits cut=active d.first d.second x)
    (hf : ∀ v : Point,cutBits cut v=true → cutBits marked v=true →
      x (d.first v)=(cutBits ref v ^^ member shift v ^^ rev)) :
    hitsAt w d.first d.second x a-hitsAt w d.first d.second x b ≤
      term w cut marked ref (Ambient.fourCode (a+b)) (Ambient.fourCode (CoreScore.switched b shift (a+b) rev)) := by
  change (∑ v,_) - (∑ v,_) ≤ (∑ v,_) - 2*(∑ v,_)
  rw [←sum_sub_distrib,Finset.mul_sum,←sum_sub_distrib]
  apply sum_le_sum
  intro v _
  rw [←mul_sub,mul_left_comm,←mul_sub]
  apply mul_le_mul_of_nonneg_left
  · have andBits (m k : ℕ) : cutBits (m &&& k) v=(cutBits m v && cutBits k v) := Nat.testBit_and ..
    have xorBits (m k : ℕ) : cutBits (m ^^^ k) v=(cutBits m v ^^ cutBits k v) := Nat.testBit_xor ..
    simp only [andBits,xorBits,align,switched_label,add_label,hc,active]
    apply (by decide : ∀ p q a b m n s r : Bool,
      ((p != q)=true → m=true → p=(n ^^ s ^^ r)) →
      positiveHit p q a-positiveHit p q b ≤ indicator ((p != q) && (a ^^ b)) -
        2*indicator ((p != q) && (a ^^ b) && m && (n ^^ (b ^^ s ^^ (r && (a ^^ b)))))) _ _ _ _ _ _ _ _
    simpa only [hc,active] using hf v
  · exact sum_nonneg fun t _=>by split <;> positivity

end Levine.RankSeven.WeightedCore
