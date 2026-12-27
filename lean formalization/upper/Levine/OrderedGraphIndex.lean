import Levine.MiddleRankIndex

/-! An index for graph proofs supplied in increasing order of archive ID.
At an unused high bit, addition computes the union without reducing a
large bitwise disjunction. Out-of-order or repeated rows are harmless. -/
namespace Levine.MiddleRankIndex

open PhysicalChartRanks SpaceCensus

structure Entry (r : ℕ) where
  key : ℕ
  proof : Checked (Archive.basis r key)

namespace Verified

variable {r : ℕ}

def push (v : Verified r) (e : Entry r) : Verified r :=
  if h : v.bits < 2 ^ e.key then
    ⟨2 ^ e.key + v.bits, by
      intro k mem n
      have eq : 2 ^ e.key + v.bits = 2 ^ e.key ||| v.bits := by
        simpa only [Nat.mul_one] using Nat.two_pow_add_eq_or_of_lt h 1
      rw [eq] at mem
      exact (union (single (k := e.key) e.proof) v).sound k mem⟩
  else union (single (k := e.key) e.proof) v

def ordered (rows : List (Entry r)) : Verified r :=
  rows.foldl push (empty r)

theorem push_bits (v : Verified r) (e : Entry r) :
    (push v e).bits = 2 ^ e.key ||| v.bits := by
  unfold push
  split
  · rename_i h
    simpa only [Nat.mul_one] using Nat.two_pow_add_eq_or_of_lt h 1
  · rfl

end Verified
end Levine.MiddleRankIndex
