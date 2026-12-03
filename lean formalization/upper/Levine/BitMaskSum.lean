import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Nat.Bitwise

/-! Sum an integer-valued function over the set bits of a mask. Empty
intervals cost one comparison, even when the ambient mask has 1024 bits. -/
namespace Levine.BitMaskSum

open Finset
open scoped BigOperators

def sum (f : ℕ → ℤ) : ℕ → ℕ → ℕ → ℤ
  | 0, start, m => if m.testBit 0 then f start else 0
  | n+1, start, m =>
    if m = 0 then 0 else
      sum f n start (m % 2^(2^n)) + sum f n (start + 2^n) (m >>> 2^n)

theorem spec (f : ℕ → ℤ) (n start m : ℕ) :
    sum f n start m = ∑ a ∈ range (2^n), if m.testBit a then f (start+a) else 0 := by
  induction n generalizing start m with
  | zero => simp [sum]
  | succ n ih =>
    by_cases empty : m=0
    · simp [sum,empty]
    rw [sum,if_neg empty,ih,ih,show 2^(n+1)=2^n+2^n by rw [pow_succ]; omega,
      sum_range_add]
    congr 1
    · apply sum_congr rfl
      intro a ha
      rw [Nat.testBit_mod_two_pow,decide_eq_true (mem_range.mp ha),Bool.true_and]
    · apply sum_congr rfl
      intro a _
      rw [Nat.testBit_shiftRight,Nat.add_assoc]

end Levine.BitMaskSum
