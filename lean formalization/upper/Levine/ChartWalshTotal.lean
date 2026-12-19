import Levine.ChartWalshBundle
import Levine.ChartWalshModels
import Levine.ChartWalshSparse

/-! One bit per tuple of lifts records success of a price. An arbitrary
graph with this syndrome image supplies a tuple. If its bit is set,
the price has nonnegative total profit on the whole physical cut space. -/

namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle

open Anchor Quotient QuotientBridge GraphicMinor RankEight.Fourier RankSeven RankSeven.Ambient
open PhysicalCutMasks.Exterior LocalDoubleCut.Grid
open SevenProduct.Packed (digit)
open ChartWalsh
open GraphicMinor.Codes (Code vector)
open private labels add sum_eq from Levine.ChartWalshSparse
open scoped Classical BigOperators

set_option maxHeartbeats 900000

variable {r d : ℕ}

structure Scheme (d : ℕ) where
  basis : List Label
  routes : List (Route d)

def Scheme.valid (r : ℕ) (p : FourSubspaces.Index) (scheme : Scheme d) :=
  decide (r ≤ d ∧ scheme.basis.length*r ≤ d ∧ scheme.routes.length ≤ 16) &&
    scheme.basis.all (FourSubspaces.has p) &&
    scheme.routes.all (Route.good r) &&
    (scheme.routes.map (fun q => labelSum scheme.basis q.blocks) == labels p)

def tables (rot : List (Move (r+4))) (scheme : Scheme d) (c : Certificate) :=
  scheme.routes.map fun q => q.readTable rot (slim r c) (labelSum scheme.basis q.blocks)

def result (rot : List (Move (r+4))) (scheme : Scheme d) (c : Certificate) :=
  if fits r c then aggregate d (tables rot scheme c) else 0

private theorem list_sum (f : Fin 16 → ℤ) (ss : List (Fin 16)) :
    (ss.map f).sum = add f ss := by
  induction ss with
  | nil => rfl
  | cons s ss ih => rw [List.map_cons, List.sum_cons, add, ih]

variable {T : Submodule Bit (Cube (r+4))} {p : FourSubspaces.Index}
    {scheme : Scheme d}

theorem index_of_valid (image : PhysicalFourierBounds.Image T p)
    (valid : scheme.valid r p = true) :
    ∃ i : Code d, Models T scheme.basis i.val := by
  simp only [Scheme.valid, Bool.and_eq_true, decide_eq_true_eq] at valid
  apply has_index T image _ _ valid.1.1.1.2.1
  intro s hs
  exact Finset.mem_filter.mpr ⟨Finset.mem_univ _,List.all_eq_true.mp valid.1.1.2 s hs⟩

theorem nonnegative {rot : List (Move (r+4))} (ok : Rotates rot)
    (cover : T ⊔ LinearMap.range (formal r) = ⊤)
    (image : PhysicalFourierBounds.Image T p)
    (valid : scheme.valid r p = true)
    (i : Code d) (hi : Models T scheme.basis i.val)
    (c : Certificate) (bit : (result rot scheme c).testBit (32*i.val+31) = true) :
    0 ≤ ∑ x : T, profit c (encode x.val) := by
  simp only [Scheme.valid, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at valid
  obtain ⟨⟨⟨⟨hr,_,size⟩,_⟩,routes⟩,order⟩ := valid
  have support : bounded d (tables rot scheme c) := by
    intro x hx j
    obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hx
    rw [Route.readTable_eq ok hr q (List.all_eq_true.mp routes q hq)]
    exact slim_lt _ _ _
  have len : (tables rot scheme c).length ≤ 16 := by simpa only [tables,List.length_map] using size
  unfold result at bit
  split at bit
  · rename_i good
    have positive := aggregate_ge support len i bit
    let g := fun x : Cube (r+4) => profit c (encode x)
    let val := fun s : Label =>
      if h : ∃ z : orthogonal T, syndrome (r:=r) z.val = s
      then coefficient g h.choose.val else 0
    have correct (z : orthogonal T) : val (syndrome (r:=r) z.val) = coefficient g z.val := by
      dsimp only [val]
      have e : ∃ y : orthogonal T, syndrome (r:=r) y.val = syndrome (r:=r) z.val := ⟨z,rfl⟩
      rw [dif_pos e, syndrome_injective T cover e.choose_spec]
    apply PhysicalFourierBounds.nonnegative_on T cover p image g val (fun z => (correct z).le)
    rw [← sumFloors_eq, ← sum_eq, ← list_sum, ← order, List.map_map]
    rw [tables, List.map_map] at positive
    refine positive.trans (le_of_eq (congrArg List.sum (List.map_congr_left ?_)))
    intro q hq
    let z := cell (labelSum scheme.basis q.blocks) (combine r i q.blocks)
    have real := correct ⟨vector z,computed_normal T hi q.blocks⟩
    change val (syndrome (r:=r) (vector z)) = _ at real
    rw [show syndrome (r:=r) (vector z) = labelSum scheme.basis q.blocks from cell_low _ _] at real
    simp only [Function.comp_apply, Route.readTable_eq ok hr q (List.all_eq_true.mp routes q hq)]
    rw [real, ← coefficient_eq good (vector z), ← word_val, Codes.word_vector]
  · simp at bit

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle
