import Levine.LocalDoubleFivePageColumns
import Levine.LocalDoubleFull
import Levine.ChartWalshStarPages

/-! On each page of a rank-five chart, the physical lift passes all
edge contractions. Every surviving lift must either pass a price or
reach the guard with its original twenty-bit address. -/

namespace Levine.LocalDoubleCut.Five.Page

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven Grid
open PhysicalCutMasks ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle Bundle.Sparse GraphCutSpan.Kernel
open GraphicMinor.Codes (Code fromNat)
open private used from Levine.ChartWalshPageCoverage
open private scan scan_sound from Levine.LocalDoubleFull
open private force force_eq from Levine.ChartWalshSparse

variable {k : ℕ}

def remaining (rot : List (Move (4+4))) (t : Full.Table 5 20) (l : Pages.Layout 20 16)
    (sc : Scheme 20) (w : Plan) (bank : ℕ → List ℕ) (ps : ℕ → List Pivot) (y : Code 4) :=
  let cs := (bank y.val).filterMap (fun j => w.prices[j]?)
  let paid := Full.gather 16 (Pages.union 5 rot l sc y cs)
  let keep := permitted 16 (table t l y).planes (ps y.val)
  keep ^^^ (keep &&& paid)

def test (rot : List (Move (4+4))) (t : Full.Table 5 20) (l : Pages.Layout 20 16)
    (sc : Scheme 20) (w : Plan) (bank : ℕ → List ℕ) (ps : ℕ → List Pivot)
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ) (y : ℕ) :=
  scan (Pages.inspect 5 l sc guard addr y) 16 0
    (remaining rot t l sc w bank ps (fromNat 4 y))

theorem resolved {rot : List (Move (4+4))} (ok : Rotates (r:=4) rot)
    (patterns : Patterns 5) (t : Full.Table 5 20) (l : Pages.Layout 20 16)
    (sc : Scheme 20) (w : Plan) (bank : ℕ → List ℕ) (ps : ℕ → List Pivot)
    (guard : ℕ → ℕ → Bool) (addr : ℕ → ℕ → ℕ)
    (tv : t.valid k sc.basis = true) (rv : routesOk t l = true)
    (sv : sc.valid 5 66 = true) (validPage : Pages.valid 5 4 4 l sc = true)
    (inv : l.invertible = true)
    (yes : Segment (test rot t l sc w bank ps guard addr) 0 16) :
    Star.Resolved 5 k w guard 66 := by
  intro n i j distinct _ chart rank T image
  obtain ⟨a,ha⟩ := index_of_valid image sv
  have cover := Ambient.covers i j chart rank
  have dim : Module.finrank Bit (LinearMap.range (cutMap i j)) = 5 :=
    (Star.rank_eq chart rank image).trans (by decide)
  let y := l.high 4 a
  let x := l.low a
  have here := yes y.val (Nat.zero_le _) y.isLt
  unfold test at here
  have ey : fromNat 4 y.val = y := Fin.ext (Nat.mod_eq_of_lt y.isLt)
  rw [ey] at here
  let cs := (bank y.val).filterMap (fun u => w.prices[u]?)
  cases hit : (Pages.union 5 rot l sc y cs).testBit (32*x.val+31) with
  | true =>
    obtain ⟨c,hc,yes⟩ := used 5 rot l sc y cs _ hit
    obtain ⟨_,_,entry⟩ := List.mem_filterMap.mp hc
    exact Or.inl ⟨c,List.mem_of_getElem? entry,
      Pages.nonnegative ok cover image sv validPage a ha c yes⟩
  | false =>
    refine Or.inr ⟨addr y.val x.val, maskAt 5 sc a, maskAt_iff patterns cover image sv a ha, ?_⟩
    have live : (permitted 16 (table t l y).planes (ps y.val)).testBit x.val = true := keep_bit tv rv ha chart distinct dim (ps y.val)
    have bit_ok : (remaining rot t l sc w bank ps y).testBit x.val = true := by
      rw [remaining,Nat.testBit_xor,Nat.testBit_and,Full.gather_bit,live]
      change (true ^^ (true && (Pages.union 5 rot l sc y cs).testBit (32*x.val+31))) = true
      rw [hit]
      rfl
    have checked := scan_sound _ _ _ _ here x.val x.isLt bit_ok
    have back : l.restore y.val x.val = a := l.restore_eq (b:=4) rfl inv a
    simpa only [Nat.zero_add, Pages.inspect, force_eq, back] using checked

end Levine.LocalDoubleCut.Five.Page
