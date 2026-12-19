import Levine.ChartWalshPageDescent
import Levine.LocalDoubleStackedSearch

/-! The six-dimensional page checker can be applied just to pages
that have no certified move to a smaller page. -/
namespace Levine.LocalDoubleCut.Six.Page

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven Grid
open PhysicalCutMasks ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle Bundle.Sparse GraphCutSpan.Kernel
open GraphCutSpan.Fixed GraphCutSpan.Fixed.Symmetry
open GraphicMinor.Codes (Code fromNat)
open private used from Levine.ChartWalshPageCoverage
open private scan_sound from Levine.LocalDoubleFull
open private force_eq from Levine.ChartWalshSparse

variable {k : ℕ}

theorem safe_by_descent {rot : List (Move (4+4))} (ok : Rotates (r:=4) rot)
    (patterns : Patterns 6) (t : Full.Table 6 24) (l : Pages.Layout 24 16)
    (sc : Scheme 24) (w : Plan) (bank : ℕ → List ℕ) (ps : ℕ → List Pivot)
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ)
    (tv : t.valid k sc.basis = true) (rv : routesOk t l = true)
    (sv : sc.valid 6 66 = true) (validPage : Pages.valid 6 4 8 l sc = true)
    (inv : l.invertible = true) (basis : readsBasis 6 sc = true)
    (reject : Star.Rejects 6 k w 66) (safe : Pivot.Spaces.Safe 6 k guard)
    (steps : List (PageMove 6 24 8)) (valid : steps.all (PageMove.valid k l sc) = true)
    (yes : Segment (dispatch steps (stackedTest rot t l sc w bank ps guard addr)) 0 256) :
    Pivot.Spaces.Safe 6 k (addressGate 6 sc) := by
  intro n
  refine descend patterns valid yes ?_
  intro a paid n i j distinct odd chart rank ptr m rep eq f high
  have same : m = maskAt 6 sc a := beq_iff_eq.mp eq
  subst m
  let T := Ambient.physicalSpace (r:=6) (k:=k) (LinearMap.range (cutMap i j))
  obtain ⟨ha,image⟩ := model_of_mask (T:=T) patterns sv basis rep
  have cover := Ambient.covers i j chart rank
  have dim : Module.finrank Bit (LinearMap.range (cutMap i j)) = 6 :=
    (Star.rank_eq chart rank image).trans (by decide)
  let y := l.high 8 a
  let x := l.low a
  have here : test rot t l sc w bank ps guard addr y.val = true := by
    simpa only [stackedTest,stackedRemaining,stackedPermitted_eq,test,remaining,y] using paid
  unfold test at here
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
    have live : (permitted 16 (planes t l y) (ps y.val)).testBit x.val = true :=
      keep_bit tv rv ha chart distinct dim (ps y.val)
    have bit_ok : (remaining rot t l sc w bank ps y).testBit x.val = true := by
      rw [remaining,Nat.testBit_xor,Nat.testBit_and,Full.gather_bit,live]
      change (true ^^ (true && (Pages.union 6 rot l sc y cs).testBit (32*x.val+31))) = true
      rw [hit]
      rfl
    have checked := scan_sound _ _ _ _ here x.val x.isLt bit_ok
    have back : l.restore y.val x.val = a := l.restore_eq (b:=8) rfl inv a
    refine safe i j distinct odd chart rank (addr y.val x.val) _ rep ?_ f high
    simpa only [Nat.zero_add, Pages.inspect, force_eq, back] using checked

end Levine.LocalDoubleCut.Six.Page
