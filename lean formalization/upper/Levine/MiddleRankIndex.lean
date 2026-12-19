import Levine.PhysicalChartPredicate
import Levine.Quotient.Archive.Bases

/-! A bit can be set only by supplying a proof for the corresponding
quotient. Unions preserve this invariant even when two tests cover the
same row. Counting the rows left over only inspects the resulting bits. -/
namespace Levine.MiddleRankIndex

open PhysicalChartRanks SpaceCensus

structure Verified (r : ℕ) where
  bits : ℕ
  sound : ∀ k : Fin (Archive.count r), bits.testBit k.val = true →
    Checked (Archive.basis r k.val)

namespace Verified

def empty (r : ℕ) : Verified r :=
  ⟨0, by intro k h; simp at h⟩

def single {r k : ℕ} (p : Checked (Archive.basis r k)) : Verified r :=
  ⟨2 ^ k, by
    intro j h
    have eq : k = j.val := of_decide_eq_true (Nat.testBit_two_pow.symm.trans h)
    rw [← eq]
    exact @p⟩

def union {r : ℕ} (x y : Verified r) : Verified r :=
  ⟨x.bits ||| y.bits, by
    intro k h
    rw [Nat.testBit_or, Bool.or_eq_true] at h
    rcases h with hx | hy
    · exact x.sound k hx
    · exact y.sound k hy⟩

def ofList {r : ℕ} (xs : List (Verified r)) : Verified r :=
  xs.foldr union (empty r)

def mask {α : Type} (xs : List (ℕ × α)) : ℕ :=
  xs.foldr (fun w acc => 2 ^ w.1 ||| acc) 0

theorem any_of_bit {α : Type} (xs : List (ℕ × α)) (k : ℕ)
    (h : (mask xs).testBit k = true) : xs.any (fun w => w.1 == k) = true := by
  induction xs with
  | nil => simp [mask] at h
  | cons x xs ih =>
    change (2 ^ x.1 ||| mask xs).testBit k = true at h
    rw [Nat.testBit_or, Bool.or_eq_true, Nat.testBit_two_pow, decide_eq_true_eq] at h
    rw [List.any_cons, Bool.or_eq_true, beq_iff_eq]
    exact h.imp_right ih

def ofReceipts {α : Type} {r : ℕ} (xs : List (ℕ × α))
    (ok : ∀ k : Fin (Archive.count r), xs.any (fun w => w.1 == k.val) = true →
      Checked (Archive.basis r k.val)) : Verified r :=
  ⟨mask xs, fun k h => ok k (any_of_bit xs k.val h)⟩

end Verified
end Levine.MiddleRankIndex
