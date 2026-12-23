import Levine.ChartWalshPageDescent

/-! Apply page transport directly to the ordinary price-or-guard checker.
The retained pages are proved by the same kernel checks; a skipped page
is transferred via a checked affine chart automorphism. -/
namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Pages

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven LocalDoubleCut.Grid
open PhysicalCutMasks ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle Bundle.Sparse GraphCutSpan.Kernel ChartWalsh ChartWalsh.Lanes
open GraphCutSpan.Fixed GraphCutSpan.Fixed.Symmetry SevenProduct.Packed
open GraphicMinor.Codes (Code fromNat)
open private used from Levine.ChartWalshPageCoverage
open private scan_sound from Levine.LocalDoubleGridTest
open private force_eq from Levine.ChartWalshSparse

variable {k : ℕ}

theorem safe_by_price_descent {rot : List (Move (4+4))} (ok : Rotates (r:=4) rot)
    (patterns : Patterns 6) (l : Layout 24 16)
    (sc : Scheme 24) (w : Plan) (bank : ℕ → List ℕ)
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ)
    (sv : sc.valid 6 66 = true) (validPage : Pages.valid 6 4 8 l sc = true)
    (inv : l.invertible = true) (basis : readsBasis 6 sc = true)
    (reject : Star.Rejects 6 k w 66) (safe : Pivot.Spaces.Safe 6 k guard)
    (steps : List (PageMove 6 24 8)) (valid : steps.all (PageMove.valid k l sc) = true)
    (yes : Segment (dispatch steps (checkOrGuard 6 8 rot l sc w bank guard addr)) 0 256) :
    Pivot.Spaces.Safe 6 k (addressGate 6 sc) := by
  intro n
  refine descend patterns valid yes ?_
  intro a paid n i j distinct odd chart rank ptr m rep eq f high
  have same : m = maskAt 6 sc a := beq_iff_eq.mp eq
  subst m
  let T := Ambient.physicalSpace (r:=6) (k:=k) (LinearMap.range (cutMap i j))
  obtain ⟨ha,image⟩ := model_of_mask (T:=T) patterns sv basis rep
  have cover := Ambient.covers i j chart rank
  let y := l.high 8 a
  let x := l.low a
  have here : checkOrGuard 6 8 rot l sc w bank guard addr y.val = true := paid
  unfold checkOrGuard at here
  dsimp only at here
  have ey : fromNat 8 y.val = y := Fin.ext (Nat.mod_eq_of_lt y.isLt)
  rw [ey] at here
  let cs := (bank y.val).filterMap (fun u => w.prices[u]?)
  cases hit : (Pages.union 6 rot l sc y cs).testBit (32*x.val+31) with
  | true =>
    obtain ⟨c,hc,hit⟩ := used 6 rot l sc y cs _ hit
    obtain ⟨_,_,entry⟩ := List.mem_filterMap.mp hc
    exact (reject distinct odd chart high image c (List.mem_of_getElem? entry)
      (Pages.nonnegative ok cover image sv validPage a ha c hit)).elim
  | false =>
    have markerBit : (tile 5 marker 16).testBit (32*x.val+31) = true := by
      have mark := congrArg (fun z : ℕ => z.testBit 31) (tile_digit 16 marker _ x.isLt (by decide))
      simpa only [digit_bit, decide_eq_true (by decide : 31 < 32), Bool.true_and] using mark
    have checked := scan_sound _ _ _ _ here x.val x.isLt (by
      rw [Nat.testBit_xor, Nat.testBit_and, markerBit]
      change (true ^^ ((Pages.union 6 rot l sc y cs).testBit (32*x.val+31) && true)) = true
      rw [hit]; rfl)
    have back : l.restore y.val x.val = a := l.restore_eq (b:=8) rfl inv a
    refine safe i j distinct odd chart rank (addr y.val x.val) _ rep ?_ f high
    simpa only [Nat.zero_add, inspect, force_eq, back] using checked

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Pages
