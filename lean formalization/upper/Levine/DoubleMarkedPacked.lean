import Levine.DoubleMarkedBounds
import Levine.PackedComparison

/-! Each level stores one minimum per residue class. Repeating these
fields in order lets the kernel compare a whole level with the original
hyperplane prices in a single subtraction. -/
namespace Levine.DoubleMarkedBounds
open PhysicalCutMasks SevenProduct.Packed

def packedValid (r : ℕ) (tables : Tables) (floors : Floors) :=
  tables.all fun t => (List.range r).all fun d =>
    let x := floors t.1 d
    decide (x < wordBase ^ width d) &&
      below (2^(r+4)) (repeatFields (width d) x (2^(r-d))) t.2

private theorem read (x i : ℕ) : readBudget x i = (digit x i : ℤ) - marker := by
  simp only [readBudget, Nat.shiftRight_eq_div_pow, pow_mul, digit]
  rfl

theorem valid_of_packed {r : ℕ} {ts : Tables} {fs : Floors}
    (ok : packedValid r ts fs = true) : valid r ts fs = true := by
  refine List.all_eq_true.mpr fun t ht => List.all_eq_true.mpr fun d hd =>
    List.all_eq_true.mpr fun i _ => decide_eq_true ?_
  have h := List.all_eq_true.mp (List.all_eq_true.mp ok t ht) d hd
  obtain ⟨small, pass⟩ := Bool.and_eq_true_iff.mp h
  have b := SevenProduct.Packed.digit_le pass i.isLt
  have count : width d * 2^(r-d) = 2^(r+4) := by
    have := List.mem_range.mp hd
    rw [width, ← pow_add, show 4+d+(r-d) = r+4 by omega]
  rw [repeat_digit (of_decide_eq_true small) _ _ (i.isLt.trans_eq count.symm)] at b
  rw [read, read]
  exact sub_le_sub (Int.ofNat_le.mpr b) le_rfl

def packedTest (r : ℕ) (ts : Tables) (fs : Floors) :=
  packedValid r ts fs && (List.finRange 67).all (fun a => row r ts fs (FourSubspaces.basis a))

theorem test_of_packed {r : ℕ} {ts : Tables} {fs : Floors}
    (ok : packedTest r ts fs = true) : test r ts fs = true := by
  obtain ⟨a,b⟩ := Bool.and_eq_true_iff.mp ok
  exact Bool.and_eq_true_iff.mpr ⟨valid_of_packed a,b⟩

end Levine.DoubleMarkedBounds
