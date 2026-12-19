import Levine.LocalDoubleGrid

/-! Each controlled address flip is linear over the two-element field.
Consequently a proposed permutation of the address bits, followed by
any linear extraction, can be checked on the unit addresses. -/

namespace Levine.LocalDoubleCut.Grid

open Anchor Quotient QuotientBridge GraphicMinor RankEight.Fourier
open GraphicMinor.Codes (Code xor unit vector word fromNat)
open private next from Levine.LocalDoubleGrid
open private sum_coordinates from Levine.CubeFourier

private theorem next_bit {d : ℕ} (m : Move d) (i : Code d) (k : ℕ) :
    (next i m).val.testBit k =
      (i.val.testBit k ^^ (i.val.testBit m.1.val && (unit m.2).val.testBit k)) := by
  cases h : i.val.testBit m.1.val <;> simp [next, h, Codes.xor, Nat.testBit_xor]

private theorem next_xor {d : ℕ} (m : Move d) (i j : Code d) :
    next (xor i j) m = xor (next i m) (next j m) := by
  have bit (a b : Code d) (k : ℕ) :
      (xor a b).val.testBit k = (a.val.testBit k ^^ b.val.testBit k) :=
    Nat.testBit_xor _ _ _
  apply Fin.ext
  apply Nat.eq_of_testBit_eq
  intro k
  simp only [next_bit,bit]
  exact (by decide : ∀ a b c d e : Bool, ((a ^^ b) ^^ ((c ^^ d) && e)) =
    ((a ^^ (c && e)) ^^ (b ^^ (d && e)))) _ _ _ _ _

theorem perm_xor {d : ℕ} (ms : List (Move d)) (i j : Code d) :
    perm ms (xor i j) = xor (perm ms i) (perm ms j) := by
  induction ms generalizing i j with
  | nil => rfl
  | cons m ms ih =>
    change perm ms (next (xor i j) m) = xor (perm ms (next i m)) (perm ms (next j m))
    rw [next_xor, ih]

theorem slice_xor {d : ℕ} (e offset : ℕ) (x y : Code d) :
    fromNat e ((xor x y).val >>> offset) =
      xor (fromNat e (x.val >>> offset)) (fromNat e (y.val >>> offset)) := by
  apply Fin.ext
  change ((x.val ^^^ y.val) >>> offset) % 2^e = _
  rw [Nat.shiftRight_xor_distrib, Nat.xor_mod_two_pow]
  rfl

private def linearize {d e : ℕ} (f : Code d → Code e)
    (hf : ∀ x y, f (xor x y) = xor (f x) (f y)) : Cube d →ₗ[Bit] Cube e where
  toFun x := vector (f (word x))
  map_add' x y := by rw [Codes.word_add,hf,Codes.vector_xor]
  map_smul' a x := by
    have h : vector (f (word (0 : Cube d))) = 0 := by
      have step : vector (f (word (0 : Cube d))) + vector (f (word (0 : Cube d))) =
          vector (f (word (0 : Cube d))) + 0 := by
        rw [← Codes.vector_xor, ← hf, ← Codes.word_add, add_zero, add_zero]
      exact add_left_cancel step
    rcases bit_cases a with rfl | rfl <;> simp [h]

theorem equal_of_unit {d e : ℕ} (f g : Code d → Code e)
    (hf : ∀ x y, f (xor x y) = xor (f x) (f y))
    (hg : ∀ x y, g (xor x y) = xor (g x) (g y))
    (eq : ∀ i : Fin d, f (unit i) = g (unit i)) (x : Code d) : f x = g x := by
  let F := linearize f hf
  let G := linearize g hg
  have h (i : Fin d) : F (coordinate i) = G (coordinate i) := by
    change vector (f (word (coordinate i))) = vector (g (word (coordinate i)))
    rw [Codes.word_coordinate, eq]
  have all (z : Cube d) : F z = G z := by
    calc
      _ = F (∑ i, z i • coordinate i) := congrArg F (sum_coordinates z).symm
      _ = G (∑ i, z i • coordinate i) := by simp only [map_sum, map_smul, h]
      _ = _ := congrArg G (sum_coordinates z)
  apply Codes.vector_injective
  have hit := all (vector x)
  change vector (f (word (vector x))) = vector (g (word (vector x))) at hit
  rwa [Codes.word_vector] at hit

end Levine.LocalDoubleCut.Grid
