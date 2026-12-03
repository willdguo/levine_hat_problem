import Levine.BookPairRectFields
import Levine.BookPairProjectedMachine
import Levine.SevenProductLinear

/-! The core polynomial, including a nonlinear frequency envelope, is
copied to both values of each extra hat. -/
namespace Levine.BookPair.Rectangular
open Anchor CutSpace FiniteGame SevenProduct Finset
open scoped BigOperators
set_option maxRecDepth 8192
set_option maxHeartbeats 2000000

theorem radix_pow (k : ℕ) : radix k=2^(32*k) := by
  rw [radix,pow_mul]
  rfl

def series (k n : ℕ) (f : ℕ → ℤ) : ℤ :=
  ∑ w : Fin (2^n),f w.val*(radix k:ℤ)^w.val

private theorem series_range (k n : ℕ) (f : ℕ → ℤ) :
    series k n f=∑ i∈range (2^n),f i*(radix k:ℤ)^i := Fin.sum_univ_eq_sum_range (fun i => f i*(radix k:ℤ)^i) (2^n)

private theorem split_series (k n : ℕ) (f : ℕ → ℤ) :
    series k (n+1) f=series k n f+(radix k:ℤ)^(2^n)*series k n (fun w => f (2^n+w)) := by
  rw [series_range,series_range,series_range,pow_succ,Nat.mul_two,Finset.sum_range_add,Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  rw [pow_add]
  ring

theorem intCopy_eq (k m : ℕ) (z : ℤ) :
    Projected.intCopy k m z=z+(radix k:ℤ)^(2^m)*z := by
  rw [Projected.intCopy,Int.shiftLeft_eq,pow_mul,radix_pow]
  push_cast
  ring

theorem sparseUnit_eq (k : ℕ) (m : ℕ) : Projected.sparseUnit k m=units k (2^m) := by
  have cast (j : ℕ) : (units k (2^j):ℤ)=series k j (fun _ => 1) := by
    simp only [units,sparse,Block.lanes,series,one_mul,Nat.cast_sum,Nat.cast_pow]
  induction m with
  | zero => simp [Projected.sparseUnit,units,sparse,Block.lanes]
  | succ m ih =>
    apply Int.natCast_inj.mp
    rw [cast,split_series,Projected.sparseUnit,Projected.copy,Nat.cast_add,ih,cast]
    rw [Nat.shiftLeft_eq,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat,cast,radix_pow,pow_mul]
    push_cast
    ring

theorem spread_eq (k m : ℕ) (z : ℤ) : Projected.spread k z m=z*units k (2^m) := by
  have h (j : ℕ) : Projected.spread k z j=z*(Projected.sparseUnit k j:ℤ) := by
    induction j with
    | zero => simp [Projected.spread,Projected.sparseUnit]
    | succ j ih =>
      rw [Projected.spread,Projected.sparseUnit,ih,Projected.intCopy,Projected.copy,Int.shiftLeft_eq,
        Nat.cast_add,Nat.shiftLeft_eq,Nat.cast_mul,Nat.cast_pow,Nat.cast_ofNat]
      ring
  rw [h,sparseUnit_eq]

theorem column_series (k m j : ℕ) (z : ℤ) :
    Projected.column k z m j=series k m (fun w => if w.testBit j then z else 0) := by
  induction m with
  | zero => simp [Projected.column,series]
  | succ m ih =>
    rw [Projected.column,split_series]
    have allZero (hm : m≤j) : series k m (fun w => if w.testBit j then z else 0)=0 := by
      unfold series
      apply Finset.sum_eq_zero
      intro w _
      dsimp only
      rw [Nat.testBit_lt_two_pow (w.isLt.trans_le (Nat.pow_le_pow_right (by decide) hm))]
      simp
    by_cases lo : j<m
    · have upper : series k m (fun w => if (2^m+w).testBit j then z else 0)=
          series k m (fun w => if w.testBit j then z else 0) := by
        unfold series
        apply Finset.sum_congr rfl
        intro w _
        dsimp only
        rw [Nat.testBit_two_pow_add_gt lo]
      rw [if_pos lo,intCopy_eq,ih,upper]
    · rw [if_neg lo,allZero (by omega),zero_add]
      by_cases e : j=m
      · subst j
        rw [if_pos rfl,Int.shiftLeft_eq,spread_eq,radix_pow,pow_mul]
        have upper : series k m (fun w => if (2^m+w).testBit m then z else 0)=z*units k (2^m) := by
          simp only [series,units,sparse,Block.lanes,one_mul,Nat.cast_sum,Nat.cast_pow,Finset.mul_sum]
          apply Finset.sum_congr rfl
          intro w _
          rw [Nat.testBit_two_pow_add_eq,Nat.testBit_lt_two_pow w.isLt]
          rfl
        rw [upper]
        push_cast
        ring
      · rw [if_neg e]
        have off : series k m (fun w => if (2^m+w).testBit j then z else 0)=0 := by
          unfold series
          apply Finset.sum_eq_zero
          intro w _
          have le : 2^m+w.val<2^(m+1) := by rw [pow_succ];omega
          dsimp only
          rw [Nat.testBit_lt_two_pow (le.trans_le (Nat.pow_le_pow_right (by decide) (by omega : m+1≤j)))]
          simp
        rw [off,mul_zero]

theorem matrix_bit {k m : ℕ} (a : Fin m) (f : Fin k → ℤ) :
    matrix (fun w s => indicator (binaryWord m w a)*f s)=Projected.column k (Packed.vector f) m a.val := by
  rw [column_series]
  simp only [matrix,Packed.vector_mul,series]
  apply Finset.sum_congr rfl
  intro w _
  cases h : w.val.testBit a.val <;> simp [binaryWord,indicator,h]

theorem matrix_arrow {k m : ℕ} (a b : Fin m) (f : Fin k → ℤ) :
    matrix (fun w s => (indicator (binaryWord m w a)-indicator (binaryWord m w b))*f s)=
      Projected.column k (Packed.vector f) m a.val-Projected.column k (Packed.vector f) m b.val := by
  rw [←matrix_bit a f,←matrix_bit b f]
  simp only [matrix,sub_mul,Packed.vector_sub,Finset.sum_sub_distrib]

theorem extend_matrix {n k : ℕ} (f : Fin (2^n) → Fin k → ℤ) (extra : ℕ) :
    Projected.extend k n (matrix f) extra=
      matrix (fun w : Fin (2^(n+extra)) => f (Fin.ofNat (2^n) w.val)) := by
  induction extra with
  | zero =>
    unfold Projected.extend
    congr 1
    funext w
    exact congrArg f (Fin.ext (Nat.mod_eq_of_lt w.isLt)).symm
  | succ e ih =>
    rw [Projected.extend,intCopy_eq,ih]
    let a (x : ℕ) := Packed.vector (f (Fin.ofNat (2^n) x))
    change series k (n+e) a+_ * series k (n+e) a=series k (n+(e+1)) a
    rw [←Nat.add_assoc,split_series]
    congr 2
    unfold series
    apply Finset.sum_congr rfl
    intro w _
    have same : Fin.ofNat (2^n) (2^(n+e)+w.val)=Fin.ofNat (2^n) w.val := by
      apply Fin.ext
      change (2^(n+e)+w.val)%(2^n)=w.val%(2^n)
      have sameMod (v : ℕ) : (2^(n+e)+v)%(2^n)=v%(2^n) := by rw [pow_add,Nat.mul_add_mod_self_left]
      exact sameMod w.val
    dsimp only [a]
    rw [same]

end Levine.BookPair.Rectangular
