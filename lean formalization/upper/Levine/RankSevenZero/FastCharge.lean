import Levine.RankSevenZero.Model
import Levine.GraphSpanKernel

/-! Split the weighted intersection into two disjoint bytes. Evaluating
each byte before looking up its cost allows reuse across many cuts. -/
namespace Levine.RankSeven.Zero
open Anchor CutSpace FiniteGame Quotient QuotientBridge SignedCorePrice
open PhysicalCutMasks GradientMask GraphCutSpan
open scoped BigOperators

private theorem force {α : Type} (m : ℕ) (f : ℕ → α) : Kernel.withNat m f = f m := by
  cases m <;> rfl

private def byByte (j : Fin 7) (m : ℕ) :=
  Kernel.withNat (m % 256) (cost j) +
    Kernel.withNat ((m >>> 8) <<< 8) (cost j)

private theorem byByte_eq (j : Fin 7) (m : ℕ) : byByte j m = cost j m := by
  rw [byByte,force,force,cost,cost,cost,← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro v _
  rw [show (256:ℕ) = 2^8 by rfl, Nat.testBit_mod_two_pow,Nat.testBit_shiftLeft,
    Nat.testBit_shiftRight]
  by_cases h : v.val < 8
  · simp [h,Nat.not_le.mpr h]
  · have g := Nat.le_of_not_lt h
    simp [h,g,Nat.add_sub_of_le g]

private def quick (j : Fin 7) (m v : ℕ) (t : Fin 16) : Bool :=
  let n := byByte j (m &&& simplexMask t.val)
  decide (n ≤ v) || missing j (cutBits m) ||
    (decide (n ≤ v+2*scale j) && Penalty slot (price j) (cutBits m) (pointOfNat t.val))

private theorem quick_eq (j : Fin 7) (x : GraphicMinor.Codes.Code 11) (t : Fin 16) :
    quick j (field (r:=7) 0 x) (amount j x.val) t = compare j x t := by
  have test (n v u : ℕ) (f g : Bool) :
      (decide (n ≤ v) || f || (decide (n ≤ v+2*u) && g)) =
        (f || decide (n ≤ v + if g then 2*u else 0)) := by
    cases f <;> cases g <;> simp <;> omega
  simp only [quick,byByte_eq,test,compare]

def fastCharge (j : Fin 7) (start count : ℕ) :=
  (List.range count).all fun i =>
    let x := GraphicMinor.Codes.fromNat 11 (start+i)
    Kernel.withNat (field (r:=7) 0 x) fun m =>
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

end Levine.RankSeven.Zero
