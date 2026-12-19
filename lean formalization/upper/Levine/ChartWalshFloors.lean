import Levine.ChartWalshFold
import Levine.LocalDoubleSpectrum

/-! Simultaneous lower bounds on Walsh coefficients. Positive and
negative parts of the transformed table are checked before converting
the differences to nonnegative scores with an offset. -/

namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel

open Anchor Quotient GraphicMinor RankEight.Fourier SevenProduct.Packed
open PhysicalCutMasks.Exterior ChartWalsh ChartWalsh.Lanes
open private trunc singleton raw spectrum from Levine.LocalDoubleSpectrum

set_option maxHeartbeats 750000

def bias : ℤ := 536870912

/-- A shift may leave bits beyond the last entry. The transform reads
only the bottom 2^d fields. Apply the range test to these same fields. -/
def narrow (d x : ℕ) :=
  let y := x % 2^(32*2^d)
  (y &&& tile 5 (2^26-1) d) == y

private theorem narrow_digit {d x : ℕ} (h : narrow d x = true) (i : Codes.Code d) :
    digit x i.val < 2^26 := by
  have e := congrArg (fun z => digit z i.val) (beq_iff_eq.mp h)
  dsimp only at e
  rw [digit_and, digit_clip i.isLt, tile_digit _ _ _ i.isLt (by decide)] at e
  rw [← e]
  exact Nat.and_lt_two_pow _ (Nat.sub_lt (Nat.two_pow_pos 26) (by decide))

def ready (r : ℕ) (c : Certificate) :=
  let d := r+4
  let u := run d c.upper
  decide (d ≤ 10) && restricted d c.upper &&
    decide (2^d*(16*c.mass) ≤ 134217728) && narrow d u.1 && narrow d u.2

def scores (r : ℕ) (c : Certificate) : ℕ :=
  let d := r+4
  let n := 2^d
  let u := run d c.upper
  let total := ((u.1 % wordBase^n : ℕ) : ℤ) - ((u.2 % wordBase^n : ℕ) : ℤ)
  (bias*ones n + (2^d*(16*(c.mass:ℤ)) - 5*total)).toNat

private def value (r : ℕ) (c : Certificate) (i : Codes.Code (r+4)) : ℤ :=
  let u := run (r+4) c.upper
  bias + ((if i.val = 0 then 2^(r+4)*(16*(c.mass:ℤ)) else 0) -
    5*((digit u.1 i.val:ℤ)-digit u.2 i.val))

private theorem value_code (r : ℕ) (c : Certificate) :
    (vector (value r c)).toNat = scores r c := by
  unfold value
  dsimp only
  rw [vector_add, constant, vector_sub, singleton, vector_mul, vector_sub, trunc, trunc]
  simp only [scores]

private theorem value_bound {r : ℕ} {c : Certificate} (h : ready r c = true)
    (i : Codes.Code (r+4)) : 0 ≤ value r c i ∧ value r c i < marker := by
  simp only [ready, Bool.and_eq_true, decide_eq_true_eq] at h
  obtain ⟨⟨⟨⟨_,_⟩,hm⟩,hp⟩,hn⟩ := h
  have h₁ := narrow_digit hp i
  have h₂ := narrow_digit hn i
  have h₃ : (2:ℤ)^(r+4)*(16*(c.mass:ℤ)) ≤ 134217728 := by exact_mod_cast hm
  have h₄ : 0 ≤ (2:ℤ)^(r+4)*(16*(c.mass:ℤ)) := by
    exact_mod_cast Nat.zero_le (2^(r+4)*(16*c.mass))
  simp only [value, bias, marker]
  split <;> omega

theorem read_score {r : ℕ} {c : Certificate} (h : ready r c = true)
    (i : Codes.Code (r+4)) : (digit (scores r c) i.val:ℤ) = value r c i := by
  rw [← value_code]
  apply vector_digit
  intro j
  exact ⟨(value_bound h j).1, (value_bound h j).2.trans (by decide)⟩

theorem score_coefficient {r : ℕ} {c : Certificate} (h : ready r c = true)
    (z : Cube (r+4)) :
    (digit (scores r c) (encode z):ℤ) - bias = coefficient (fun x => profit c (encode x)) z := by
  have hr := h
  simp only [ready, Bool.and_eq_true, decide_eq_true_eq] at hr
  obtain ⟨⟨⟨⟨hd,hw⟩,_⟩,_⟩,_⟩ := hr
  have spec := spectrum hd hw (16*(c.mass:ℤ)) 5 z
  rw [← word_val,read_score h]
  simp only [value, word_val, add_sub_cancel_left]
  exact spec.symm

def floors (r : ℕ) (c : Certificate) (m : ℕ) :=
  foldMin r (markMissing (r+4) m (scores r c))

def lowerAt (r : ℕ) (c : Certificate) (m : ℕ) (s : Fin 16) : ℤ :=
  (PackedSearch.read (floors r c m) s.val : ℤ) - bias

theorem lowerAt_le {r m : ℕ} {c : Certificate} (h : ready r c = true)
    (z : Cube (r+4)) (hit : m.testBit (32*encode z+30) = true) :
    lowerAt r c m (RankSeven.Ambient.syndrome (r:=r) z) ≤
      coefficient (fun x => profit c (encode x)) z := by
  have hi : encode z < 2^(r+4) := by rw [← word_val]; exact (Codes.word z).isLt
  have small (j : ℕ) (hj : j < 2^(r+4)) : digit (scores r c) j < marker := by
    have eq := read_score h ⟨j,hj⟩
    have lt := eq.trans_lt (value_bound h ⟨j,hj⟩).2
    exact_mod_cast lt
  have le := foldMin_le r (markMissing (r+4) m (scores r c)) _ hi
    (fun i ih => omit_small ih (small i ih))
  rw [omit_kept hi hit] at le
  rw [lowerAt, PackedSearch.read, ← syndrome_code, ← score_coefficient h]
  apply sub_le_sub_right
  have read : (floors r c m >>> (32*(encode z%16))) % 4294967296 =
      digit (floors r c m) (encode z%16) := by
    unfold digit wordBase
    rw [Nat.shiftRight_eq_div_pow, pow_mul]
    rfl
  rw [read]
  exact_mod_cast le

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel
