import Levine.LocalDoublePackedMinor
import Levine.ChartFieldCached

/-! Compute the representative of each quotient class once for its
sixteen lifts. Reuse this field in the numerical prices, the systematic
minor tests, and the column masks. -/
namespace Levine.LocalDoubleCut.Fast

open PhysicalCutMasks PhysicalMinorReceipt LocalStarPrice
open private largest from Levine.LocalDoubleMinors
open private conflicts from Levine.PhysicalMinorRoster
open private unitsFirst simple checkMany compactBudget charge from Levine.LocalDoublePackedMinor

variable {r : ℕ}

private def gate (k : ℕ) (a : Witness.Receipt r) (types : List (Fin 16)) :=
  let w := a.witness
  let f := cachedField (r:=r) k
  let m := largest a
  let cols := edgeColumn (ChartPackedColumns.normal r) f
  ((a.required &&& m) == a.required) &&
   (List.finRange 4).all (fun t => a.required.testBit (w.rows t).val && simple w f t) &&
   ((m &&& Witness.touches cols (unitsFirst w)) == m) &&
   (f 0 == 0) &&
   (conflicts (f ∘ w.rows) types == 33554431)

private theorem gate_eq (k : ℕ) (a : Witness.Receipt r) (types : List (Fin 16)) :
    gate k a types = compact k a types := by
  unfold gate
  rw [cachedField_eq]
  rfl

private def group (k : ℕ) : List (Witness.Receipt r) → List (List (Fin 16)) → Bool
  | [], _ => true
  | _::_, [] => false
  | a::as, t::ts => gate k a t && group k as ts

private theorem group_eq (k : ℕ) (xs : List (Witness.Receipt r)) (ts : List (List (Fin 16))) :
    group k xs ts = checkMany k xs ts := by
  induction xs generalizing ts with
  | nil => rfl
  | cons a as ih =>
    cases ts with
    | nil => rfl
    | cons t ts => rw [group,checkMany,gate_eq,ih]

private def cachedBudget {r : ℕ} (k : ℕ) (z : Price) :=
  ((SevenProduct.Packed.ones (2^(r+4)):ℤ)*SevenProduct.Packed.marker +
    (List.ofFn (fun x : Cells r => charge z (cachedField k x) * matrix x)).sum).toNat

private theorem cachedBudget_eq (k : ℕ) (z : Price) :
    cachedBudget (r:=r) k z = compactBudget (r:=r) k z := by
  rw [cachedBudget, cachedField_eq]
  rfl

def cached (L k : ℕ) (w : Receipt r) (ts : List (List (Fin 16))) :=
  decide (L ≤ MiddleRankCosts.lookup (SpaceCensus.Archive.basis r k) 0) &&
  w.prices.all (fun z => rawValid z.1 && z.2 == cachedBudget (r:=r) k z.1) &&
  group k w.minors ts

theorem data_of_cached {L k : ℕ} (w : Receipt r) (ts : List (List (Fin 16)))
    (ok : cached L k w ts = true) : data L k w = true := by
  apply data_of_concise w ts
  simpa only [cached, concise, cachedBudget_eq, group_eq] using ok

end Levine.LocalDoubleCut.Fast
