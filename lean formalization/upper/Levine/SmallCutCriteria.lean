import Levine.SmallCutBound
import Levine.SmallCutArchiveCheck
import Levine.FullCutCharts

/-! For each selected archive row, a graph of low cut rank already fails
the vertex-star inequality. The list of short cuts gives the additional
cost needed at the two largest cut ranks. -/
namespace Levine.SmallCutTests
open SpaceCensus SmallCutData
open private lookupCost lookup_eq from Levine.RankFiveMass

theorem verified {r k : ℕ} (rank : Archive.rankTest r k = true)
    (yes : selected r k = true) (tested : test r k = true) :
    (bound r : ℤ) ≤ mass (decode (Archive.basis r k)) ∧
    SmallCutBound.test (Archive.basis r k) (unpack 30 (entry r k)) (half r) (2*half r) = true := by
  simp only [test, yes, Bool.not_true, Bool.false_or, Bool.and_eq_true, decide_eq_true_eq] at tested
  obtain ⟨num, ok⟩ := tested
  rw [lookup_eq, ← Packed.cost_value] at num
  refine ⟨?_, ok⟩
  rw [PhysicalLeaderMass.packed_mass rank]
  exact_mod_cast num

end Levine.SmallCutTests

namespace Levine.SmallCutCharts

open Anchor CutSpace FiniteGame QuotientBridge SpaceCensus RankSeven PhysicalChartRanks Finset
open scoped Classical BigOperators

private def minimum (r p : ℕ) : ℤ := if r+3≤p then
  if p=r+4 then 2*((2*SmallCutTests.half r:ℕ):ℤ) else 2*(SmallCutTests.half r:ℤ)
  else 8+max 0 (8*((p:ℤ)+1)-60)

private theorem impossible {A : Type*} (f : A → ℤ) (a b : Fintype A) (n m B L F : ℤ)
    (lo : L ≤ ∑ x∈@univ A a, f x) (hi : 2*(F*m + ∑ x∈@univ A b, f x)<7*n)
    (mass : B ≤ m) (positive : 0 ≤ F) (numeric : 7*n ≤ 2*(F*B+L)) : False := by
  cases Subsingleton.elim a b
  linarith only [lo,hi,numeric,mul_le_mul_of_nonneg_left mass positive]

theorem checked_of_test {r : ℕ} (hr : r=4 ∨ r=6) (k : Fin (Archive.count r))
    (selected : SmallCutTests.selected r k.val=true) (row : SmallCutTests.test r k.val=true) : Checked (Archive.basis r k.val) := by
  intro n i j distinct odd im f high
  exfalso
  let W := decode (Archive.basis r k.val)
  let S := LinearMap.range (cutMap i j)
  let p := Module.finrank Bit S
  have rk : Archive.rankTest r k.val=true := by
    rcases hr with rfl | rfl
    · exact Archive.dims4 k.val (Nat.zero_le _) k.isLt
    · exact Archive.dims6 k.val (Nat.zero_le _) k.isLt
  obtain ⟨heavy,cert⟩ := SmallCutTests.verified rk selected row
  have rank := Archive.dim_of_rank rk
  have dim : r≤p ∧ p≤r+4 := PhysicalLeaderMass.cut_dimension i j im rank
  have lo : minimum r p ≤ ∑ x:S, penalty (bits x.val) := by
    unfold minimum
    split
    next big =>
      have bound := SmallCutBound.sound i j im _ _ _ cert big
      split
      next full => exact bound.2 full
      next => exact bound.1
    next => exact star_penalty i j distinct odd
  have hi := strict_cost i j f (FullCutCharts.high_total high)
  dsimp only at hi
  rw [im,rank] at hi
  change 2*(((2^(p-r):ℕ):ℤ)*mass W + _) < 7*((2^p:ℕ):ℤ) at hi
  have num : 7*((2^p:ℕ):ℤ) ≤
      2*(((2^(p-r):ℕ):ℤ)*(SmallCutTests.bound r:ℤ)+minimum r p) := by
    have t : ∀ a c : Fin 11, (a.val=4 ∨ a.val=6) → a.val≤c.val → c.val≤a.val+4 →
        7*((2^c.val:ℕ):ℤ) ≤ 2*(((2^(c.val-a.val):ℕ):ℤ)*(SmallCutTests.bound a.val:ℤ)+minimum a.val c.val) := by decide
    exact t ⟨r,by omega⟩ ⟨p,by omega⟩ hr dim.1 dim.2
  exact impossible (fun x:S => penalty (bits x.val)) _ _ _ _ _ _ _ lo hi heavy (by positivity) num

end Levine.SmallCutCharts
