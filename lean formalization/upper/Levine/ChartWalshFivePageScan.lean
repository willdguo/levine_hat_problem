import Levine.LocalDoubleStackedSearch
import Levine.ChartWalshPairCover

/-!
The scan for a page of a rank-five chart may be split into smaller sets.
Lean checks each surviving address against the original guard, then checks
that the union is exactly the mask remaining after all page tests.
-/
namespace Levine.LocalDoubleCut.Five.Page.Parts

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven Grid
open PhysicalCutMasks ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle Bundle.Sparse GraphCutSpan.Kernel
open GraphicMinor.Codes (fromNat)
open private scan from Levine.LocalDoubleFull
open private force force_eq from Levine.ChartWalshSparse

def visit (l : Pages.Layout 20 16) (sc : Scheme 20)
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ) (y x : ℕ) : Bool :=
  force x fun i => force (addr y i) fun ptr =>
    force (l.restore y i).val fun a =>
      force (Payments.Pairs.fast 5 sc a) (guard ptr)

def block (f : ℕ → Bool) (depth base bits : ℕ) : Bool :=
  scan f depth base bits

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

theorem checked (patterns : Patterns 5) (rot : List (Move (4+4))) (t : Full.Table 5 20)
    (l : Pages.Layout 20 16) (sc : Scheme 20) (w : Plan)
    (bank : ℕ → List ℕ) (ps : ℕ → List Pivot)
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ) (y bits : ℕ)
    (same : (stackedRemaining rot t l sc w bank ps (fromNat 4 y) == bits) = true)
    (ok : block (visit l sc guard addr y) 16 0 bits = true) :
    Segment (stackedTest rot t l sc w bank ps guard addr) y (y+1) := by
  have eq : visit l sc guard addr y = Pages.inspect 5 l sc guard addr y := by
    funext x
    simp only [visit, Pages.inspect, force_eq, Payments.Pairs.fast_eq patterns]
  intro i lo hi
  have h : i = y := by omega
  subst i
  rw [stackedTest, beq_iff_eq.mp same, ← eq]
  exact ok

end Levine.LocalDoubleCut.Five.Page.Parts
