import Levine.GraphicMinor

/-! Binary codes and numeric masks for the columns of a systematic minor. -/

namespace Levine.GraphicMinor.Codes

open Anchor
open Quotient (Cube encode)

abbrev Code (k : ℕ) := Fin (2^k)

def fromNat (k n : ℕ) : Code k := ⟨n % 2^k, Nat.mod_lt _ (by positivity)⟩

def word {k : ℕ} (x : Cube k) : Code k := fromNat k (encode x)

def vector {k : ℕ} (w : Code k) : Cube k :=
  fun j => if w.val.testBit j.val then 1 else 0

def xor {k : ℕ} (u v : Code k) : Code k :=
  ⟨u.val ^^^ v.val, Nat.xor_lt_two_pow (n := k) u.isLt v.isLt⟩

def unit {k : ℕ} (j : Fin k) : Code k :=
  ⟨2^j.val, Nat.pow_lt_pow_right (by decide) j.isLt⟩

@[simp] theorem vector_word {k : ℕ} (x : Cube k) : vector (word x) = x := by
  funext j
  simp only [vector, word, fromNat, Nat.testBit_mod_two_pow, decide_eq_true j.isLt, Bool.true_and,
    QuotientBridge.encode_testBit]
  exact (by decide : ∀ t : Bit, (if decide (t ≠ 0) then (1 : Bit) else 0) = t) _

theorem vector_injective {k : ℕ} : Function.Injective (@vector k) := by
  intro a b he
  apply Fin.ext
  apply Nat.eq_of_testBit_eq
  intro t
  by_cases ht : t < k
  · have h := congrFun he ⟨t, ht⟩
    change (if a.val.testBit t then (1 : Bit) else 0) = (if b.val.testBit t then 1 else 0) at h
    cases ha : a.val.testBit t <;> cases hb : b.val.testBit t <;> simp_all
  · have bound : 2^k ≤ 2^t := Nat.pow_le_pow_right (n := 2) (by decide) (by omega)
    rw [Nat.testBit_lt_two_pow (a.isLt.trans_le bound), Nat.testBit_lt_two_pow (b.isLt.trans_le bound)]

@[simp] theorem word_vector {k : ℕ} (w : Code k) : word (vector w) = w :=
  vector_injective (vector_word _)

theorem vector_xor {k : ℕ} (a b : Code k) : vector (xor a b) = vector a + vector b := by
  funext j
  simp only [vector, xor, Nat.testBit_xor, Pi.add_apply]
  cases a.val.testBit j.val <;> cases b.val.testBit j.val <;> decide

theorem word_add {k : ℕ} (a b : Cube k) : word (a + b) = xor (word a) (word b) := by
  apply vector_injective
  rw [vector_xor, vector_word, vector_word, vector_word]

theorem vector_unit {k : ℕ} (j : Fin k) : vector (unit j) = coordinate j := by
  funext t
  by_cases h : j = t
  · subst t
    simp [vector, unit, coordinate]
  · have hn : j.val ≠ t.val := fun e => h (Fin.ext e)
    simp [vector, unit, Nat.testBit_two_pow_of_ne hn, coordinate, Ne.symm h]

theorem word_coordinate {k : ℕ} (j : Fin k) : word (coordinate j) = unit j :=
  vector_injective ((vector_word _).trans (vector_unit j).symm)

end Levine.GraphicMinor.Codes
