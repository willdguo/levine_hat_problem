import Levine.LocalDoubleFiveMasks
import Levine.ChartWalshPages

/-! In a full rank-five image there are four independent five-bit
coordinates. Freeze the top bit of each coordinate to get sixteen
pages. The lower four bits vary exactly as in a four-coordinate
table, so each page admits the same five-dimensional graph test. -/

namespace Levine.LocalDoubleCut.Five.Page

open Anchor CutSpace QuotientBridge PhysicalCutMasks RankSeven.Ambient RankEight.Fourier
open GraphicMinor Grid SpaceCensus
open GraphicMinor.Codes (Code xor vector fromNat)
open ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Pages
open private eq_low eq_high from Levine.ChartWalshPages
open private bit from Levine.LocalDoubleFiveColumns

set_option maxHeartbeats 1000000

variable {k n : ℕ} {ss : List Label} {i j : Point → Fin n}
    {t : Full.Table 5 20} {l : Layout 20 16}

def routesOk (t : Full.Table 5 20) (l : Layout 20 16) :=
  (List.finRange 15).all fun e => l.valid 5 4 4 (t.route e)

def table (t : Full.Table 5 20) (l : Layout 20 16) (y : Code 4) : Table 16 :=
  let blocks := fun e => (l.routes (t.route e).blocks).blocks
  ⟨0, fun e => fromNat 4 (t.base e).val, fun e =>
    (t.base e).val.testBit 4 ^^ (combine 1 y (blocks e)).val.testBit 0, blocks, []⟩

private theorem split_column (a b : Code 5) :
    Fin.snoc (vector (xor (fromNat 4 a.val) (fromNat 4 b.val)))
      (bit (a.val.testBit 4 ^^ (fromNat 1 (b.val >>> 4)).val.testBit 0)) =
    vector (xor a b) := by
  funext j
  refine Fin.lastCases ?_ (fun m => ?_) j
  · simp only [Fin.snoc_last]
    simp [bit,Codes.vector,Codes.xor,fromNat,Nat.testBit_xor]
  · simp only [Fin.snoc_castSucc,Codes.vector,Codes.xor,fromNat,Nat.testBit_xor,
      Fin.coe_castSucc, Nat.testBit_mod_two_pow,decide_eq_true m.isLt,Bool.true_and]

theorem columns (ok : routesOk t l = true) (x : Code 20) (e : Fin 15) :
    (table t l (l.high 4 x)).column (l.low x) e = vector (t.column x e) := by
  have route := List.all_eq_true.mp ok e (List.mem_finRange e)
  simp only [table,Table.column,Table.low,Full.Table.column]
  rw [← eq_low route x, ← eq_high route x]
  exact split_column _ _

theorem keep_bit {x : Code 20}
    (ok : t.valid k ss = true) (routes : routesOk t l = true)
    (model : Models (physicalSpace (r:=5) (k:=k) (LinearMap.range (cutMap i j))) ss x.val)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 5 k))
    (distinct : ∀ a, i a ≠ j a)
    (dim : Module.finrank Bit (LinearMap.range (cutMap i j)) = 5) (ps : List Pivot) :
    (permitted 16 (table t l (l.high 4 x)).planes ps).testBit (l.low x).val = true := by
  refine permitted_of_fits (x:=l.low x) distinct dim ?_ _
  rw [read_planes]
  intro X
  have mem : coordinates (cutMap i j X) ∈ decode (Archive.basis 5 k) := by
    rw [← chart]
    exact LinearMap.mem_range_self (projected i j) X
  obtain ⟨z,he⟩ := (packed_range _).mpr mem
  refine ⟨tail z, fun e => ?_⟩
  rw [columns routes x e]
  exact (congrFun he.symm (numbered e)).trans
    (Full.Table.read ok model e z (he.symm ▸ LinearMap.mem_range_self _ _))

end Levine.LocalDoubleCut.Five.Page
