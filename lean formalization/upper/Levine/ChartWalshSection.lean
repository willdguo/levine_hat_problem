import Levine.ChartWalshLinear
import Levine.ChartWalshPeak
import Levine.GraphSpanFlatPop

/-! Every linear-section proof for a given chart uses the same score at
each cut. The bit planes are checked once. For each actual mask we count
intersections with those planes in blocks of 128 bits. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot

open GraphCutSpan LocalDoubleCut.Polar

private theorem pop_split (a b x : ℕ) :
    pop (a+b) x = pop a x + pop b (x >>> (8*a)) := by
  induction a generalizing x with
  | zero => simp [pop]
  | succ a ih =>
    rw [Nat.succ_add, pop, ih, pop, Nat.add_assoc, ← Nat.shiftRight_add,
      Nat.mul_succ, Nat.add_comm 8 (8*a)]

private def blocks : ℕ → ℕ → ℕ
  | 0, _ => 0
  | n+1, x => ByteSum.pop128 x + blocks n (x >>> 128)

private theorem blocks_eq (n x : ℕ) : blocks n x = pop (16*n) x := by
  induction n generalizing x with
  | zero => simp [blocks, pop]
  | succ n ih =>
    rw [blocks, ByteSum.pop128_eq, ih, Nat.mul_succ, Nat.add_comm (16*n),
      pop_split 16 (16*n)]

private def countBits (r x : ℕ) :=
  if 3 ≤ r then blocks (2^(r-3)) x else pop (2^(r+1)) x

private theorem countBits_eq (r x : ℕ) : countBits r x = pop (2^(r+1)) x := by
  unfold countBits
  split
  · rw [blocks_eq, show r+1=4+(r-3) by omega, pow_add, show (2:ℕ)^4=16 by decide]
  · rfl

private def total (r m : ℕ) (p : Peaks) :=
  countBits r (m &&& p.one) + 2 * countBits r (m &&& p.two) +
    4 * countBits r (m &&& p.four) + 8 * countBits r (m &&& p.eight)

variable {r k : ℕ}

private def sectionPaid (p : Peaks) (k m : ℕ) (gs : List (LinearGroup r)) :=
  gs.all (linearValid k m) && distinct (gs.map LinearGroup.data) 0 &&
    decide ((total r m p : ℤ) - 6 * (countBits r m : ℤ) ≤
      (((gs.map LinearGroup.data).map LocalDoubleCut.Polar.Group.loss).sum : ℤ))

def sectionCheck (p : Peaks) (k : ℕ) (xs : Array (List (LinearGroup r))) (a m : ℕ) :=
  xs[a]?.any (sectionPaid p k m)

theorem section_safe (patterns : Patterns r) (p : Peaks) (read : peakTable r k p = true)
    (xs : Array (List (LinearGroup r))) : Spaces.Safe r k (sectionCheck p k xs) := by
  have eq (m : ℕ) : sectionPaid (r:=r) p k m = linearPaid k m := by
    funext gs
    simp only [sectionPaid, linearPaid, ← peakSum_eq read, peakSum, total, countBits_eq, Peaks.sumOver]
  have same : sectionCheck p k xs = linearCheck k xs := by
    funext a m
    rw [sectionCheck, linearCheck, eq]
  rw [same]
  exact @linear_safe r k patterns xs

end Levine.ChartWalshPrice.Adaptive.Pivot
