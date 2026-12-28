import Levine.ChartWalshPartialPrices

/-! Evaluate the residual payment scan in independent declarations.
Every internal node uses the same low and high masks as the original scan. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Payments.Segmented

open Bundle.Sparse
open GraphicMinor.Codes (fromNat)
open private force from Levine.ChartWalshSparse
open private scan from Levine.LocalDoubleFull

variable {d : ℕ}

def visit (r : ℕ) (sc : Scheme d) (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ)
    (a : ℕ) : Bool :=
  force (Basic.reduced r sc (fromNat d a)) (guard (addr a))

def block (f : ℕ → Bool) (depth base bits : ℕ) : Bool :=
  scan f depth base bits

theorem combine (f : ℕ → Bool) (depth base bits : ℕ)
    (lo : block f depth base (bits % 2^(2^depth)) = true)
    (hi : block f depth (base + 2^depth) (bits >>> (2^depth)) = true) :
    block f (depth+1) base bits = true := by
  unfold block at *
  rw [scan, lo, hi]
  simp

def slice (bits depth base : ℕ) := (bits >>> base) % 2^(2^depth)

theorem finish (r : ℕ) (sc : Scheme d) (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ)
    (p : FourSubspaces.Index) (paid bits : ℕ)
    (sv : sc.valid r p = true)
    (same : (((2^(2^d)-1) ^^^ paid) == bits) = true)
    (ok : block (visit r sc guard addr) d 0 bits = true) :
    Payments.test r sc guard addr p paid = true := by
  unfold Payments.test
  rw [sv, Bool.true_and, beq_iff_eq.mp same]
  exact ok

/-- A scan may also be split into arbitrary, possibly overlapping, sets of bits.
   This permits grouping addresses that consult the same parity table. -/
theorem merge {f : ℕ → Bool} {depth base a b : ℕ}
    (left : block f depth base a = true)
    (right : block f depth base b = true) :
    block f depth base (a ||| b) = true := by
  unfold block at *
  induction depth generalizing base a b with
  | zero =>
    rw [scan, Bool.or_eq_true, beq_iff_eq] at left
    rcases left with rfl | yes
    · simpa only [Nat.zero_or] using right
    · rw [scan, yes, Bool.or_true]
  | succ d ih =>
    by_cases ha : a = 0
    · simpa only [ha, Nat.zero_or] using right
    by_cases hb : b = 0
    · simpa only [hb, Nat.or_zero] using left
    rw [scan, Bool.or_eq_true, beq_iff_eq, Bool.and_eq_true] at left right
    have lo := (left.resolve_left ha)
    have hi := (right.resolve_left hb)
    rw [scan, Bool.or_eq_true, Bool.and_eq_true, Nat.or_mod_two_pow, Nat.shiftRight_or_distrib]
    exact Or.inr ⟨ih lo.1 hi.1, ih lo.2 hi.2⟩

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Payments.Segmented
