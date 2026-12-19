import Levine.LocalDoubleMinorTable
import Levine.ChartWalshColumns
import Levine.ChartWalshPackedSearch
import Levine.BookPairBlock

/-! The local price tester uses a hyperplane sum for every normal.
For an affine price α - β f the table follows from one Walsh transform
of f. At each normal q, twice the hyperplane sum is the sum of the
Walsh coefficients at zero and q. This includes the zero normal. -/

namespace Levine.LocalDoubleCut.Spectrum

open Anchor Quotient QuotientBridge GraphicMinor RankEight.Fourier
open PhysicalCutMasks SevenProduct ChartWalsh ChartWalshPrice.Adaptive LocalStarPrice
open private normal_reads from Levine.ChartEdgeColumns
open private constant from Levine.ChartWalshPackedSearch
open private price_eq from Levine.LocalDoubleReuse
open private charge_eq from Levine.LocalDoublePackedMinor

set_option maxHeartbeats 1200000

private theorem fill (n : ℕ) : (2^(32*n)-1)/(2^32-1) = Packed.ones n := by
  have eq : (2^32-1)*Packed.ones n + 1 = 2^(32*n) := by
    induction n with
    | zero => simp [Packed.ones]
    | succ n ih =>
      rw [Nat.mul_succ, pow_add, ← ih, Packed.ones]
      norm_num [Packed.wordBase]
      ring
  rw [← eq, Nat.add_sub_cancel, Nat.mul_div_cancel_left _ (by decide : 0 < 2^32-1)]

private theorem matrix_le (x d : ℕ) : Parity.lanes x d ≤ (Packed.ones (2^d) : ℤ) := by
  rw [Parity.lanes_eq, ← one_mul (Packed.ones (2^d) : ℤ), ← Packed.constant,
    BookPair.Block.vector_polynomial, BookPair.Block.vector_polynomial]
  refine Finset.sum_le_sum (fun i _ => mul_le_mul_of_nonneg_right ?_ (by positivity))
  unfold switch
  split <;> decide

private theorem matrix_eq (x d : ℕ) :
    (Fast.parity 32 x d : ℤ) = Parity.lanes x d := by
  induction d with
  | zero => rfl
  | succ d ih =>
    have le : Fast.parity 32 x d ≤ Packed.ones (2^d) := by
      exact_mod_cast ih.le.trans (matrix_le x d)
    rw [Fast.parity, Parity.lanes]
    rw [fill, Nat.shiftLeft_eq, pow_mul, mul_comm _ ((2^32)^(2^d))]
    cases x.testBit d <;>
      simp only [Bool.false_eq_true, if_false, if_true, Nat.cast_add, Nat.cast_mul, Nat.cast_pow,
        Nat.cast_sub le, ih]
    all_goals rfl

variable {r : ℕ}

private theorem matrix (p : Patterns r) (x : Cells r) :
    Fast.matrix x = Packed.vector (fun q : Cells r =>
      if dot (Codes.vector q) (Codes.vector x) = 0 then (1 : ℤ) else 0) := by
  rw [Fast.matrix, matrix_eq, Parity.lanes_eq]
  apply congrArg Packed.vector
  funext q
  rw [switch, ← p x, normal_reads]
  simp only [decide_eq_true_eq]
  change (if dot (Codes.vector x) (Codes.vector q) = 0 then _ else _) = _
  rw [show dot (Codes.vector x) (Codes.vector q) = dot (Codes.vector q) (Codes.vector x)
      by simp [dot, mul_comm]]

private theorem twice (p : Patterns r) (f : Cube (r+4) → ℤ) :
    2 * (∑ x : Cells r, f (Codes.vector x) * Fast.matrix x) =
      Packed.vector (fun q : Cells r => coefficient f 0 + coefficient f (Codes.vector q)) := by
  let e : Cells r ≃ Cube (r+4) :=
    ⟨Codes.vector, Codes.word, Codes.word_vector, Codes.vector_word⟩
  have coeff (q : Cube (r+4)) :
      coefficient f q = ∑ x : Cells r, character (dot q (Codes.vector x))*f (Codes.vector x) :=
    (Equiv.sum_comp e (fun z => character (dot q z)*f z)).symm
  rw [Finset.mul_sum]
  simp only [matrix p, ← Packed.vector_mul]
  rw [← Packed.vector_sum]
  apply congrArg Packed.vector
  funext q
  simp only [coeff, ← Finset.sum_add_distrib]
  apply Finset.sum_congr rfl
  intro x _
  have z : dot (0 : Cube (r+4)) (Codes.vector x) = 0 := by simp [dot]
  rw [z, character_zero, character]
  split <;> ring

private theorem trunc (n z : ℕ) :
    Packed.vector (fun i : Fin n => (Packed.digit z i.val : ℤ)) =
      (↑(z % Packed.wordBase^n) : ℤ) := by
  rw [← Packed.decode_vector n _ (Nat.mod_lt _ (by unfold Packed.wordBase; positivity))]
  apply congrArg Packed.vector
  funext i
  apply congrArg Nat.cast
  apply Nat.eq_of_testBit_eq
  intro b
  have pw : Packed.wordBase^n = 2^(32*n) := by rw [pow_mul]; rfl
  rw [Lanes.digit_bit, Lanes.digit_bit, pw, Nat.testBit_mod_two_pow]
  by_cases hb : b < 32
  · simp [show 32*i.val+b < 32*n by omega]
  · simp [hb]

private theorem singleton (d : ℕ) (v : ℤ) :
    Packed.vector (fun i : Codes.Code d => if i.val = 0 then v else 0) = v := by
  rw [BookPair.Block.vector_polynomial, Finset.sum_eq_single (0 : Codes.Code d)]
  · simp
  · intro i _ hi
    have hn : i.val ≠ 0 := fun h => hi (Fin.ext h)
    simp [hn]
  · simp

private def raw (d w : ℕ) (a b : ℤ) (q : Cube d) :=
  a - b * (Packed.digit w (encode q) : ℤ)

private theorem spectrum {d w : ℕ} (hd : d ≤ 10) (hw : Lanes.restricted d w = true)
    (a b : ℤ) (q : Cube d) :
    coefficient (raw d w a b) q =
      (if encode q = 0 then 2^d*a else 0) - b * Lanes.atWord (Lanes.run d w) q := by
  rw [Lanes.run_correct hd hw, ← constant _ _ q]
  simp only [coefficient, raw, mul_sub, Finset.sum_sub_distrib, Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intros
  ring

private def columns (d : ℕ) (u : Lanes.Pair) (a b : ℤ) : ℤ :=
  let n := 2^d
  let total := ((u.1 % Packed.wordBase : ℕ) : ℤ) - (u.2 % Packed.wordBase)
  let all := ((u.1 % Packed.wordBase^n : ℕ) : ℤ) - (u.2 % Packed.wordBase^n)
  (2^d*a-b*total)*Packed.ones n + (2^d*a-b*all)

private theorem columns_eq {d w : ℕ} (hd : d ≤ 10) (hw : Lanes.restricted d w = true)
    (a b : ℤ) :
    Packed.vector (fun q : Codes.Code d => coefficient (raw d w a b) 0 +
      coefficient (raw d w a b) (Codes.vector q)) = columns d (Lanes.run d w) a b := by
  have h0 : encode (0 : Cube d) = 0 := by simp [Quotient.encode]
  have hq (q : Codes.Code d) : encode (Codes.vector q) = q.val := by
    rw [← word_val, Codes.word_vector]
  simp only [spectrum hd hw, Lanes.atWord, h0, hq, if_true]
  rw [Packed.vector_add, Packed.constant, Packed.vector_sub, singleton,
    Packed.vector_mul, Packed.vector_sub, trunc, trunc]
  simp [columns, Packed.digit]

def fast (r w : ℕ) (a b : ℤ) :=
  ((Packed.ones (2^(r+4)):ℤ)*Packed.marker + columns (r+4) (Lanes.run (r+4) w) a b / 2).toNat

theorem fast_eq (p : Patterns r) (hd : r+4 ≤ 10) (k : ℕ) (z : Price) (w : ℕ) (a b : ℤ)
    (hw : Lanes.restricted (r+4) w = true)
    (read : ∀ x : Cells r, value z (cachedField k x) = a - b * (Packed.digit w x.val : ℤ)) :
    fast r w a b = Reuse.budget (r:=r) k z := by
  have eq := twice p (raw (r+4) w a b)
  rw [columns_eq hd hw] at eq
  have h (x : Cells r) : raw (r+4) w a b (Codes.vector x) = value z (cachedField k x) := by
    rw [raw, ← word_val, Codes.word_vector, read]
  simp only [h] at eq
  rw [Reuse.budget, price_eq, charge_eq, Reuse.matrix_eq, List.sum_ofFn, fast, ← eq]
  simp

end Levine.LocalDoubleCut.Spectrum
