import Levine.GraphSpanSearch
import Levine.GraphSpanKernel

/-! A bit mask is the membership function of a physical cut space.
Counting intersections with four bit planes sums the unmarked scores;
one additional intersection gives any marked score. -/
namespace Levine.GraphCutSpan
open Finset
open scoped BigOperators

private def bitCount (n x : ℕ) := ∑ j ∈ range n, if x.testBit j then 1 else 0

private theorem byte_count (x : ℕ) : byte x = bitCount 8 x := by
  have table : ∀ a : Fin 256, byte a.val = bitCount 8 a.val := by decide +kernel
  let a : Fin 256 := ⟨x%256, Nat.mod_lt _ (by decide)⟩
  have atByte := table a
  have same : byte x = byte a.val := by simp [byte, a]
  rw [same, atByte]
  apply sum_congr rfl
  intro j hj
  change (if (x%2^8).testBit j then _ else _) = _
  rw [Nat.testBit_mod_two_pow, decide_eq_true (mem_range.mp hj), Bool.true_and]

private theorem pop_count (n x : ℕ) : pop n x = bitCount (8*n) x := by
  induction n generalizing x with
  | zero => simp [pop, bitCount]
  | succ n ih =>
    rw [pop, byte_count, ih, Nat.mul_succ, Nat.add_comm (8*n) 8]
    unfold bitCount
    rw [sum_range_add]
    simp only [Nat.testBit_shiftRight, Nat.add_comm 8]

theorem pop_fin (bytes m : ℕ) : pop bytes m = ∑ x : Fin (8*bytes), bit m x.val := by
  rw [Fin.sum_univ_eq_sum_range, pop_count]
  rfl

private theorem bit_intersection (u v x : ℕ) : bit (u &&& v) x = bit u x * bit v x := by
  simp only [bit, Nat.testBit_and]
  cases u.testBit x <;> cases v.testBit x <;> rfl

theorem Peaks.sum_eq (p : Peaks) (bytes m : ℕ) : p.sumOver bytes m = ∑ x : Fin (8*bytes), bit m x.val * p.atCut x.val := by
  simp only [Peaks.sumOver, Peaks.atCut, pop_fin, bit_intersection, mul_add, sum_add_distrib, mul_left_comm (bit m _), mul_sum]

theorem pays_sum {p : Peaks} {bytes m extra threshold : ℕ} (yes : pays p bytes m extra threshold = true) :
    5 * (∑ x : Fin (8*bytes), bit m x.val * (p.atCut x.val + bit extra x.val)) ≤
    threshold * ∑ x : Fin (8*bytes), bit m x.val := by
  have num := of_decide_eq_true yes
  change 5*(p.sumOver bytes m+pop bytes (m &&& extra)) ≤ threshold * pop bytes m at num
  simpa only [p.sum_eq, pop_fin, bit_intersection, mul_add, sum_add_distrib] using num

end Levine.GraphCutSpan
