import Levine.WeightedStarArchiveCheck

/-! The same five-bit patterns occur in many vertex stars. Normalize each
piece of the mask before computing its price so these sums can be reused. -/
namespace Levine.WeightedStarBudget.Fast
open SpaceCensus WeightedStarData
open private lookupCost from Levine.RankFiveMass

private def force (n : ℕ) (f : ℕ → ℕ) :=
  match n with
  | 0 => f 0
  | k+1 => f (k+1)

private theorem force_eq (n : ℕ) (f : ℕ → ℕ) : force n f = f n := by
  cases n <;> rfl

private def group0 (a : Certificate) (m : ℕ) :=
  (if m.testBit 0 then a.edges 0 else 0) +
  (if m.testBit 1 then a.edges 1 else 0) +
  (if m.testBit 2 then a.edges 2 else 0) +
  (if m.testBit 3 then a.edges 3 else 0) +
  (if m.testBit 4 then a.edges 4 else 0)

private def group5 (a : Certificate) (m : ℕ) :=
  (if m.testBit 0 then a.edges 5 else 0) +
  (if m.testBit 1 then a.edges 6 else 0) +
  (if m.testBit 2 then a.edges 7 else 0) +
  (if m.testBit 3 then a.edges 8 else 0) +
  (if m.testBit 4 then a.edges 9 else 0)

private def group10 (a : Certificate) (m : ℕ) :=
  (if m.testBit 0 then a.edges 10 else 0) +
  (if m.testBit 1 then a.edges 11 else 0) +
  (if m.testBit 2 then a.edges 12 else 0) +
  (if m.testBit 3 then a.edges 13 else 0) +
  (if m.testBit 4 then a.edges 14 else 0)

def charge (a : Certificate) (m : ℕ) : ℕ :=
  force (m % 2^5) (group0 a) +
    force ((m >>> 5) % 2^5) (group5 a) +
    force ((m >>> 10) % 2^5) (group10 a)

set_option maxHeartbeats 1000000 in
theorem charge_eq (a : Certificate) (m : ℕ) : charge a m = cost a m := by
  have words : List.finRange 15 = [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14] := rfl
  rw [cost, words]
  simp only [charge, force_eq, group0, group5, group10, Nat.testBit_mod_two_pow,
    Nat.testBit_shiftRight]
  simp [add_assoc]

def deficit (a : Certificate) (m : ℕ) :=
  if m = 0 then 0 else a.threshold - (charge a m + a.scale * (2*SmallCutWeight.weight m))

def paid (a : Certificate) (b : Basis) (p need : ℕ) : Bool :=
  let left := 2*edgeSum a + ((LowStarChart.candidates b).map (deficit a)).sum
  if a.scale = 0 then decide (left < a.threshold*(p+1))
  else decide (left+a.scale*(need-8) ≤ a.threshold*(p+1))

theorem paid_eq (a : Certificate) (b : Basis) (p need : ℕ) :
    paid a b p need = pays a b p need := by
  have eq : deficit a = loss a := by funext m; simp only [deficit, loss, charge_eq]
  simp only [paid, pays, totalLoss, eq]

def accept (k : ℕ) := !selected 4 k ||
  (decide (54 ≤ lookupCost (Archive.basis 4 k) 0) &&
    paid (first 4 k) (Archive.basis 4 k) 7 16 &&
    paid (second 4 k) (Archive.basis 4 k) 8 32)

theorem accept_eq : accept = WeightedStarTests.test 4 := by
  funext k
  simp only [accept, WeightedStarTests.test, paid_eq]
  rfl

end Levine.WeightedStarBudget.Fast
