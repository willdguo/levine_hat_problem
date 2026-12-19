import Levine.SevenProductPacked
import Batteries.Tactic.OpenPrivate

/-! A comparison of two vectors of unsigned 32-bit integers can be
checked by subtracting once. A borrow across a field boundary changes
the exclusive-or of the three bits immediately above that boundary.
The same comparison applies to biased signed integers. -/
namespace Levine.SevenProduct.Packed
open private bits_false from Levine.SevenProductPacked

def below (n x y : ℕ) : Bool :=
  decide (x ≤ y) && ((((x ^^^ y ^^^ (y - x)) >>> 1) &&& guard n) == 0)

private theorem noCarry (x z k : ℕ)
    (h : (x ^^^ (x+z) ^^^ z).testBit k = false) : x % 2^k ≤ (x+z) % 2^k := by
  have pos : 0 < 2^k := by positivity
  have small : x % 2^k + z % 2^k < 2^k := by
    by_contra! bad
    rw [Nat.testBit_xor, Nat.testBit_xor, Nat.testBit_eq_decide_div_mod_eq,
      Nat.testBit_eq_decide_div_mod_eq, Nat.testBit_eq_decide_div_mod_eq,
      Nat.add_div pos, if_pos bad] at h
    by_cases hx : x / 2^k % 2 = 1 <;> by_cases hz : z / 2^k % 2 = 1 <;>
      simp [hx, hz] at h <;> omega
  rw [Nat.add_mod, Nat.mod_eq_of_lt small]
  omega

theorem digit_le {n x y : ℕ} (check : below n x y = true) {i : ℕ} (hi : i < n) :
    digit x i ≤ digit y i := by
  simp only [below, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at check
  obtain ⟨le, ok⟩ := check
  obtain ⟨z, rfl⟩ := Nat.exists_eq_add_of_le le
  rw [Nat.add_sub_cancel_left] at ok
  have h := bits_false ok i hi
  rw [Nat.testBit_shiftRight, show 1 + (32*i+31) = 32*(i+1) by omega] at h
  have b := noCarry x z _ h
  rw [pow_mul, pow_succ] at b
  change x % (wordBase^i * wordBase) ≤ (x+z) % (wordBase^i * wordBase) at b
  simpa only [Nat.mod_mul_right_div_self] using Nat.div_le_div_right (c := wordBase^i) b

def repeatFields (w x : ℕ) : ℕ → ℕ
  | 0 => 0
  | n+1 => x + wordBase^w * repeatFields w x n

theorem repeat_digit {w x : ℕ} (small : x < wordBase^w) (n i : ℕ) (h : i < w*n) :
    digit (repeatFields w x n) i = digit x (i % w) := by
  induction n generalizing i with
  | zero => simp at h
  | succ n ih =>
    rw [repeatFields]
    by_cases early : i < w
    · rw [Nat.mod_eq_of_lt early, digit, digit, ← Nat.mod_mul_right_div_self,
        ← Nat.mod_mul_right_div_self, ← pow_succ]
      have div : wordBase^(i+1) ∣ wordBase^w := pow_dvd_pow _ early
      rw [Nat.add_mod, Nat.mod_eq_zero_of_dvd (dvd_mul_of_dvd_left div _),
        Nat.add_zero, Nat.mod_mod]
    · have ge : w ≤ i := by omega
      rw [Nat.mul_succ] at h
      have tail : i-w < w*n := by omega
      have shift : digit (x + wordBase^w * repeatFields w x n) i =
          digit (repeatFields w x n) (i-w) := by
        have power : wordBase^i = wordBase^w * wordBase^(i-w) := by
          rw [← pow_add, Nat.add_sub_of_le ge]
        have pos : 0 < wordBase^w := Nat.pow_pos (by decide)
        rw [digit, digit, power, ← Nat.div_div_eq_div_mul, Nat.add_mul_div_left _ _ pos,
          Nat.div_eq_of_lt small, zero_add]
      rw [shift, ih _ tail, Nat.mod_eq_sub_mod ge |>.symm]

end Levine.SevenProduct.Packed
