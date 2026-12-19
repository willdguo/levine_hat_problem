import Levine.LocalDoubleGrid

/-! Permute the addresses of any packed table, including tables
with one field for every lift of a three-dimensional image. -/

namespace Levine.LocalDoubleCut.Grid
open ChartWalsh SevenProduct.Packed GraphicMinor
open GraphicMinor.Codes (Code xor unit)

private theorem clear (x n : ℕ) (h : x.testBit n = false) :
    x ^^^ 2^n = x + 2^n := by
  have div : x / 2^n % 2 = 0 := by
    rw [Nat.testBit_eq_decide_div_mod_eq, decide_eq_false_iff_not] at h
    omega
  let y := x / 2^(n+1)
  let z := x % 2^n
  have decomp : x = 2^(n+1)*y+z := by
    have e := Nat.div_add_mod x (2^(n+1))
    rw [Nat.mod_pow_succ,div] at e
    simpa only [mul_zero,zero_mul, add_zero,zero_add] using e.symm
  have sm : z < 2^n := Nat.mod_lt _ (Nat.two_pow_pos _)
  have sm' : z < 2^(n+1) := sm.trans (Nat.pow_lt_pow_right (by decide) (by omega))
  have large : 2^n+z < 2^(n+1) := by rw [pow_succ];omega
  rw [decomp, Nat.add_assoc, Nat.add_comm z]
  apply Nat.eq_of_testBit_eq
  intro j
  rw [Nat.testBit_xor,Nat.testBit_two_pow_mul_add _ sm',Nat.testBit_two_pow_mul_add _ large]
  split
  · rename_i le
    rcases lt_or_eq_of_le (Nat.le_of_lt_succ le) with lt|rfl
    · rw [show 2^n+z = 2^n*1+z by simp,Nat.testBit_two_pow_mul_add _ sm,if_pos lt]
      simp [Nat.ne_of_gt lt]
    · rw [show 2^j+z = 2^j*1+z by simp,Nat.testBit_two_pow_mul_add _ sm,if_neg (by omega),
        Nat.testBit_lt_two_pow sm]
      simp
  · rename_i ge
    simp [show n≠j by omega]

theorem flip_any {d : ℕ} (j : Fin d) (t : ℕ) (i : Code d) :
    digit (Lanes.flip d j.val t) i.val = digit t (xor i (unit j)).val := by
  rw [Lanes.flip, Lanes.blend_digit j.isLt i.isLt]
  change _ = digit t (i.val ^^^ 2^j.val)
  cases h : i.val.testBit j.val
  · rw [if_neg (by decide : ¬false = true), Lanes.right_digit, clear _ _ h,Nat.add_comm]
  · have off : (i.val ^^^ 2^j.val).testBit j.val = false := by simp [h]
    have e := clear _ _ off
    rw [Nat.xor_assoc,Nat.xor_self,Nat.xor_zero] at e
    rw [if_pos rfl,Lanes.left_digit _ _ _ (by omega : 2^j.val ≤ i.val),
      show i.val - 2^j.val = i.val ^^^ 2^j.val by omega]

open private run next from Levine.LocalDoubleGrid

theorem run_any {d : ℕ} (ms : List (Move d)) (t : ℕ) (i : Code d) :
    digit (run ms t) i.val = digit t (perm ms i).val := by
  induction ms generalizing i with
  | nil => rfl
  | cons m ms ih =>
    change digit (Lanes.blend d m.1.val (run ms t) (Lanes.flip d m.2.val (run ms t))) i.val =
      digit t (perm ms (next i m)).val
    rw [Lanes.blend_digit m.1.isLt i.isLt, flip_any m.2, next]
    split <;> exact ih _

end Levine.LocalDoubleCut.Grid
