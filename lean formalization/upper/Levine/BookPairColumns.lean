import Levine.BookPairMaximum

/-! An input bit is constant on alternating blocks of words. Doubling
the cube copies its old columns and creates its last column by a shift. -/
namespace Levine.BookPair.Block
open Levine.SevenProduct Finset
open scoped BigOperators
set_option maxRecDepth 8192
set_option exponentiation.threshold 2048
set_option maxHeartbeats 1600000

def copy (m z : ℕ) := z+(z <<< (1024*2^m))

def unitCube : ℕ → ℕ
  | 0 => 1
  | m+1 => copy m (unitCube m)

def column : ℕ → ℕ → ℕ
  | 0,_ => 0
  | m+1,j => if j<m then copy m (column m j) else if j=m then unitCube m <<< (1024*2^m) else 0

private theorem shift (m z : ℕ) : z <<< (1024*2^m) = radix^(2^m)*z := by
  rw [Nat.shiftLeft_eq,show radix=2^1024 by decide,pow_mul,Nat.mul_comm]

private theorem as_range (n : ℕ) (f : ℕ → ℕ) :
    sparse (fun i : Fin n => f i.val)=∑ i∈range n,f i*radix^i := by
  exact Fin.sum_univ_eq_sum_range (fun i => f i*radix^i) n

private theorem halves (m : ℕ) (f : ℕ → ℕ) :
    sparse (fun i : Fin (2^(m+1)) => f i.val) =
      sparse (fun i : Fin (2^m) => f i.val) + radix^(2^m)*sparse (fun i : Fin (2^m) => f (2^m+i.val)) := by
  rw [as_range (2^(m+1)) f,as_range (2^m) f,as_range (2^m) (fun i => f (2^m+i))]
  rw [pow_succ,Nat.mul_two,Finset.sum_range_add,Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  rw [pow_add]
  ring

theorem unitCube_eq (m : ℕ) : unitCube m=units (2^m) := by
  induction m with
  | zero => simp [unitCube,units,sparse,lanes]
  | succ m ih =>
    unfold units
    rw [halves m (fun _ => 1)]
    simp only [unitCube,copy,shift,ih,units]

def bit (w j : ℕ) : ℕ := if w.testBit j then 1 else 0

private theorem bits_zero {m j : ℕ} (h : m≤j) : sparse (fun i : Fin (2^m) => bit i.val j)=0 := by
  have own (i : Fin (2^m)) : bit i.val j=0 := by
    simp [bit,Nat.testBit_lt_two_pow (i.isLt.trans_le (Nat.pow_le_pow_right (by decide) h))]
  simp [sparse,lanes,own]

theorem column_eq (m j : ℕ) : column m j=sparse (fun i : Fin (2^m) => bit i.val j) := by
  induction m with
  | zero => exact (bits_zero (Nat.zero_le j)).symm
  | succ m ih =>
    by_cases lo : j<m
    · have same (i : Fin (2^m)) : bit (2^m+i.val) j=bit i.val j := by simp [bit,Nat.testBit_two_pow_add_gt lo]
      rw [halves m (bit · j),column,if_pos lo,copy,shift,ih]
      simp only [same]
    · by_cases eq : j=m
      · subst j
        have last (i : Fin (2^m)) : bit (2^m+i.val) m=1 := by
          simp [bit,Nat.testBit_two_pow_add_eq,Nat.testBit_lt_two_pow i.isLt]
        rw [halves m (bit · m),column,if_neg lo,if_pos rfl,shift,unitCube_eq,bits_zero (le_refl m),zero_add]
        simp only [last,units]
      · rw [column,if_neg lo,if_neg eq,bits_zero (by omega : m+1≤j)]

end Levine.BookPair.Block
