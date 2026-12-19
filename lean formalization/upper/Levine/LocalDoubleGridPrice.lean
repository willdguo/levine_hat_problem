import Levine.LocalDoubleGrid

/-! Four nonnegative summands of at most thirty bits fit in a 32-bit
digit. Their sum reaches the high bit exactly when a signed price
pays for the corresponding pair of normals. -/
namespace Levine.LocalDoubleCut.Grid

open ChartWalsh SevenProduct.Packed PhysicalCutMasks LocalStarPrice GraphicMinor
open private shifted fits small read_shifted digit_constant from Levine.LocalDoubleSpectrumRoute

set_option maxHeartbeats 1100000

private def Short (d w b : ℕ) := ∀ i : Codes.Code d, digit w i.val < b

private theorem add {d v w a b : ℕ} (hv : Short d v a) (hw : Short d w b)
    (h : a+b ≤ wordBase) : Short d (v+w) (a+b) ∧
      ∀ i : Codes.Code d, digit (v+w) i.val = digit v i.val + digit w i.val := by
  have eq (i : Codes.Code d) : digit (v+w) i.val = digit v i.val + digit w i.val := by
    apply Lanes.digit_add
    intro j hj
    let u : Codes.Code d := ⟨j,lt_of_le_of_lt hj i.isLt⟩
    exact (Nat.add_lt_add (hv u) (hw u)).trans_le h
  refine ⟨fun i => ?_, eq⟩
  rw [eq]
  exact Nat.add_lt_add (hv i) (hw i)

variable {r : ℕ}

private def compareAll (m : Layout r) (s u : Label) (t : ℕ) (c : ℤ) :=
  let v := shifted (r+4) t
  if fits (r+4) t && decide (0 ≤ c ∧ c < 1073741824) then
    (first m v s + second m v u) + (third m v s u + c.toNat * ones (2^(2*r)))
  else 0

private theorem compare_ok {m : Layout r} (hm : Correct m) (s u : Label)
    (t : ℕ) (c : ℤ) (i : Index r)
    (ok : (compareAll m s u t c).testBit (32*i.val+31) = true) :
    536870912 ≤ readBudget t (cell s (row i)).val + readBudget t (cell u (col i)).val +
      readBudget t (Codes.xor (cell s (row i)) (cell u (col i))).val + c := by
  unfold compareAll at ok
  split at ok
  · rename_i h
    obtain ⟨hf,hc⟩ := Bool.and_eq_true_iff.mp h
    obtain ⟨lo,hi⟩ := of_decide_eq_true hc
    let v := shifted (r+4) t
    have ha : Short (2*r) (first m v s) 1073741824 := by
      intro j
      rw [first_read hm]
      exact small hf _
    have hb : Short (2*r) (second m v u) 1073741824 := by
      intro j
      rw [second_read hm]
      exact small hf _
    have hg : Short (2*r) (third m v s u) 1073741824 := by
      intro j
      rw [third_read hm]
      exact small hf _
    have lim : c.toNat < wordBase := by unfold wordBase; omega
    have hd : Short (2*r) (c.toNat * ones (2^(2*r))) 1073741824 := by
      intro j
      rw [digit_constant lim]
      omega
    obtain ⟨left,e₁⟩ := add ha hb (by decide)
    obtain ⟨right,e₂⟩ := add hg hd (by decide)
    have e := (add left right (by decide)).2 i
    let z := (first m v s + second m v u) + (third m v s u + c.toNat * ones (2^(2*r)))
    have bit : (digit z i.val).testBit 31 = true := by
      rw [Lanes.digit_bit, decide_eq_true (by decide : 31 < 32), Bool.true_and]
      exact ok
    have bound : 2^31 ≤ digit z i.val := by
      by_contra! h'
      rw [Nat.testBit_lt_two_pow h'] at bit
      contradiction
    unfold z at bound
    rw [e,e₁,e₂,first_read hm,second_read hm,third_read hm,digit_constant lim] at bound
    rw [read_shifted hf,read_shifted hf,read_shifted hf]
    unfold v at bound
    omega
  · simp at ok

def payment (m : Layout r) (w : Receipt r) (p q : ℕ) (s u : Label) : List ℕ → ℕ
  | [] => 0
  | h::tail =>
    let mask := match w.prices[h]? with
      | none => 0
      | some z =>
        let c := 536870912 - 2 * fee p q z.1 - readBudget z.2 0
        compareAll m s u z.2 c
    mask ||| payment m w p q s u tail

theorem paid_of_bit {m : Layout r} (hm : Correct m) (w : Receipt r) (p q : ℕ)
    (s u : Label) (g : Geometry r) (i : Index r)
    (early : List ℕ) (ok : (payment m w p q s u early).testBit (32*i.val+31) = true) :
    paid g w p q (cell s (row i),cell u (col i)) = true := by
  induction early with
  | nil => simp [payment] at ok
  | cons h tail ih =>
    rw [payment, Nat.testBit_or] at ok
    rcases Bool.or_eq_true_iff.mp ok with now|later
    · cases eq : w.prices[h]? with
      | none => simp [eq] at now
      | some z =>
        simp only [eq] at now
        have good := compare_ok hm s u _ _ i now
        apply Bool.or_eq_true_iff.mpr
        left
        refine List.any_eq_true.mpr ⟨z, List.mem_of_getElem? eq, ?_⟩
        apply decide_eq_true
        dsimp only
        omega
    · exact ih later

end Levine.LocalDoubleCut.Grid
