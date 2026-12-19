import Levine.LocalDoublePolar

/-! Accumulate a binary linear combination of endpoint equations in one
natural number. Address j owns bits 15j through 15j+14. No carry can enter
a neighboring block, since addition of coefficients is XOR. -/
namespace Levine.LocalDoubleCut.Polar.Packed

open Anchor CutSpace QuotientBridge GradientMask
open private bits_xor from Levine.GradientCutIndex
open scoped BigOperators

def insert (j v : ℕ) := (v % 2^15) <<< (15*j)

private theorem read (j k v : ℕ) (e : Point) :
    signBits (insert j v >>> (15*k)) e =
      if j = k then signBits v e else 0 := by
  let i := (numbered.symm e).val
  have small : i < 15 := (numbered.symm e).isLt
  have entry : (insert j v >>> (15*k)).testBit i =
      if j = k then v.testBit i else false := by
    rw [insert, Nat.testBit_shiftRight, Nat.testBit_shiftLeft, Nat.testBit_mod_two_pow]
    rcases lt_trichotomy j k with lt|eq|gt
    · rw [if_neg (by omega : j ≠ k), decide_eq_false (by omega : ¬ 15*k+i-15*j < 15)]
      simp
    · subst k
      simp [small]
    · rw [if_neg (by omega : j ≠ k), decide_eq_false (by omega : ¬ 15*j ≤ 15*k+i)]
      simp
  change (if (insert j v >>> (15*k)).testBit i then (1:Bit) else 0) = _
  rw [entry]
  split <;> simp [signBits,cutBits,i]

theorem parity_xor (x y : ℕ) :
    parity (x ^^^ y) = parity x + parity y := by
  simp only [read_parity, bits_xor, Finset.sum_add_distrib]

variable {d : ℕ}

def applyTo (X : Fin d → Point → Bit) (v : ℕ) : Bit :=
  ∑ a, pairing (v >>> (15*a.val)) (X a)

theorem apply_zero (X : Fin d → Point → Bit) : applyTo X 0 = 0 := by
  simp [applyTo, pairing_zero]

theorem apply_xor (X : Fin d → Point → Bit) (u v : ℕ) :
    applyTo X (u ^^^ v) = applyTo X u + applyTo X v := by
  simp only [applyTo, Nat.shiftRight_xor_distrib, add_pairing, Finset.sum_add_distrib]

theorem apply_insert (X : Fin d → Point → Bit) (j : Fin d) (v : ℕ) :
    applyTo X (insert j.val v) = pairing v (X j) := by
  unfold applyTo
  rw [Finset.sum_eq_single j]
  · simp [pairing, read]
  · intro k _ ne
    have diff : j.val ≠ k.val := fun eq => ne (Fin.ext eq.symm)
    simp [pairing, read, diff]
  · simp

end Levine.LocalDoubleCut.Polar.Packed
