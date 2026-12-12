import Levine.RankSevenFour.Model
import Levine.GraphSpanPrices

/-! The usual charge works on most words. Only test the restriction to the
nine edges when the uncorrected intersection is too large. -/
namespace Levine.RankSeven.Fourth

open Anchor CutSpace FiniteGame Quotient QuotientBridge SignedCorePrice
open PhysicalCutMasks GradientMask GraphCutSpan
open private pop_eq_sum from Levine.QuotientCoding
open scoped BigOperators

private theorem pop_eq (m : ℕ) : pop 2 (m % 2^15) = pop15 m := by
  apply Nat.cast_injective (R:=ℤ)
  rw [pop_fin,show 8*2 = 15+1 by rfl,Fin.sum_univ_castSucc,pop15,pop_eq_sum,
    Nat.cast_add,Nat.cast_sum,Fin.val_last,bit,Nat.testBit_mod_two_pow]
  simp only [lt_self_iff_false,decide_false,Bool.false_and, Bool.false_eq_true, if_false,
    Nat.cast_zero,add_zero]
  apply Finset.sum_congr rfl
  intro j _
  rw [bit,Fin.coe_castSucc,Nat.testBit_mod_two_pow,decide_eq_true j.isLt,Bool.true_and]
  cases m.testBit j.val <;> simp [indicator]

private def quick (j : Fin 7) (m v : ℕ) (t : Fin 16) : Bool :=
  let n := pop 2 ((m &&& simplexMask t.val) % 2^15)
  decide (n ≤ v) || (decide (n ≤ v+2) && Penalty slot (price j) (cutBits m) (pointOfNat t.val))

private theorem quick_eq (j : Fin 7) (x : GraphicMinor.Codes.Code 11) (t : Fin 16) :
    quick j (field (r:=7) 4 x) (amount j x.val) t = compare j x t := by
  have test (n v : ℕ) (f : Bool) :
      (decide (n ≤ v) || (decide (n ≤ v+2) && f)) = decide (n ≤ v + if f then 2 else 0) := by
    cases f <;> simp
    omega
  simp only [quick,pop_eq,test,compare]

private theorem force {α : Type} (m : ℕ) (f : ℕ → α) : Kernel.withNat m f = f m := by
  cases m <;> rfl

def fastCharge (j : Fin 7) (start count : ℕ) :=
  (List.range count).all fun i =>
    let x := GraphicMinor.Codes.fromNat 11 (start+i)
    Kernel.withNat (field (r:=7) 4 x) fun m =>
      Kernel.withNat (amount j x.val) fun v => (List.finRange 16).all (quick j m v)

theorem fastCharge_eq (j : Fin 7) (start count : ℕ) :
    fastCharge j start count = accurate j start count := by
  simp only [fastCharge,force,accurate]
  apply congrArg (List.all (List.range count))
  funext i
  exact congrArg (List.all (List.finRange 16)) (funext (quick_eq j _))

theorem all_of_fast (j : Fin 7) (hs : ∀ n : Fin 16, fastCharge j (128*n.val) 128 = true) :
    Accurate j := by
  apply all_of_accurate
  intro n
  rw [← fastCharge_eq]
  exact hs n

end Levine.RankSeven.Fourth
