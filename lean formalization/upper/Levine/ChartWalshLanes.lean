import Levine.SevenProductPacked

/-! We apply the Walsh transform to all entries in a packed table at once.
Each entry occupies 32 bits. The two parts of a signed table are kept
separate, so an upper bound on each digit suffices to exclude carries. -/

namespace Levine.ChartWalsh.Lanes
open SevenProduct.Packed

/-- Repeat the bottom block of width 2^w a total of 2^n times. -/
def tile (w a : ℕ) : ℕ → ℕ
  | 0 => a
  | n+1 =>
    let x := tile w a n
    let width := 2^(w+n)
    (x % 2^width) ||| (x <<< width)

theorem tile_bit (w a n i : ℕ) (hi : i < 2^(w+n)) :
    (tile w a n).testBit i = a.testBit (i % 2^w) := by
  induction n generalizing i with
  | zero => rw [Nat.add_zero] at hi; rw [tile, Nat.mod_eq_of_lt hi]
  | succ n ih =>
    rw [← Nat.add_assoc, pow_succ] at hi
    rw [tile, Nat.testBit_or, Nat.testBit_mod_two_pow, Nat.testBit_shiftLeft]
    by_cases h : i < 2^(w+n)
    · simp only [decide_eq_true h, Bool.true_and, Nat.not_le.mpr h, decide_false,
        Bool.false_and, Bool.or_false, ih _ h]
    · have ge : i ≥ 2^(w+n) := Nat.le_of_not_lt h
      have eq : (i-2^(w+n)) % 2^w = i % 2^w := by
        conv => rhs; rw [← Nat.sub_add_cancel ge, pow_add, Nat.add_mul_mod_self_left]
        rw [pow_add]
      simp only [h, decide_false, Bool.false_and, decide_eq_true ge, Bool.true_and,
        Bool.false_or, ih _ (by omega : i-2^(w+n) < 2^(w+n)), eq]

/-- Low halves of the successive pairs of blocks along axis j. -/
def low (d j : ℕ) := tile (j+5+1) (2^(2^(j+5))-1) (d-(j+1))

private theorem lower_half (i j : ℕ) :
    decide (i % 2^(j+1) < 2^j) = !i.testBit j := by
  have h : (i % 2^(j+1)).testBit j = i.testBit j := by
    simp [Nat.testBit_mod_two_pow]
  rw [← h, Nat.testBit_eq_decide_div_mod_eq]
  have bound : i % 2^(j+1) < 2^j * 2 := by
    rw [← pow_succ]
    exact Nat.mod_lt _ (by positivity)
  have small : i % 2^(j+1) / 2^j < 2 :=
    (Nat.div_lt_iff_lt_mul (by positivity)).mpr (by rw [Nat.mul_comm]; exact bound)
  have iff : i % 2^(j+1) / 2^j < 1 ↔ i % 2^(j+1) < 2^j := by
    rw [Nat.div_lt_iff_lt_mul (by positivity), one_mul]
  simp only [← iff, Nat.mod_eq_of_lt small]
  by_cases one : i % 2^(j+1) / 2^j = 1 <;> simp [one] <;> omega

theorem low_bit {d j i b : ℕ} (hj : j < d) (hi : i < 2^d) (hb : b < 32) :
    (low d j).testBit (32*i+b) = !i.testBit j := by
  have bound : 32*i+b < 2^(j+5+1+(d-(j+1))) := by
    rw [show j+5+1+(d-(j+1)) = 5+d by omega, pow_add]
    change 32*i+b < 32*2^d
    omega
  rw [low, tile_bit _ _ _ _ bound, Nat.testBit_two_pow_sub_one, lower_half]
  change (!(2^5*i+b).testBit (j+5)) = _
  rw [Nat.testBit_two_pow_mul_add i (show b < 2^5 from hb), if_neg (by omega)]
  simp

theorem digit_bit (x i b : ℕ) :
    (digit x i).testBit b = (decide (b < 32) && x.testBit (32*i+b)) := by
  change ((x / (2^32)^i) % 2^32).testBit b = _
  rw [← pow_mul, Nat.testBit_mod_two_pow, Nat.testBit_div_two_pow, Nat.add_comm b]

/-- A selection of whole digits by the value of one address bit. -/
def blend (d j x y : ℕ) :=
  let m := low d j
  (m &&& x) ||| (y ^^^ (m &&& y))

theorem blend_digit {d j i : ℕ} (hj : j < d) (hi : i < 2^d) (x y : ℕ) :
    digit (blend d j x y) i = if i.testBit j then digit y i else digit x i := by
  apply Nat.eq_of_testBit_eq
  intro b
  cases h : i.testBit j <;> by_cases hb : b < 32 <;>
    simp [digit_bit, blend, h, hb, Nat.testBit_or, Nat.testBit_and, Nat.testBit_xor,
      low_bit hj hi]

theorem digit_add (x y i : ℕ)
    (safe : ∀ j ≤ i, digit x j + digit y j < wordBase) :
    digit (x+y) i = digit x i + digit y i := by
  induction i generalizing x y with
  | zero =>
    have h := safe 0 (by omega)
    simp only [digit, pow_zero, Nat.div_one] at *
    rw [Nat.add_mod, Nat.mod_eq_of_lt h]
  | succ i ih =>
    have h := safe 0 (by omega)
    simp only [digit, pow_zero, Nat.div_one, wordBase] at h
    have eq : (x+y)/wordBase = x/wordBase + y/wordBase := by
      unfold wordBase
      omega
    rw [digit_succ, digit_succ x, digit_succ y, eq]
    exact ih _ _ fun j hj => by
      rw [← digit_succ, ← digit_succ]
      exact safe _ (by omega)


theorem right_digit (x i k : ℕ) :
    digit (x >>> (32*k)) i = digit x (k+i) := by
  apply Nat.eq_of_testBit_eq
  intro b
  rw [digit_bit, digit_bit, Nat.testBit_shiftRight,
    show 32*k+(32*i+b)=32*(k+i)+b by omega]

theorem left_digit (x i k : ℕ) (h : k ≤ i) :
    digit (x <<< (32*k)) i = digit x (i-k) := by
  apply Nat.eq_of_testBit_eq
  intro b
  rw [digit_bit, digit_bit, Nat.testBit_shiftLeft,
    decide_eq_true (by omega : 32*i+b ≥ 32*k), Bool.true_and,
    show 32*i+b-32*k = 32*(i-k)+b by omega]

def restricted (d x : ℕ) := (x &&& tile 5 (2^22-1) d) == x

theorem digit_lt {d x : ℕ} (h : restricted d x = true) {i : ℕ} (hi : i < 2^d) :
    digit x i < 2^22 := by
  apply Nat.lt_pow_two_of_testBit
  intro b hb
  rw [digit_bit]
  by_cases small : b < 32
  · have bound : 32*i+b < 2^(5+d) := by
      rw [pow_add]
      change 32*i+b < 32*2^d
      omega
    have hm : (32*i+b) % 2^5 = b := by
      change (32*i+b) % 32 = b
      rw [Nat.mul_add_mod, Nat.mod_eq_of_lt small]
    have read := congrArg (fun v : ℕ => v.testBit (32*i+b)) (beq_iff_eq.mp h)
    simp only [Nat.testBit_and, tile_bit _ _ _ _ bound, hm,
      Nat.testBit_two_pow_sub_one, Nat.not_lt.mpr hb, decide_false, Bool.and_false] at read
    rw [← read, Bool.and_false]
  · simp [small]

end Levine.ChartWalsh.Lanes
