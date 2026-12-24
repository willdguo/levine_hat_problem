import Levine.WeightedStarFast

/-! A threshold test can dispense with the expensive cut weight when its
coefficient vanishes or the already-known charge meets the threshold.
The kernel equality below holds for every certificate and mask. -/
namespace Levine.WeightedStarBudget.Fast
open SpaceCensus WeightedStarData
open private lookupCost from Levine.RankFiveMass

def quickDeficit (a : Certificate) (m : ℕ) : ℕ :=
  if m = 0 then 0 else
    let c := charge a m
    if a.scale = 0 then a.threshold - c
    else if a.threshold ≤ c then 0
    else a.threshold - (c + a.scale * (2 * SmallCutWeight.weight m))

theorem quickDeficit_eq (a : Certificate) (m : ℕ) :
    quickDeficit a m = deficit a m := by
  by_cases hm : m = 0
  · simp [quickDeficit, deficit, hm]
  by_cases hs : a.scale = 0
  · simp [quickDeficit, deficit, hm, hs]
  by_cases hc : a.threshold ≤ charge a m
  · simp [quickDeficit, deficit, hm, hs, hc, Nat.sub_eq_zero_of_le
      (Nat.le_trans hc (Nat.le_add_right _ _))]
  · simp [quickDeficit, deficit, hm, hs, hc]

def quickPaid (a : Certificate) (b : Basis) (p need : ℕ) : Bool :=
  let left := 2 * edgeSum a + ((LowStarChart.candidates b).map (quickDeficit a)).sum
  if a.scale = 0 then decide (left < a.threshold * (p+1))
  else decide (left + a.scale * (need-8) ≤ a.threshold * (p+1))

theorem quickPaid_eq (a : Certificate) (b : Basis) (p need : ℕ) :
    quickPaid a b p need = paid a b p need := by
  have eq : quickDeficit a = deficit a := funext (quickDeficit_eq a)
  simp only [quickPaid, paid, eq]

def quickAccept (k : ℕ) := !selected 4 k ||
  (decide (54 ≤ lookupCost (Archive.basis 4 k) 0) &&
    quickPaid (first 4 k) (Archive.basis 4 k) 7 16 &&
    quickPaid (second 4 k) (Archive.basis 4 k) 8 32)

theorem quickAccept_eq : quickAccept = WeightedStarTests.test 4 := by
  rw [← accept_eq]
  funext k
  simp only [quickAccept, accept, quickPaid_eq]

end Levine.WeightedStarBudget.Fast
