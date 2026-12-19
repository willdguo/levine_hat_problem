import Levine.LocalDoubleSixMasks
import Levine.LocalDoubleFull

/-! A packed graph test for the three-dimensional images of a rank-five
chart. Only the addresses passing every proposed contraction and missing
every price are submitted to the remaining guard. -/

namespace Levine.LocalDoubleCut.Six

open Anchor CutSpace QuotientBridge SpaceCensus RankSeven Grid
open PhysicalCutMasks ChartWalshPrice.Adaptive ChartWalshPrice.Adaptive.Pivot.Parallel
open Bundle Bundle.Sparse
open OneExtra (Table read_planes)
open GraphicMinor.Codes (Code vector fromNat)
open private used from Levine.ChartWalshCombined
open private force force_eq from Levine.ChartWalshSparse
open private scan scan_sound from Levine.LocalDoubleFull

variable {d k : ℕ}

def remaining (rot : List (Move (5+4))) (t : Table 5 d) (ps : List Pivot) (e : Entry d) (w : Plan) :=
  let prices := e.indices.filterMap (fun i => w.prices[i]?)
  let paid := Full.gather d (Bundle.union rot e.scheme prices)
  let live := permitted d t.planes ps
  live ^^^ (live &&& paid)

def test (rot : List (Move (5+4))) (k : ℕ) (t : Table 5 d) (ps : List Pivot) (e : Entry d) (w : Plan)
    (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index) :=
  t.valid k e.scheme.basis && e.scheme.valid 5 p &&
    decide (5+4-(FourSubspaces.basis p).length = 6) &&
    scan (fun a => force (Basic.reduced 5 e.scheme (fromNat d a)) (guard (e.address a)))
      d 0 (remaining rot t ps e w)

theorem resolved {rot : List (Move (5+4))} (ok : Rotates (r:=5) rot)
    (patterns : Patterns 5) (t : Table 5 d) (ps : List Pivot) (e : Entry d) (w : Plan)
    (guard : ℕ → ℕ → Bool) (p : FourSubspaces.Index)
    (yes : test rot k t ps e w guard p = true) : Star.Resolved 5 k w guard p := by
  intro n i j distinct _ chart rank T image
  obtain ⟨inputs,checks⟩ := Bool.and_eq_true_iff.mp yes
  obtain ⟨valid,length⟩ := Bool.and_eq_true_iff.mp inputs
  obtain ⟨tv,sv⟩ := Bool.and_eq_true_iff.mp valid
  obtain ⟨x,hx⟩ := index_of_valid image sv
  have full := Ambient.covers i j chart rank
  have dim := (Star.rank_eq chart rank image).trans (of_decide_eq_true length)
  have live : (permitted d t.planes ps).testBit x.val = true := by
    refine permitted_of_fits (x:=x) distinct dim ?_ _
    rw [read_planes]
    exact OneExtra.Table.fits tv hx chart
  let cs := e.indices.filterMap (fun i => w.prices[i]?)
  cases hit : (Bundle.union rot e.scheme cs).testBit (32*x.val+31) with
  | true =>
    obtain ⟨c,hc,h⟩ := used rot e.scheme cs _ hit
    obtain ⟨a,_,mem⟩ := List.mem_filterMap.mp hc
    exact Or.inl ⟨c,List.mem_of_getElem? mem,nonnegative ok full image sv x hx c h⟩
  | false =>
    refine Or.inr ⟨e.address x.val,maskAt 5 e.scheme x,
      maskAt_iff patterns full image sv x hx,?_⟩
    have bit : (remaining rot t ps e w).testBit x.val = true := by
      rw [remaining,Nat.testBit_xor,Nat.testBit_and,Full.gather_bit,live]
      change (true ^^ (true && (Bundle.union rot e.scheme cs).testBit (32*x.val+31))) = true
      rw [hit]
      rfl
    have checked := scan_sound _ _ _ _ checks x.val x.isLt bit
    simpa only [Nat.zero_add,force_eq,Basic.reduced_eq patterns,
      show fromNat d x.val = x from Fin.ext (Nat.mod_eq_of_lt x.isLt)] using checked

end Levine.LocalDoubleCut.Six
