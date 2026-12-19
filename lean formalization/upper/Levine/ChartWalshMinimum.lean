import Levine.ChartWalshLanes
import Mathlib.Data.Nat.Bitwise

/-! Reduce a packed table to the minimum on each residue class. The two
halves are compared in parallel. The high bit in each 32-bit field is
reserved for the result of the comparison. -/

namespace Levine.ChartWalsh.Lanes
open SevenProduct.Packed

theorem digit_and (x y i : ℕ) : digit (x &&& y) i = digit x i &&& digit y i := by
  apply Nat.eq_of_testBit_eq
  intro b
  simp only [digit_bit, Nat.testBit_and]
  cases decide (b < 32) <;> simp

theorem digit_xor (x y i : ℕ) : digit (x ^^^ y) i = digit x i ^^^ digit y i := by
  apply Nat.eq_of_testBit_eq
  intro b
  simp only [digit_bit, Nat.testBit_xor]
  cases decide (b < 32) <;> simp

theorem digit_sub (x y i : ℕ) (le : y ≤ x)
    (safe : ∀ j ≤ i, digit y j ≤ digit x j) :
    digit (x-y) i = digit x i - digit y i := by
  induction i generalizing x y with
  | zero =>
    have h := safe 0 (by omega)
    simp only [digit, pow_zero, Nat.div_one, wordBase] at *
    omega
  | succ i ih =>
    have h := safe 0 (by omega)
    simp only [digit, pow_zero, Nat.div_one, wordBase] at h
    have eq : (x-y)/wordBase = x/wordBase - y/wordBase := by
      unfold wordBase
      omega
    rw [digit_succ, digit_succ x, digit_succ y, eq]
    exact ih _ _ (Nat.div_le_div_right le) fun j hj => by
      rw [← digit_succ, ← digit_succ]
      exact safe _ (by omega)

theorem tile_digit (d v i : ℕ) (hi : i < 2^d) (hv : v < wordBase) :
    digit (tile 5 v d) i = v := by
  apply Nat.eq_of_testBit_eq
  intro b
  rw [digit_bit]
  by_cases small : b < 32
  · have bound : 32*i+b < 2^(5+d) := by
      rw [pow_add]
      change 32*i+b < 32*2^d
      omega
    have hm : (32*i+b) % 2^5 = b := by
      change (32*i+b) % 32 = b
      rw [Nat.mul_add_mod, Nat.mod_eq_of_lt small]
    rw [tile_bit _ _ _ _ bound, hm, decide_eq_true small, Bool.true_and]
  · have hvb : v < 2^b := lt_of_lt_of_le hv (Nat.pow_le_pow_right
      (n:=2) (by decide) (by omega : 32 ≤ b))
    simp [small, Nat.testBit_lt_two_pow hvb]

private theorem shift_le (x k : ℕ) : x >>> k ≤ x := by
  rw [Nat.shiftRight_eq_div_pow]
  exact Nat.div_le_self _ _

def flags (d z : ℕ) := z &&& tile 5 marker (d+1)

theorem flags_digit (d z i : ℕ) (hi : i < 2^(d+1)) :
    digit (flags d z) i = if (digit z i).testBit 31 then marker else 0 := by
  rw [flags, digit_and, tile_digit _ _ _ hi (by decide)]
  change digit z i &&& 2^31 = _
  rw [Nat.and_two_pow]
  cases (digit z i).testBit 31 <;> decide

private theorem shifted_flag (d z i : ℕ) (hi : i < 2^d) :
    digit (flags d z >>> 31) i = if (digit z i).testBit 31 then 1 else 0 := by
  apply Nat.eq_of_testBit_eq
  intro b
  rw [digit_bit, Nat.testBit_shiftRight]
  have larger : i+1 < 2^(d+1) := by rw [pow_succ]; omega
  cases b with
  | zero =>
    rw [show 31+(32*i+0)=32*i+31 by omega]
    have h := digit_bit (flags d z) i 31
    rw [flags_digit _ _ _ (by omega : i < 2^(d+1))] at h
    simp only [show 31 < 32 by decide, decide_true, Bool.true_and] at h
    rw [← h]
    cases (digit z i).testBit 31 <;> decide
  | succ b =>
    have one : Nat.testBit 1 (b+1) = false := Nat.testBit_lt_two_pow (Nat.one_lt_two_pow (by omega))
    cases hb : decide (b+1 < 32) with
    | false => cases (digit z i).testBit 31 <;> simp [one]
    | true =>
      have small := of_decide_eq_true hb
      have hn := digit_bit (flags d z) (i+1) b
      rw [flags_digit _ _ _ larger, decide_eq_true (by omega : b < 32), Bool.true_and] at hn
      rw [show 31+(32*i+(b+1))=32*(i+1)+b by omega, ← hn]
      have zero : marker.testBit b = false := by
        change ((2:ℕ)^31).testBit b = _
        exact Nat.testBit_two_pow_of_ne (by omega)
      cases (digit z (i+1)).testBit 31 <;> cases (digit z i).testBit 31 <;> simp [zero, one]

def pick (d z : ℕ) :=
  let f := flags d z
  f - (f >>> 31)

theorem pick_digit (d z i : ℕ) (hi : i < 2^d) :
    digit (pick d z) i = if (digit z i).testBit 31 then marker-1 else 0 := by
  have cmp (j : ℕ) (hj : j ≤ i) : digit (flags d z >>> 31) j ≤ digit (flags d z) j := by
    rw [shifted_flag d z j (by omega), flags_digit _ _ _ (by rw [pow_succ]; omega)]
    split <;> decide
  rw [pick, digit_sub _ _ _ (shift_le _ _) cmp, shifted_flag d z i hi,
    flags_digit _ _ _ (by rw [pow_succ]; omega)]
  split <;> rfl

def lower (x y mask : ℕ) := x ^^^ ((x ^^^ y) &&& mask)

private theorem lower_digit (x y i d z : ℕ) (hi : i < 2^d)
    (hx : digit x i < marker) (hy : digit y i < marker) :
    digit (lower x y (pick d z)) i =
      if (digit z i).testBit 31 then digit y i else digit x i := by
  simp only [lower, digit_xor, digit_and, pick_digit d z i hi]
  split
  · have lt : digit x i ^^^ digit y i < 2^31 := Nat.xor_lt_two_pow hx hy
    rw [show marker = 2^31 by rfl, Nat.and_two_pow_sub_one_of_lt_two_pow lt, ← Nat.xor_assoc, Nat.xor_self, Nat.zero_xor]
  · simp

def halfMin (d x : ℕ) :=
  let y := x >>> (32*2^d)
  let z := x + tile 5 marker d - y
  lower x y (pick d z)

theorem halfMin_digit (d x i : ℕ) (hi : i < 2^d)
    (small : ∀ j < 2^(d+1), digit x j < marker) :
    digit (halfMin d x) i = min (digit x i) (digit x (2^d+i)) := by
  let y := x >>> (32*2^d)
  have hh (j : ℕ) (hj : j < 2^d) : digit x j < marker ∧ digit y j < marker := by
    dsimp [y]
    rw [right_digit]
    constructor <;> apply small <;> rw [pow_succ] <;> omega
  have add (j : ℕ) (hj : j < 2^d) :
      digit (x + tile 5 marker d) j = digit x j + marker := by
    rw [digit_add, tile_digit _ _ _ hj (by decide)]
    intro u hu
    have h := (hh u (by omega)).1
    rw [tile_digit _ _ _ (by omega) (by decide)]
    unfold marker wordBase at *
    omega
  have sub (j : ℕ) (hj : j ≤ i) : digit y j ≤ digit (x + tile 5 marker d) j := by
    rw [add j (by omega)]
    have h := (hh j (by omega)).2
    omega
  obtain ⟨a,b⟩ := hh i hi
  have test : (digit x i + marker - digit y i).testBit 31 = decide (digit y i ≤ digit x i) := by
    rw [Nat.testBit_eq_decide_div_mod_eq, Bool.eq_iff_iff, decide_eq_true_eq, decide_eq_true_eq]
    unfold marker at *
    omega
  change digit (lower x y (pick d (x + tile 5 marker d - y))) i = _
  rw [lower_digit _ _ _ _ _ hi a b, digit_sub _ _ _ ((shift_le x _).trans (Nat.le_add_right _ _)) sub,
    add i hi, test, show digit y i = digit x (2^d+i) from right_digit _ _ _]
  simp only [decide_eq_true_eq]
  split <;> omega

end Levine.ChartWalsh.Lanes
