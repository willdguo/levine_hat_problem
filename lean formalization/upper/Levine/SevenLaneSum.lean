import Levine.PhysicalCutPackedSigns

/-! Detecting a nonnegative sum among seven biased, 32-bit integer fields. -/
namespace Levine.SevenLaneSum

open SevenProduct

private def laneSum (xs : List ℕ) (j : Fin 7) : ℤ :=
  (xs.map (fun x => (Packed.digit x j.val : ℤ) - 262144)).sum

private theorem packed_sum (xs : List ℕ) (size : ∀ x ∈ xs, x < 2^(32*7)) :
    Packed.vector (laneSum xs) = (xs.sum : ℤ) - 262144 * xs.length * Packed.ones 7 := by
  induction xs with
  | nil => simpa [laneSum] using Packed.vector_zero 7
  | cons x xs ih =>
    have h := ih (fun y hy => size y (List.mem_cons_of_mem _ hy))
    have hx := Packed.decode_vector 7 x (size x (by simp))
    change Packed.vector (fun j : Fin 7 => ((Packed.digit x j.val : ℤ) - 262144) + laneSum xs j) = _
    rw [Packed.vector_add, Packed.vector_sub, hx, Packed.constant, h]
    simp only [List.sum_cons, List.length_cons, Nat.cast_add, Nat.cast_one]
    ring

private theorem lane_bounds (xs : List ℕ) (j : Fin 7)
    (small : ∀ x ∈ xs, Packed.digit x j.val ≤ 524288) :
    -(262144 * (xs.length : ℤ)) ≤ laneSum xs j ∧ laneSum xs j ≤ 262144 * xs.length := by
  induction xs with
  | nil => simp [laneSum]
  | cons x xs ih =>
    obtain ⟨lo, hi⟩ := ih (fun y hy => small y (List.mem_cons_of_mem _ hy))
    have hx : (Packed.digit x j.val : ℤ) ≤ 524288 := by exact_mod_cast small x (by simp)
    have hn : 0 ≤ (Packed.digit x j.val : ℤ) := Int.natCast_nonneg _
    change _ ≤ ((Packed.digit x j.val : ℤ) - 262144) + laneSum xs j ∧
      ((Packed.digit x j.val : ℤ) - 262144) + laneSum xs j ≤ _
    simp only [List.length_cons, Nat.cast_add, Nat.cast_one]
    omega

private theorem hit_position (z : ℕ) (hit : z &&& (Packed.marker * Packed.ones 7) ≠ 0) :
    ∃ j : Fin 7, z.testBit (32*j.val + 31) = true := by
  by_contra none
  apply hit
  apply Nat.eq_of_testBit_eq
  intro i
  rw [Nat.testBit_and]
  cases hi : (Packed.marker * Packed.ones 7).testBit i with
  | false => simp
  | true =>
    have bounded : i < 224 := by
      by_contra! large
      have h : Packed.marker * Packed.ones 7 < 2^i := lt_of_lt_of_le
        (by decide : Packed.marker * Packed.ones 7 < 2^224) (Nat.pow_le_pow_right (by decide) large)
      rw [Nat.testBit_lt_two_pow h] at hi
      contradiction
    have shape : ∀ k : Fin 224, (Packed.marker * Packed.ones 7).testBit k.val = true →
        32 * (k.val / 32) + 31 = k.val := by decide +kernel
    let j : Fin 7 := ⟨i / 32, by omega⟩
    have pos : 32*j.val + 31 = i := shape ⟨i, bounded⟩ hi
    have clean : z.testBit i = false := by
      cases hz : z.testBit i with
      | false => rfl
      | true => exact (none ⟨j, pos ▸ hz⟩).elim
    simp [clean]

/-- A set guard bit gives one lane with nonnegative total score. -/
theorem exists_nonnegative (xs : List ℕ) (len : xs.length ≤ 16)
    (size : ∀ x ∈ xs, x < 2^(32*7))
    (small : ∀ x ∈ xs, ∀ j : Fin 7, Packed.digit x j.val ≤ 524288)
    (hit : (((xs.sum + (Packed.marker - xs.length * 262144) * Packed.ones 7) &&&
      (Packed.marker * Packed.ones 7)) != 0) = true) :
    ∃ j : Fin 7, 0 ≤ (xs.map (fun x => (Packed.digit x j.val : ℤ) - 262144)).sum := by
  obtain ⟨j, hj⟩ := hit_position _ (by simpa using hit)
  refine ⟨j, PhysicalCutMasks.sign_of_guard (laneSum xs) ?_ j ?_⟩
  · intro i
    have bounds := lane_bounds xs i (fun x hx => small x hx i)
    norm_num [Packed.marker]
    omega
  · have sub : xs.length * 262144 ≤ Packed.marker := by unfold Packed.marker; omega
    have eq : Packed.vector (laneSum xs) + (Packed.marker : ℤ) * Packed.ones 7 =
        ((xs.sum + (Packed.marker - xs.length * 262144) * Packed.ones 7 : ℕ) : ℤ) := by
      rw [packed_sum xs size, Nat.cast_add, Nat.cast_mul, Nat.cast_sub sub, Nat.cast_mul]
      norm_num
      ring
    simpa only [eq, Int.toNat_natCast] using hj

end Levine.SevenLaneSum
