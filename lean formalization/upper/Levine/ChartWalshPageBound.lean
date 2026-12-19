import Levine.ChartWalshPages

/-! Pay for an actual lift using just the page that contains its address.
Each page may use different prices. -/

namespace Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Pages

open Anchor Quotient QuotientBridge GraphicMinor RankEight.Fourier RankSeven RankSeven.Ambient
open PhysicalCutMasks.Exterior LocalDoubleCut.Grid SevenProduct.Packed ChartWalsh
open GraphicMinor.Codes (Code vector)
open private sum_eq from Levine.ChartWalshSparse
open private list_sum from Levine.ChartWalshTotal
open scoped Classical BigOperators

variable {d e D b r : ℕ}

def sections (r : ℕ) (rot : List (Move (e+4))) (layout : Pages.Layout D d)
    (sc : Scheme D) (y : Code b) (c : Certificate) :=
  sc.routes.map fun q => slice r rot layout y (slim r c) (labelSum sc.basis q.blocks) q

def result (r : ℕ) (rot : List (Move (e+4))) (layout : Pages.Layout D d)
    (sc : Scheme D) (y : Code b) (c : Certificate) :=
  if fits r c then aggregate d (sections r rot layout sc y c) else 0

def valid (r e b : ℕ) (layout : Pages.Layout D d) (sc : Scheme D) :=
  decide (e ≤ d ∧ e ≤ r) && sc.routes.all (layout.valid r e b)

variable {rot : List (Move (e+4))} {layout : Pages.Layout D d} {sc : Scheme D}

private theorem support (ok : Rotates rot)
    (good : valid r e b layout sc = true) (y : Code b) (c : Certificate) :
    bounded d (sections r rot layout sc y c) := by
  simp only [valid, Bool.and_eq_true, decide_eq_true_eq] at good
  obtain ⟨⟨ed,er⟩,routes⟩ := good
  intro x hx i
  obtain ⟨q,hq,rfl⟩ := List.mem_map.mp hx
  have pass := Bool.and_eq_true_iff.mp (List.all_eq_true.mp routes q hq)
  rw [slice,Route.readTable_eq ok ed _ pass.1,page_read]
  have bound (h : Code (r-e)) (z : Code (e+4)) :
      2^(e+4)*h.val+z.val < 2^(r+4) := by
    refine (Nat.add_lt_add_left z.isLt _).trans_le ?_
    rw [← Nat.mul_succ, ← show e+4+(r-e) = r+4 by omega, pow_add _ (e+4)]
    exact Nat.mul_le_mul_left _ h.isLt
  exact slim_lt r c ⟨_,bound _ _⟩

set_option maxHeartbeats 900000 in
theorem nonnegative (ok : Rotates rot)
    {T : Submodule Bit (Cube (r+4))} {p : FourSubspaces.Index}
    (cover : T ⊔ LinearMap.range (formal r) = ⊤)
    (image : PhysicalFourierBounds.Image T p)
    (schemeOk : sc.valid r p = true)
    (validPage : valid r e b layout sc = true)
    (i : Code D) (hi : Models T sc.basis i.val)
    (c : Certificate)
    (bit : (result r rot layout sc (layout.high b i) c).testBit (32*(layout.low i).val+31) = true) :
    0 ≤ ∑ x : T, profit c (encode x.val) := by
  simp only [Scheme.valid, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at schemeOk
  obtain ⟨⟨⟨⟨_,_,size⟩,_⟩,_⟩,order⟩ := schemeOk
  have sup := support ok validPage (layout.high b i) c
  simp only [valid, Bool.and_eq_true, decide_eq_true_eq] at validPage
  obtain ⟨⟨ed,er⟩,routes⟩ := validPage
  have len : (sections r rot layout sc (layout.high b i) c).length ≤ 16 := by
    simpa only [sections,List.length_map] using size
  unfold result at bit
  split at bit
  · rename_i good
    have positive := aggregate_ge sup len (layout.low i) bit
    let g := fun x : Cube (r+4) => profit c (encode x)
    let val := fun s : Label =>
      if h : ∃ z : orthogonal T, syndrome (r:=r) z.val = s
      then coefficient g h.choose.val else 0
    have correct (z : orthogonal T) : val (syndrome (r:=r) z.val) = coefficient g z.val := by
      dsimp only [val]
      have h : ∃ y : orthogonal T, syndrome (r:=r) y.val = syndrome (r:=r) z.val := ⟨z,rfl⟩
      rw [dif_pos h, syndrome_injective T cover h.choose_spec]
    apply PhysicalFourierBounds.nonnegative_on T cover p image g val (fun z => (correct z).le)
    rw [← sumFloors_eq, ← sum_eq, ← list_sum, ← order, List.map_map]
    rw [sections, List.map_map] at positive
    refine positive.trans (le_of_eq (congrArg List.sum (List.map_congr_left ?_)))
    intro q hq
    let z := cell (labelSum sc.basis q.blocks) (combine r i q.blocks)
    have real := correct ⟨vector z,computed_normal T hi q.blocks⟩
    change val (syndrome (r:=r) (vector z)) = _ at real
    rw [show syndrome (r:=r) (vector z) = labelSum sc.basis q.blocks from cell_low _ _] at real
    simp only [Function.comp_apply,slice_read ok ed er (List.all_eq_true.mp routes q hq)]
    rw [real, ← coefficient_eq good (vector z), ← word_val, Codes.word_vector]
  · simp at bit

end Levine.ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle.Pages
