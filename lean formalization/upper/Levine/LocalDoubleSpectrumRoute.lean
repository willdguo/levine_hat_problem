import Levine.LocalDoubleSpectrumWords
import Levine.LocalDoublePruned

/-! Test one price simultaneously for a whole row of normal pairs. XOR
by the first normal permutes the packed digits of the second. The high
bit of each of the resulting sums then records whether it pays. -/
namespace Levine.LocalDoubleCut.Spectrum.Route

open PhysicalCutMasks LocalStarPrice SevenProduct.Packed ChartWalsh GraphicMinor
open private repeat_eq from Levine.LocalDoubleSpectrumWords

set_option maxHeartbeats 1300000

private def shuffle (d x t : ℕ) : ℕ → ℕ
  | 0 => t
  | j+1 =>
    let u := shuffle d x t j
    if x.testBit j then Lanes.flip d j u else u

private theorem splice (x j : ℕ) :
    x % 2^(j+1) = (if x.testBit j then 2^j else 0) ^^^ (x%2^j) := by
  apply Nat.eq_of_testBit_eq
  intro b
  rcases lt_trichotomy b j with l|rfl|g
  · split <;> simp [Nat.testBit_mod_two_pow, Nat.testBit_xor,
      l, Nat.lt_succ_of_lt l, Nat.ne_of_gt l]
  · split <;> simp_all [Nat.testBit_mod_two_pow, Nat.testBit_xor]
  · split <;> simp [Nat.testBit_mod_two_pow, Nat.testBit_xor,
      Nat.not_lt.mpr g.le, Nat.not_lt.mpr g, Nat.ne_of_lt g]

private theorem read_shuffle {d : ℕ} (hd : d ≤ 10) (x t j : ℕ) (hj : j ≤ d)
    (i : Codes.Code d) :
    digit (shuffle d x t j) i.val = digit t (i.val ^^^ (x % 2^j)) := by
  induction j generalizing i with
  | zero => simp [shuffle,Nat.mod_one]
  | succ j ih =>
    rw [shuffle, splice]
    cases eq : x.testBit j
    · simp [ih (by omega : j ≤ d)]
    · have c : j < d := hj
      simp only [if_true]
      rw [Lanes.flip_digit hd ⟨j,c⟩, ih c.le]
      change digit t ((i.val ^^^ 2^j) ^^^ (x%2^j)) = _
      rw [Nat.xor_assoc]

private theorem digit_constant {d k : ℕ} (hk : k < wordBase) (i : Codes.Code d) :
    digit (k * ones (2^d)) i.val = k := by
  rw [← repeat_eq, BookPair.Block.digit_lanes _ (fun _ => hk)]

private def shifted (d t : ℕ) := t - 1610612736 * ones (2^d)

private def fits (d t : ℕ) :=
  let v := shifted d t
  (v + 1610612736 * ones (2^d) == t) && (v &&& Lanes.tile 5 (2^30-1) d == v)

variable {d t : ℕ}

private theorem small (ok : fits d t = true) (i : Codes.Code d) :
    digit (shifted d t) i.val < 1073741824 := by
  have e := beq_iff_eq.mp (Bool.and_eq_true_iff.mp ok).2
  change digit (shifted d t) i.val < 2^30
  apply Nat.lt_pow_two_of_testBit
  intro b hb
  rw [Lanes.digit_bit]
  by_cases h : b < 32
  · have bound : 32*i.val+b < 2^(5+d) := by
      rw [pow_add]
      change 32*i.val+b < 32*2^d
      omega
    have modEq : (32*i.val+b)%2^5 = b := by
      change (32*i.val+b)%32 = b
      rw [Nat.mul_add_mod, Nat.mod_eq_of_lt h]
    have z := congrArg (fun v : ℕ => v.testBit (32*i.val+b)) e
    simp only [Nat.testBit_and, Lanes.tile_bit _ _ _ _ bound, modEq,
      Nat.testBit_two_pow_sub_one, decide_eq_false (Nat.not_lt.mpr hb), Bool.and_false] at z
    simp [z.symm]
  · simp [h]

private theorem read_shifted (ok : fits d t = true) (i : Codes.Code d) :
    readBudget t i.val = (digit (shifted d t) i.val : ℤ) - 536870912 := by
  have e := beq_iff_eq.mp (Bool.and_eq_true_iff.mp ok).1
  have f (u : ℕ) : readBudget u i.val = (digit u i.val : ℤ)-marker := by
    change (((u >>> (32*i.val)) % (2^32) : ℕ):ℤ) - marker =
      ((u / (2^32)^i.val % (2^32) : ℕ):ℤ) - marker
    rw [Nat.shiftRight_eq_div_pow, pow_mul]
  have safe (j : ℕ) (hj : j ≤ i.val) :
      digit (shifted d t) j + digit (1610612736 * ones (2^d)) j < wordBase := by
    let y : Codes.Code d := ⟨j,lt_of_le_of_lt hj i.isLt⟩
    rw [digit_constant (by decide : 1610612736 < wordBase) y]
    have h := small ok y
    change digit _ j < _ at h
    unfold wordBase
    omega
  have g := Lanes.digit_add _ _ _ safe
  rw [e, digit_constant (by decide : 1610612736 < wordBase) i] at g
  rw [f,g]
  unfold marker
  omega

private def comparison (d x t : ℕ) (offset : ℤ) :=
  let v := shifted d t
  if fits d t && decide (0 ≤ offset ∧ offset ≤ 2147483648) then
    v + shuffle d x v d + offset.toNat * ones (2^d)
  else 0

private theorem comparison_ok (hd : d ≤ 10) (x y : Codes.Code d) (u : ℤ)
    (ok : (comparison d x.val t u).testBit (32*y.val+31) = true) :
    1073741824 ≤ readBudget t y.val + readBudget t (Codes.xor x y).val + u := by
  unfold comparison at ok
  split at ok
  · rename_i h
    obtain ⟨hf,ho⟩ := Bool.and_eq_true_iff.mp h
    obtain ⟨lo,hi⟩ := of_decide_eq_true ho
    let v := shifted d t
    have scan (i : Codes.Code d) :
        digit (shuffle d x.val v d) i.val = digit v (Codes.xor x i).val := by
      rw [read_shuffle hd _ _ _ le_rfl, Nat.mod_eq_of_lt x.isLt, Nat.xor_comm]
      rfl
    have first (j : ℕ) (hj : j ≤ y.val) :
        digit v j + digit (shuffle d x.val v d) j < wordBase := by
      let i : Codes.Code d := ⟨j,lt_of_le_of_lt hj y.isLt⟩
      change digit v i.val + digit _ i.val < _
      rw [scan i]
      have a := small hf i
      have b := small hf (Codes.xor x i)
      unfold v wordBase
      omega
    have digitOffset (i : Codes.Code d) : digit (u.toNat * ones (2^d)) i.val = u.toNat :=
      digit_constant (by unfold wordBase; omega) i
    have second (j : ℕ) (hj : j ≤ y.val) :
        digit (v + shuffle d x.val v d) j + digit (u.toNat * ones (2^d)) j < wordBase := by
      let i : Codes.Code d := ⟨j,lt_of_le_of_lt hj y.isLt⟩
      change digit _ i.val + digit _ i.val < _
      rw [Lanes.digit_add _ _ i.val (fun z hz => first z (hz.trans hj)), scan i, digitOffset i]
      have a := small hf i
      have b := small hf (Codes.xor x i)
      unfold v wordBase
      omega
    let p := v + shuffle d x.val v d + u.toNat * ones (2^d)
    have bit : (digit p y.val).testBit 31 = true := by
      rw [Lanes.digit_bit, decide_eq_true (by decide : 31 < 32), Bool.true_and]
      exact ok
    have bound : 2^31 ≤ digit p y.val := by
      by_contra! e
      rw [Nat.testBit_lt_two_pow e] at bit
      contradiction
    unfold p at bound
    rw [Lanes.digit_add _ _ _ second, Lanes.digit_add _ _ _ first, scan, digitOffset] at bound
    rw [read_shifted hf, read_shifted hf]
    unfold v at bound
    omega
  · simp at ok

end Levine.LocalDoubleCut.Spectrum.Route
