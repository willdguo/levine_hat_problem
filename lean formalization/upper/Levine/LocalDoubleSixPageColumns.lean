import Levine.LocalDoubleSixMasks
import Levine.ChartWalshPages

/-! In a full rank-six image there are four independent six-bit
coordinates. Freeze two high bits per coordinate to obtain 256
pages. The lower four bits vary exactly as in a four-coordinate
table, so each page admits the same six-dimensional graph test. -/

namespace Levine.LocalDoubleCut.Six.Page

open Anchor CutSpace QuotientBridge PhysicalCutMasks RankSeven.Ambient RankEight.Fourier
open GraphicMinor Grid SpaceCensus
open GraphicMinor.Codes (Code xor vector fromNat)
open ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Pages
open private eq_low eq_high from Levine.ChartWalshPages
open OneExtra (Matrix read bit)
open private component component_bit toggle toggle_bit full bit_full from Levine.LocalDoubleFullMasks

set_option maxHeartbeats 1000000

variable {k n : ℕ} {ss : List Label} {i j : Point → Fin n}
    {t : Full.Table 6 24} {l : Layout 24 16}

def routesOk (t : Full.Table 6 24) (l : Layout 24 16) :=
  (List.finRange 15).all fun e => l.valid 6 4 8 (t.route e)

def planes (t : Full.Table 6 24) (l : Layout 24 16) (y : Code 8) : Matrix 6 :=
  fun e j =>
    let blocks := (l.routes (t.route e).blocks).blocks
    let part := if j.val < 4 then component 4 16 j.val blocks
      else if (combine 2 y blocks).val.testBit (j.val-4) then full 16 else 0
    toggle 16 part ((t.base e).val.testBit j.val)

private theorem part_bit (ok : routesOk t l = true) (x : Code 24)
    (e : Fin 15) (j : Fin 6) :
    let blocks := (l.routes (t.route e).blocks).blocks
    let part := if j.val < 4 then component 4 16 j.val blocks
      else if (combine 2 (l.high 8 x) blocks).val.testBit (j.val-4) then full 16 else 0
    part.testBit (l.low x).val = (combine 6 x (t.route e).blocks).val.testBit j.val := by
  have route := List.all_eq_true.mp ok e (List.mem_finRange e)
  dsimp only
  split
  · rename_i h
    rw [component_bit (l.low x) (⟨j.val,h⟩ : Fin 4),←eq_low route x]
    simp only [fromNat,Nat.testBit_mod_two_pow,decide_eq_true h,Bool.true_and]
  · rename_i h
    have lt : j.val - 4 < 2 := by omega
    rw [←eq_high route x]
    simp only [fromNat,Nat.testBit_mod_two_pow,decide_eq_true lt,Bool.true_and,
      Nat.testBit_shiftRight,Nat.add_sub_of_le (Nat.le_of_not_lt h)]
    split
    · exact (bit_full _).trans (Eq.symm (by assumption))
    · rw [Nat.zero_testBit]
      exact (Bool.eq_false_iff.mpr (by assumption)).symm

theorem columns (ok : routesOk t l = true) (x : Code 24) (e : Fin 15) :
    read (planes t l (l.high 8 x)) (l.low x).val e = vector (t.column x e) := by
  funext j
  change bit (((planes t l (l.high 8 x)) e j).testBit (l.low x).val) = _
  simp only [planes, toggle_bit, part_bit ok, Full.Table.column, Codes.vector,
    Codes.xor, Nat.testBit_xor, bit, Bool.xor_comm]

theorem keep_bit {x : Code 24}
    (ok : t.valid k ss = true) (routes : routesOk t l = true)
    (model : Models (physicalSpace (r:=6) (k:=k) (LinearMap.range (cutMap i j))) ss x.val)
    (chart : LinearMap.range (projected i j) = decode (Archive.basis 6 k))
    (distinct : ∀ a, i a ≠ j a)
    (dim : Module.finrank Bit (LinearMap.range (cutMap i j)) = 6) (ps : List Pivot) :
    (permitted 16 (planes t l (l.high 8 x)) ps).testBit (l.low x).val = true := by
  refine permitted_of_fits (x:=l.low x) distinct dim ?_ _
  intro X
  have mem : coordinates (cutMap i j X) ∈ decode (Archive.basis 6 k) := by
    rw [← chart]
    exact LinearMap.mem_range_self (projected i j) X
  obtain ⟨z,he⟩ := (packed_range _).mpr mem
  refine ⟨tail z, fun e => ?_⟩
  rw [columns routes x e]
  exact (congrFun he.symm (numbered e)).trans
    (Full.Table.read ok model e z (he.symm ▸ LinearMap.mem_range_self _ _))

end Levine.LocalDoubleCut.Six.Page
