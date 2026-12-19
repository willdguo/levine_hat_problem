import Levine.ChartWalshImageCases
import Levine.ChartWalshAffine

/-! Read back the address of a lift from its cut mask.
This converse to maskAt_iff lets page checks use the same transport
lemma as individual cuts. -/
namespace Levine.GraphCutSpan.Fixed.Symmetry

open Anchor Quotient QuotientBridge RankSeven RankSeven.Ambient RankEight.Fourier
open GraphicMinor.Codes (Code vector word fromNat unit xor)
open LocalDoubleCut.Grid ChartWalshPrice.Adaptive.Pivot.Parallel.Bundle
open ChartWalshPrice.Adaptive PhysicalCutMasks ChartWalsh
open private mem_space from Levine.FourSubspaces
open private trivial_cell from Levine.ChartWalshModels
open private in_labels zero_read from Levine.ChartWalshPivotMinor
open private intersection_read from Levine.ChartWalshMasks
open scoped Classical

variable {r d : ℕ}

def readsBasis (r : ℕ) (sc : Scheme d) :=
  decide (d = sc.basis.length*r) &&
  (List.range sc.basis.length).all fun j => (sc.routes.map Route.blocks).contains [j]

theorem model_of_mask_at {p : FourSubspaces.Index} (patterns : Patterns r) {sc : Scheme d}
    (sv : sc.valid r p = true) (all : readsBasis r sc = true)
    {x : Code d} {T : Submodule Bit (Cube (r+4))}
    (rep : ∀ a : Cells r, (maskAt r sc x).testBit a.val = true ↔ vector a ∈ T) :
    Models T sc.basis x.val ∧ PhysicalFourierBounds.Image T p := by
  have each (q : Route d) (hq : q ∈ sc.routes) :
      vector (cell (labelSum sc.basis q.blocks) (combine r x q.blocks)) ∈ orthogonal T := by
    rw [mem_orthogonal]
    intro z hz
    have h := (rep (word z)).mpr (by simpa only [GraphicMinor.Codes.vector_word] using hz)
    rw [maskAt, intersection_read _ _ (word z)] at h
    have eq := h _ (List.mem_map.mpr ⟨q,hq,rfl⟩)
    rw [word_val,zero_read patterns] at eq
    exact of_decide_eq_true eq
  constructor
  · obtain ⟨size,found⟩ := Bool.and_eq_true_iff.mp all
    intro j
    by_cases h : j < sc.basis.length
    · obtain ⟨q,hq,he⟩ := List.mem_map.mp (List.contains_iff_mem.mp
        (List.all_eq_true.mp found j (List.mem_range.mpr h)))
      have e := each q hq
      rw [he,labelSum,combine,← xor_cell,GraphicMinor.Codes.vector_xor,labelSum,combine] at e
      simpa only [add_sub_cancel_right] using (orthogonal T).sub_mem e (trivial_cell T)
    have enough : d ≤ j*r := (of_decide_eq_true size).trans_le
      (Nat.mul_le_mul_right _ (Nat.le_of_not_lt h))
    have zero : x.val >>> (j*r) = 0 := by
      rw [Nat.shiftRight_eq_div_pow]
      exact Nat.div_eq_of_lt (x.isLt.trans_le (Nat.pow_le_pow_right (by decide) enough))
    rw [zero,labelAt,List.getElem?_eq_none (Nat.le_of_not_lt h),Option.getD_none]
    exact trivial_cell T
  · apply Finset.ext
    intro s
    constructor
    · intro h
      obtain ⟨z,_,rfl⟩ := Finset.mem_image.mp h
      refine Finset.mem_filter.mpr ⟨Finset.mem_univ _, (mem_space _ _).mp ?_⟩
      rw [← Subspace.dualCoannihilator_dualAnnihilator_eq (W:=FourSubspaces.space p),
        Submodule.mem_dualAnnihilator]
      intro t ht
      rw [← syndrome_restriction]
      apply (mem_orthogonal T _).mp z.property
      have key : vector (word (formal r t)) ∈ T := by
        apply (rep _).mp
        rw [maskAt,intersection_read _ _ (word (formal r t))]
        intro a ha
        obtain ⟨q,hq,rfl⟩ := List.mem_map.mp ha
        rw [word_val,zero_read patterns,decide_eq_true_eq]
        have member : labelSum sc.basis q.blocks ∈
            sc.routes.map (fun q => labelSum sc.basis q.blocks) := List.mem_map.mpr ⟨q,hq,rfl⟩
        rw [beq_iff_eq.mp (Bool.and_eq_true_iff.mp sv).2,in_labels] at member
        rw [Submodule.mem_dualCoannihilator] at ht
        have eq := ht (FourSubspaces.functional (labelSum sc.basis q.blocks))
          ((mem_space p _).mpr (Finset.mem_filter.mp member).2)
        rw [← cell_low (r:=r) (labelSum sc.basis q.blocks) (combine r x q.blocks),←syndrome_restriction] at eq
        exact eq
      simpa only [GraphicMinor.Codes.vector_word] using key
    · intro hs
      have member := (in_labels p s).mpr hs
      rw [← beq_iff_eq.mp (Bool.and_eq_true_iff.mp sv).2] at member
      obtain ⟨q,hq,e⟩ := List.mem_map.mp member
      exact Finset.mem_image.mpr ⟨⟨_,each q hq⟩,Finset.mem_univ _,(cell_low _ _).trans e⟩

theorem model_of_mask (patterns : Patterns r) {sc : Scheme d}
    (sv : sc.valid r 66 = true) (all : readsBasis r sc = true)
    {x : Code d} {T : Submodule Bit (Cube (r+4))}
    (rep : ∀ a : Cells r, (maskAt r sc x).testBit a.val = true ↔ vector a ∈ T) :
    Models T sc.basis x.val ∧ PhysicalFourierBounds.Image T 66 :=
  model_of_mask_at patterns sv all rep

end Levine.GraphCutSpan.Fixed.Symmetry
