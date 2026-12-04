import Levine.ArchivePhysicalBase
import Levine.RankSevenRemainingCores
import Levine.RankSevenFrozenBudget
import Levine.RankSevenData.R02M03
import Levine.RankSevenData.R02M05
import Levine.RankSevenData.R02M06
import Levine.RankSevenData.R02M07
import Levine.RankSevenData.R02M09
import Levine.RankSevenData.R02M10
import Levine.RankSevenData.R02M13

/-! On archive row two, the eight constrained edges have thirteen incidence
patterns. Twelve have a parallel pair that fixes a negative Fourier
coefficient in the physical annihilator. The sole remaining pattern is
a wheel on five distinct hats. -/

namespace Levine.RankSeven.RowTwoWheel

open Anchor Quotient CutSpace QuotientBridge SpaceCensus Finset GraphReduction GraphicMinor
open RankEight.Fourier RemainingCores Frozen
open scoped BigOperators Classical

set_option maxHeartbeats 6000000
set_option maxRecDepth 32768

def wheel : List ℕ := [28,42,228,32579,32657]

def HasWheel {n : ℕ} (d : Levine.Catalogue.Diagram n) : Prop :=
  ∃ hats : List (Fin n), hats.Nodup ∧
    (hats.map (fun k => Cores.tagAt (loc 1) (cutMap d.first d.second (vertex k)))) = wheel ∧
    ∀ s, d.first (loc 1 s) ∈ hats ∧ d.second (loc 1 s) ∈ hats

private def left : Fin 7 → Fin 15 := ![0,0,1,3,0,0,0]
private def right : Fin 7 → Fin 15 := ![1,2,2,7,3,4,5]
private def tag : Fin 7 → Fin 16 := ![3,5,6,7,9,10,13]

private theorem repeated (g : List ℕ) (h : g ∈ graphList (pattern 1)) (other : g ≠ wheel) :
    ∃ t : Fin 7, ∀ w ∈ g, w.testBit (left t).val = w.testBit (right t).val := by
  have check : (graphList (pattern 1)).all (fun l => l == wheel ||
      (List.finRange 7).any (fun t => l.all (fun w =>
        w.testBit (left t).val == w.testBit (right t).val))) = true := by decide
  have ok := Bool.or_eq_true_iff.mp (List.all_eq_true.mp check _ h)
  rcases ok with eq | tested
  · exact (other (beq_iff_eq.mp eq)).elim
  · obtain ⟨t, _, chosen⟩ := List.any_eq_true.mp tested
    exact ⟨t, fun w hw => beq_iff_eq.mp (List.all_eq_true.mp chosen w hw)⟩

private theorem axis_fields (t : Fin 7) :
    pairing (axis (tag t)) = field 1 (left t) + field 1 (right t) := by
  have on_base : ∀ (e : Fin 7) (u : Fin 11), pairing (axis (tag e)) (coordinate u) =
      (field 1 (left e) + field 1 (right e)) (coordinate u) := by decide +kernel
  apply LinearMap.ext
  intro z
  rw [←dual_ext (pairing (axis (tag t))) z, ←dual_ext (field 1 (left t) + field 1 (right t)) z]
  exact congrArg (fun c => pairing c z) (funext (on_base t))

private theorem axis_of_other {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (image : LinearMap.range (projected d.first d.second) = decode (Archive.basis 7 2))
    (other : ¬HasWheel d) : ∃ t : Fin 7, axis (tag t) ∈ orthogonal (physical d 2) := by
  obtain ⟨hats,nd,hg,ends⟩ := physical_graphs d.first d.second d.distinct 1 image
  obtain ⟨t,repeats⟩ := repeated _ hg (fun eq => other ⟨hats,nd,eq,ends⟩)
  let a := loc 1 (left t)
  let b := loc 1 (right t)
  have equalStar (h : Fin n) : cutMap d.first d.second (vertex h) a = cutMap d.first d.second (vertex h) b := by
    by_cases hm : h ∈ hats
    · have he := repeats _ (List.mem_map_of_mem hm)
      simp only [Cores.tagAt, encode_testBit] at he
      exact (by decide : ∀ a b : Bit, decide (a≠0) = decide (b≠0) → a=b) _ _ he
    · have a₁ : h≠d.first a := fun e => hm (e ▸ (ends (left t)).1)
      have a₂ : h≠d.second a := fun e => hm (e ▸ (ends (left t)).2)
      have b₁ : h≠d.first b := fun e => hm (e ▸ (ends (right t)).1)
      have b₂ : h≠d.second b := fun e => hm (e ▸ (ends (right t)).2)
      simp only [star_value, if_neg a₁, if_neg a₂, if_neg b₁, if_neg b₂]
  have equalCut (x : Observations n) : cutMap d.first d.second x a = cutMap d.first d.second x b := by
    rw [←sum_vertices x, map_sum]
    simp only [Finset.sum_apply, map_smul, Pi.smul_apply, equalStar]
  refine ⟨t, ?_⟩
  change pairing (axis (tag t)) ∈ (physical d 2).dualAnnihilator
  rw [Submodule.mem_dualAnnihilator]
  intro z hz
  obtain ⟨x,hx⟩ := hz
  change cutMap d.first d.second x = Ambient.packed 7 2 z at hx
  rw [axis_fields, LinearMap.add_apply]
  change Ambient.packed 7 2 z a + Ambient.packed 7 2 z b = 0
  rw [←hx, equalCut]
  exact (by decide : ∀ u : Bit, u+u=0) _

private def upper : Fin 7 → Fin 16 → ℤ := ![Data.R02M03.upper,Data.R02M05.upper,Data.R02M06.upper,Data.R02M07.upper,Data.R02M09.upper,Data.R02M10.upper,Data.R02M13.upper]
private def fixed : Fin 7 → Fin 16 → ℤ := ![Data.R02M03.fixed,Data.R02M05.fixed,Data.R02M06.fixed,Data.R02M07.fixed,Data.R02M09.fixed,Data.R02M10.fixed,Data.R02M13.fixed]

private theorem marked_verified (t : Fin 7) : Spectrum.capVerified (price 2 (tag t)) (upper t) := by
  fin_cases t
  · exact Data.R02M03.certificate
  · exact Data.R02M05.certificate
  · exact Data.R02M06.certificate
  · exact Data.R02M07.certificate
  · exact Data.R02M09.certificate
  · exact Data.R02M10.certificate
  · exact Data.R02M13.certificate

private theorem marked_fixed (t : Fin 7) :
    coefficient (price 2 (tag t)) (axis (tag t)) ≤ fixed t (tag t) := by
  fin_cases t
  · exact Data.R02M03.point_bound _
  · exact Data.R02M05.point_bound _
  · exact Data.R02M06.point_bound _
  · exact Data.R02M07.point_bound _
  · exact Data.R02M09.point_bound _
  · exact Data.R02M10.point_bound _
  · exact Data.R02M13.point_bound _

private theorem budget : ∀ t : Fin 7,
    5*(∑ w : Fin 16, total (tag t) (fixed t (tag t)) (upper t) w) ≤ BitScores.threshold (tag t)*2048 :=
  by decide +kernel

theorem price_of_other {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (image : LinearMap.range (projected d.first d.second) = decode (Archive.basis 7 2))
    (other : ¬HasWheel d) : ∃ w, VisibleCensus.priceCheck d w := by
  obtain ⟨t, ht⟩ := axis_of_other d image other
  exact ⟨_, pay_all d 2 (tag t) (tag t) image (axis (tag t)) (syndrome_axis _) ht _ _
    (marked_verified t) (marked_fixed t) (budget t)⟩

/-- Every strict high-score rule on row two has this wheel among its eight marked edges. -/
theorem high_hasWheel {n : ℕ} (d : Levine.Catalogue.Diagram n)
    (image : LinearMap.range (projected d.first d.second) = decode (Archive.basis 7 2))
    (f : FiniteGame.Word n → Four →ₗ[Bit] Bit) (high : GraphRelabel.High d.first d.second f) :
    HasWheel d := by
  by_contra other
  obtain ⟨w, hw⟩ := price_of_other d image other
  obtain ⟨p, hp⟩ := ArchivePhysical.exists_high_decoder d (Function.Embedding.refl _) f high
  exact VisibleCensus.price_excludes d w hw p hp

end Levine.RankSeven.RowTwoWheel
