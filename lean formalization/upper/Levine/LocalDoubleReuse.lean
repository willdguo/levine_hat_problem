import Levine.LocalDoubleCached

/-! All addresses with equal low bits have the same lower half of
an incidence row. Reduce those bits before computing the half-row. -/
namespace Levine.LocalDoubleCut.Reuse

open PhysicalCutMasks LocalStarPrice
open private charge from Levine.LocalDoublePackedMinor
open private cachedBudget from Levine.LocalDoubleCached
open private group from Levine.MarkedCutTable

private def force {α : Type} (x : ℕ) (f : ℕ → α) :=
  match x with
  | 0 => f 0
  | j+1 => f (j+1)

private theorem force_eq {α : Type} (x : ℕ) (f : ℕ → α) : force x f = f x := by
  cases x <;> rfl

private def series : ℕ → ℕ → ℕ
  | 0, _ => 1
  | d+1, x =>
    let lo := force (x % 2^d) (series d)
    let ones := (2^(32*2^d)-1)/(2^32-1)
    let hi := if x.testBit d then ones-lo else lo
    lo + (hi <<< (32*2^d))

private theorem series_eq (d x y : ℕ) (eq : x % 2^d = y % 2^d) :
    series d x = Fast.parity 32 y d := by
  induction d generalizing x y with
  | zero => rfl
  | succ d ih =>
    have bit := congrArg (fun u : ℕ => u.testBit d) eq
    simp only [Nat.testBit_mod_two_pow, decide_eq_true (Nat.lt_succ_self _), Bool.true_and] at bit
    have dvd : 2^d ∣ (2^(d+1) : ℕ) := pow_dvd_pow _ (by omega)
    have low := congrArg (fun u : ℕ => u % 2^d) eq
    simp only [Nat.mod_mod_of_dvd _ dvd] at low
    rw [series, Fast.parity, force_eq, bit, ih (x % 2^d) y (by rw [Nat.mod_mod, low])]

def matrix {r : ℕ} (x : Cells r) : ℤ := series (r+4) x.val

theorem matrix_eq (r : ℕ) : matrix (r:=r) = Fast.matrix := by
  funext x
  rw [matrix, Fast.matrix, series_eq _ _ x.val rfl]

private def record (i : ℕ) := (force (i/128) group >>> (19*(i%128))) % 524288

def marked (e : Fin 16) (i : ℕ) :=
  (if e.val=0 then (30:ℤ) else 32) - 5*(((record i >>> 15) +
    (if e.val=0 then 0 else if (record i % 32768).testBit (e.val-1) then 1 else 0) : ℕ):ℤ)

private def price : Price → ℕ → ℤ
  | .marked e, i => force i (marked e)
  | z, i => charge z i

private theorem price_eq : price = charge := by
  funext z i
  cases z with
  | short => rfl
  | star => rfl
  | marked e =>
    rw [price, force_eq]
    have eq : record = MarkedCutTable.record := by
      funext m
      rw [record, force_eq]
      rfl
    unfold marked
    rw [eq]
    rfl

def budget {r : ℕ} (k : ℕ) (z : Price) :=
  ((SevenProduct.Packed.ones (2^(r+4)):ℤ)*SevenProduct.Packed.marker +
    (List.ofFn (fun x : Cells r => price z (cachedField k x) * matrix x)).sum).toNat

theorem budget_eq {r : ℕ} (k : ℕ) (z : Price) :
    budget (r:=r) k z = cachedBudget (r:=r) k z := by
  rw [budget, price_eq, matrix_eq]
  rfl

end Levine.LocalDoubleCut.Reuse

namespace Levine.LocalDoubleCut.Fast

open LocalStarPrice
open private group from Levine.LocalDoubleCached

def shared (L k : ℕ) {r : ℕ} (w : Receipt r) (ts : List (List (Fin 16))) :=
  decide (L ≤ MiddleRankCosts.lookup (SpaceCensus.Archive.basis r k) 0) &&
  w.prices.all (fun z => rawValid z.1 && z.2 == Reuse.budget (r:=r) k z.1) &&
  group k w.minors ts

theorem data_of_shared {r L k : ℕ} (w : Receipt r) (ts : List (List (Fin 16)))
    (ok : shared L k w ts = true) : data L k w = true := by
  apply data_of_cached w ts
  simpa only [shared, cached, Reuse.budget_eq] using ok

end Levine.LocalDoubleCut.Fast
