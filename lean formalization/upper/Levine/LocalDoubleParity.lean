import Levine.PhysicalCutMaskColumns

/-! A packed incidence table can be built by doubling. This lemma
handles every row length at once. It avoids comparing every pair of
a cut and a normal when verifying the large rank-six table. -/
namespace Levine.LocalDoubleCut.Parity
open SevenProduct PhysicalCutMasks
open private packed_append from Levine.PhysicalCutMaskColumns

/-- The upper half repeats the lower half or flips each bit. -/
def bits (x : ℕ) : ℕ → ℕ
  | 0 => 1
  | d+1 =>
    let lo := bits x d
    let hi := if x.testBit d then (2^(2^d)-1) ^^^ lo else lo
    2^(2^d) * hi + lo

/-- The same construction in signed base 2³². -/
def lanes (x : ℕ) : ℕ → ℤ
  | 0 => 1
  | d+1 =>
    let lo := lanes x d
    let hi := if x.testBit d then (Packed.ones (2^d) : ℤ) - lo else lo
    lo + (Packed.wordBase:ℤ)^(2^d) * hi

private theorem bits_lt (x d : ℕ) : bits x d < 2^(2^d) := by
  induction d with
  | zero => rw [bits]; decide
  | succ d ih =>
    let n := 2^d
    let hi := if x.testBit d then (2^n-1) ^^^ bits x d else bits x d
    have bound : hi < 2^n := by
      unfold hi
      split
      · exact Nat.xor_lt_two_pow (Nat.sub_lt (Nat.two_pow_pos _) (by decide)) ih
      · exact ih
    rw [pow_succ, Nat.mul_two, pow_add]
    change 2^n * hi + bits x d < 2^n * 2^n
    exact (Nat.add_lt_add_left ih (2^n * hi)).trans_le
      (by rw [←Nat.mul_succ]; exact Nat.mul_le_mul_left _ bound)

private theorem halves (n : ℕ) (f : ℕ → ℤ) :
    Packed.vector (fun i : Fin (n+n) => f i.val) =
      Packed.vector (fun i : Fin n => f i.val) +
      (Packed.wordBase:ℤ)^n * Packed.vector (fun i : Fin n => f (n+i.val)) := by
  unfold Packed.vector
  rw [List.ofFn_add, packed_append, List.length_ofFn]
  rfl

theorem lanes_eq (x d : ℕ) :
    lanes x d = Packed.vector (fun i : Fin (2^d) => switch (bits x d) i.val) := by
  induction d with
  | zero => rw [lanes,bits]; decide
  | succ d ih =>
    let n := 2^d
    let low := fun i : Fin n => switch (bits x d) i.val
    let f := switch (bits x (d+1))
    have left : (fun i : Fin n => f i.val) = low := by
      funext i
      dsimp only [f,low,switch]
      rw [bits,Nat.testBit_two_pow_mul_add _ (bits_lt x d), if_pos i.isLt]
    have right : (fun i : Fin n => f (n+i.val)) =
        (if x.testBit d then (fun i => 1 - low i) else low) := by
      funext i
      have h : n + i.val - 2^d = i.val := Nat.add_sub_cancel_left _ _
      have ge : ¬ n + i.val < 2^d := Nat.not_lt.mpr (Nat.le_add_right _ _)
      dsimp only [f,low,switch]
      rw [bits,Nat.testBit_two_pow_mul_add _ (bits_lt x d),if_neg ge,h]
      cases x.testBit d <;> cases hi : (bits x d).testBit i.val <;>
        simp [Nat.testBit_xor, Nat.testBit_two_pow_sub_one, show i.val < 2^d from i.isLt,hi]
    have joined := halves n f
    rw [left,right] at joined
    rw [show 2^(d+1) = n+n by rw [pow_succ,Nat.mul_two]]
    refine Eq.trans ?_ joined.symm
    rw [lanes,ih]
    cases x.testBit d <;> simp only [Bool.false_eq_true, if_false, if_true]
    · rfl
    · rw [Packed.vector_sub, Packed.constant, one_mul]

end Levine.LocalDoubleCut.Parity
