import Levine.ChartWalshSparse

/-! Minimum of the selected Walsh coefficients in a single syndrome
class. Split at the midpoint and skip either half with an empty mask.
The depth is the quotient rank, even when every coefficient is used. -/
namespace Levine.ChartWalsh

open Quotient
open private force force_eq from Levine.ChartWalshSparse

def bandMin (d : ℕ) (t : Table d) (s : Fin 16) : ℕ → ℕ → ℕ → ℤ
  | 0, off, _ => entry d t (off + s.val)
  | n+1, off, m =>
    let w := 16*2^n
    force (m >>> w) fun hi =>
      if hi = 0 then bandMin d t s n off m else
      force (m % 2^w) fun lo =>
        if lo = 0 then bandMin d t s n (off+w) hi else
          min (bandMin d t s n off lo) (bandMin d t s n (off+w) hi)

theorem bandMin_le (d : ℕ) (t : Table d) (s : Fin 16) (n off m x : ℕ)
    (hit : m.testBit x = true) (label : x % 16 = s.val) (size : x < 16*2^n) :
    bandMin d t s n off m ≤ entry d t (off+x) := by
  induction n generalizing off m x with
  | zero =>
    rw [pow_zero, Nat.mul_one] at size
    rw [Nat.mod_eq_of_lt size] at label
    rw [bandMin, label]
  | succ n ih =>
    let w := 16*2^n
    have span : x < w+w := by
      rw [pow_succ] at size
      dsimp [w]
      omega
    simp only [bandMin, force_eq]
    by_cases smaller : x < w
    · have bit : (m % 2^w).testBit x = true := by
        rw [Nat.testBit_mod_two_pow, decide_eq_true smaller, Bool.true_and, hit]
      have nz : m % 2^w ≠ 0 := by intro e; simp [e] at bit
      split
      · exact ih off m x hit label smaller
      · exact (min_le_left _ _).trans (ih _ _ _ bit label smaller)
    · have bit : (m >>> w).testBit (x-w) = true := by
        rw [Nat.testBit_shiftRight, show w+(x-w)=x by omega, hit]
      have nz : m >>> w ≠ 0 := by intro e; simp [e] at bit
      have rest : (x-w) % 16 = s.val := by dsimp [w] at *; omega
      have high := ih (off+w) _ _ bit rest (by omega)
      rw [show off+w+(x-w)=off+x by omega] at high
      rw [if_neg nz]
      split
      · exact high
      · exact (min_le_right _ _).trans high

end Levine.ChartWalsh
