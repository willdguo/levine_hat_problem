import Levine.PhysicalCutMaskBatch

/-! Reading the entire signed sum in a 32-bit field allows us to combine
different hyperplane sums before testing the sign of the result. -/
namespace Levine.PhysicalCutMasks

open SevenProduct Finset
open private naturalVector natural_cast from Levine.PhysicalCutPackedSigns
open private total_bound from Levine.PhysicalCutMaskBatch
open scoped BigOperators

def readBudget (word index : ℕ) : ℤ :=
  (((word >>> (32 * index)) % (2^32) : ℕ) : ℤ) - Packed.marker

private theorem read_natural {n : ℕ} (g : Fin n → ℕ) (small : ∀ j, g j < 2^32) (j : Fin n) :
    (naturalVector g >>> (32*j.val)) % (2^32) = g j := by
  induction n with
  | zero => exact j.elim0
  | succ n ih =>
    refine Fin.cases ?_ (fun i => ?_) j
    · have h0 : g 0 < 4294967296 := small 0
      simp [naturalVector, Nat.add_mod, Nat.mod_eq_of_lt h0]
    · let tail := naturalVector (fun i => g i.succ)
      have drop : (2^32 * tail + g 0) >>> 32 = tail := by
        rw [Nat.shiftRight_eq_div_pow, Nat.add_comm, Nat.add_mul_div_left _ _ (by decide),
          Nat.div_eq_of_lt (small 0), Nat.zero_add]
      change (((2^32 * tail + g 0) >>> (32 * (i.val+1))) % (2^32)) = _
      rw [show 32 * (i.val+1) = 32 + 32*i.val by omega, Nat.shiftRight_add, drop]
      exact ih (fun t => g t.succ) (fun t => small t.succ) i

private theorem read_vector {n : ℕ} (f : Fin n → ℤ)
    (bounded : ∀ i, -(Packed.marker : ℤ) ≤ f i ∧ f i < Packed.marker) (j : Fin n) :
    readBudget (Packed.vector f + (Packed.marker : ℤ) * Packed.ones n).toNat j.val = f j := by
  let g (i : Fin n) := (f i + (Packed.marker : ℤ)).toNat
  have val (i) : (g i : ℤ) = f i + (Packed.marker : ℤ) := by
    apply Int.toNat_of_nonneg
    have lo := (bounded i).1
    omega
  have small (i) : g i < 2^32 := by
    have e := val i
    have hi := (bounded i).2
    norm_num [Packed.marker] at e hi ⊢
    omega
  have value : (naturalVector g : ℤ) = Packed.vector f + (Packed.marker : ℤ) * Packed.ones n := by
    rw [natural_cast]
    simp only [val, Packed.vector_add, Packed.constant]
  rw [readBudget, ← value, Int.toNat_natCast, read_natural g small, val]
  ring

/-- The offset prevents carries or borrows from neighboring fields whenever
the absolute bound fits within 31 bits. -/
theorem budget_at {r b : ℕ} (ms : Fin b → ℕ) (matrix : Cells r → ℤ)
    (entries : ∀ x, matrix x = incidence ms x) (f : Cells r → ℤ)
    (B : ℤ) (pos : 0 ≤ B) (bounded : ∀ x, |f x| ≤ B)
    (fits : (2^(r+4) : ℕ) * B < Packed.marker) (j : Fin b) :
    readBudget (budget (b := b) matrix f) j.val = total (ms j) f := by
  have eq : Packed.vector (fun j => total (ms j) f) = (List.ofFn (fun x => f x * matrix x)).sum := by
    simp only [total, Packed.vector_sum, Packed.vector_mul, List.sum_ofFn, entries, incidence]
  have bounds (i : Fin b) : -(Packed.marker : ℤ) ≤ total (ms i) f ∧ total (ms i) f < Packed.marker := by
    obtain ⟨lo, hi⟩ := abs_le.mp (total_bound (ms i) f B pos bounded)
    omega
  have h := read_vector (fun i => total (ms i) f) bounds j
  rw [eq] at h
  simpa only [budget, add_comm, mul_comm] using h

end Levine.PhysicalCutMasks
