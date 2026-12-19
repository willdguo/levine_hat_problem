import Levine.ChartWalshFloors

/-! Use a smaller offset to add at most sixteen Walsh coefficients in
one 32-bit field. Restoring the old offset must recover the original
table exactly. -/

namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle

open Anchor Quotient GraphicMinor RankEight.Fourier SevenProduct.Packed
open PhysicalCutMasks.Exterior ChartWalsh.Lanes

def offset : ℕ := 134217728
def pad : ℕ := 402653184

def slim (r : ℕ) (c : Certificate) :=
  (scores r c - tile 5 pad (r+4)) &&& tile 5 (2^28-1) (r+4)

def fits (r : ℕ) (c : Certificate) :=
  ready r c && (slim r c + tile 5 pad (r+4) == scores r c)

theorem slim_lt (r : ℕ) (c : Certificate) (i : Codes.Code (r+4)) :
    digit (slim r c) i.val < 2^28 := by
  rw [slim, digit_and, tile_digit _ _ _ i.isLt (by decide)]
  exact Nat.and_lt_two_pow _ (Nat.sub_lt (Nat.two_pow_pos 28) (by decide))

theorem coefficient_eq {r : ℕ} {c : Certificate} (h : fits r c = true) (z : Cube (r+4)) :
    (digit (slim r c) (encode z):ℤ) - offset =
      coefficient (fun x => profit c (encode x)) z := by
  obtain ⟨good,eq⟩ := Bool.and_eq_true_iff.mp h
  have hi : encode z < 2^(r+4) := by rw [← word_val]; exact (Codes.word z).isLt
  have noCarry (j : ℕ) (le : j ≤ encode z) :
      digit (slim r c) j + digit (tile 5 pad (r+4)) j < wordBase := by
    have hj := lt_of_le_of_lt le hi
    have lt : digit (slim r c) j < 2^28 := slim_lt r c ⟨j,hj⟩
    rw [tile_digit _ _ _ hj (by decide)]
    unfold pad wordBase
    omega
  rw [← score_coefficient good, ← beq_iff_eq.mp eq, digit_add _ _ _ noCarry,
    tile_digit _ _ _ hi (by decide)]
  unfold pad bias offset
  omega

variable {d : ℕ}

def bounded (d : ℕ) (xs : List ℕ) : Prop :=
  ∀ x ∈ xs, ∀ i : Codes.Code d, digit x i.val < 2^28

private theorem total {xs : List ℕ} (bound : bounded d xs) (len : xs.length ≤ 16)
    (i : Codes.Code d) : digit xs.sum i.val = (xs.map (fun x => digit x i.val)).sum ∧
      digit xs.sum i.val ≤ xs.length*(2^28-1) := by
  induction xs generalizing i with
  | nil => simp [digit]
  | cons x xs ih =>
    have first := bound x List.mem_cons_self
    have rest := ih (fun y hy => bound y (List.mem_cons_of_mem _ hy)) (by simp at len; omega)
    have safe (j : ℕ) (hj : j ≤ i.val) :
        digit x j + digit xs.sum j < wordBase := by
      let u : Codes.Code d := ⟨j,lt_of_le_of_lt hj i.isLt⟩
      have hx : digit x j < 2^28 := first u
      have hr : digit xs.sum j ≤ xs.length*(2^28-1) := (rest u).2
      rw [List.length_cons] at len
      unfold wordBase
      omega
    rw [List.sum_cons, digit_add _ _ _ safe, List.map_cons, List.sum_cons, List.length_cons]
    refine ⟨congrArg _ (rest i).1, ?_⟩
    have hx := first i
    have hr := (rest i).2
    omega

def aggregate (d : ℕ) (xs : List ℕ) :=
  xs.sum + tile 5 (marker-xs.length*offset) d

theorem aggregate_ge {xs : List ℕ} (bound : bounded d xs) (len : xs.length ≤ 16)
    (i : Codes.Code d) (bit : (aggregate d xs).testBit (32*i.val+31) = true) :
    0 ≤ (xs.map (fun x => (digit x i.val:ℤ) - offset)).sum := by
  have size : marker-xs.length*offset < wordBase := by unfold wordBase marker; omega
  have safe (j : ℕ) (hj : j ≤ i.val) :
      digit xs.sum j + digit (tile 5 (marker-xs.length*offset) d) j < wordBase := by
    have lt := lt_of_le_of_lt hj i.isLt
    have hr : digit xs.sum j ≤ xs.length*(2^28-1) := (total bound len ⟨j,lt⟩).2
    rw [tile_digit _ _ _ lt size]
    unfold wordBase marker offset
    omega
  have marked : (digit (aggregate d xs) i.val).testBit 31 = true := by
    rw [digit_bit, decide_eq_true (by decide : 31 < 32), Bool.true_and,bit]
  have high : 2^31 ≤ digit (aggregate d xs) i.val := by
    by_contra! h
    rw [Nat.testBit_lt_two_pow h] at marked
    contradiction
  rw [aggregate, digit_add _ _ _ safe, tile_digit _ _ _ i.isLt size, (total bound len i).1] at high
  have eq : (xs.map (fun x => (digit x i.val:ℤ) - offset)).sum =
      ((xs.map (fun x => digit x i.val)).sum : ℕ) - (xs.length:ℤ)*offset := by
    clear * - xs i
    induction xs with
    | nil => simp
    | cons x xs ih =>
      simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.cast_add, Nat.cast_one, ih]
      ring
  rw [eq]
  unfold marker offset at *
  omega

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle
