import Levine.PhysicalCycleSigns
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

/-! A parity obstruction for a proposed physical cut space. Choose
Eulerian edge sets, cuts, and a list of pairs to compare. If each edge
occurs an even number of times in the selected comparisons of its row
and also of its column, the total number of edge occurrences in the
comparisons is divisible by four. -/

namespace Levine.CycleCutParity

open Anchor Finset
open scoped BigOperators

abbrev ModFour := ZMod 4

def bit (b : Bool) : ModFour := if b then 1 else 0
def unitSign (b : Bool) : ModFour := if b then -1 else 1
def value (b : Bool) : ℤ := if b then 1 else 0

private theorem expand (a : ModFour) (x y : Bool) :
    a = a*unitSign x*unitSign y + (2*a)*bit x + (2*a)*bit y := by
  have id : ∀ b c : Bool, (1 : ModFour) = unitSign b * unitSign c + 2 * bit b + 2 * bit c := by decide
  have h := congrArg (a * ·) (id x y)
  calc a = a * 1 := (mul_one _).symm
       _ = _ := h.trans (by ring)

private theorem from_sums {I J V : Type*} [Fintype I] [Fintype J] [Fintype V]
    (a : I → J → V → ModFour) (o : I → V → Bool) (u : J → V → Bool)
    (balanced : ∀ i j, (∑ v, a i j v * unitSign (o i v) * unitSign (u j v)) = 0)
    (rows : ∀ i v, (∑ j, 2 * a i j v) = 0)
    (cols : ∀ j v, (∑ i, 2 * a i j v) = 0) : (∑ i, ∑ j, ∑ v, a i j v) = 0 := by
  have row (i : I) : (∑ j, ∑ v, (2*a i j v)*bit (o i v)) = 0 := by
    rw [sum_comm]
    apply sum_eq_zero
    intro v _
    rw [← sum_mul, rows, zero_mul]
  have col (j : J) : (∑ i, ∑ v, (2*a i j v)*bit (u j v)) = 0 := by
    rw [sum_comm]
    apply sum_eq_zero
    intro v _
    rw [← sum_mul, cols, zero_mul]
  have cols_all : (∑ i, ∑ j, ∑ v, (2*a i j v)*bit (u j v)) = 0 := by
    rw [sum_comm]
    simp only [col, sum_const_zero]
  calc
    _ = ∑ i, ∑ j, ∑ v, (a i j v * unitSign (o i v) * unitSign (u j v) +
        (2*a i j v)*bit (o i v) + (2*a i j v)*bit (u j v)) := by
          exact sum_congr rfl fun i _ => sum_congr rfl fun j _ =>
            sum_congr rfl fun v _ => expand _ _ _
    _ = 0 := by simp only [sum_add_distrib, balanced, zero_add,row,cols_all]

def entry {I J V : Type*} [DecidableEq V] (cycle : I → Finset V) (cut : J → V → Bool)
    (compare : I → J → Bool) (i : I) (j : J) (v : V) : ModFour :=
  bit (compare i j) * (if v ∈ cycle i then bit (cut j v) else 0)

private theorem signed_at (a b o : Bool) :
    ((if o then -(value a - value b) else value a - value b : ℤ) : ModFour) =
      bit (a != b) * unitSign o * unitSign b := by cases a <;> cases b <;> cases o <;> decide

/-- The directions of each Eulerian row are fixed for every cut. Their
contributions cancel from this congruence, as do the unknown signs
of the edges in each cut. -/
theorem physical {I J V H : Type*} [Fintype I] [Fintype J] [Fintype V] [DecidableEq V]
    (ends : V → H × H) (cycle : I → Finset V) (cut : J → V → Bool) (compare : I → J → Bool)
    (closed : ∀ i, PhysicalCycleSigns.Closed ((cycle i).toList.map ends))
    (actual : ∀ j, ∃ x : H → Bool, ∀ v, cut j v = (x (ends v).1 != x (ends v).2))
    (rows : ∀ i v, (∑ j, 2 * entry cycle cut compare i j v) = 0)
    (cols : ∀ j v, (∑ i, 2 * entry cycle cut compare i j v) = 0) :
    (∑ i, ∑ j, ∑ v, entry cycle cut compare i j v) = 0 := by
  classical
  choose flip signs using fun i =>
    PhysicalCycleSigns.signed ends (cycle i).toList (cycle i).nodup_toList (closed i)
  choose color reading using actual
  apply from_sums _ flip (fun j v => color j (ends v).2) _ rows cols
  intro i j
  let grad (v : V) : ℤ :=
    if flip i v then -(value (color j (ends v).1) - value (color j (ends v).2))
    else value (color j (ends v).1) - value (color j (ends v).2)
  have zero : (∑ v ∈ cycle i, grad v) = 0 := by
    simpa only [sum_map_toList,PhysicalCycleSigns.flow] using signs i (value ∘ color j)
  have modzero : (∑ v ∈ cycle i, (grad v : ModFour)) = 0 := by
    simpa only [Int.cast_sum,Int.cast_zero] using congrArg (fun z : ℤ => (z : ModFour)) zero
  calc
    _ = ∑ v, bit (compare i j) * (if v ∈ cycle i then (grad v : ModFour) else 0) := by
      apply sum_congr rfl
      intro v _
      by_cases hv : v ∈ cycle i
      · simp only [entry,hv,if_true,grad,reading,signed_at]
        ring
      · simp [entry,hv]
    _ = 0 := by rw [← mul_sum]; simp [modzero]

end Levine.CycleCutParity
