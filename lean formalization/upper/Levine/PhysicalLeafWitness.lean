import Levine.PhysicalStarParity
import Levine.PhysicalCutMaskStars
import Levine.GradientMask

/-! If every vertex star has even parity on a set of slots, then every
cut has even parity there. One odd cut of the proposed cut space
therefore rules out the whole leaf of the star search. -/
namespace Levine.PhysicalLeafWitness
open Anchor CutSpace QuotientBridge RankSeven.Ambient PhysicalCutMasks SpaceCensus
open GraphicMinor.Codes (Code vector)

/-- The witness gives one actual cut and a parity relation holding at
every proposed vertex. Repeated vertex masks pose no problem. -/
theorem excludes {r k m n : ℕ} {i j : Point → Fin n} (rep : Represents r k m i j)
    (field : Code (r+4) → ℕ) (correct : ∀ x,GradientMask.signBits (field x)=packed r k (vector x))
    (s : List ℕ) (pattern : LowStarChart.Pattern i j s) (edges : List (Fin 15))
    (stars : s.all (fun t => !odd edges t)=true) (x : Code (r+4)) (active : m.testBit x.val=true)
    (violation : odd edges (field x)=true) : False := by
  have zero : PhysicalStarPatterns.spanOf s ≤ LinearMap.ker (form edges) := by
    apply Submodule.span_le.mpr
    rintro _ ⟨t,belongs,rfl⟩
    change form edges (LowStarChart.star t)=0
    have law := List.all_eq_true.mp stars t belongs
    have no : odd edges t=false := by
      cases h : odd edges t <;> simp_all
    rw [read,no]
    rfl
  have actual : LowStarChart.star (field x)∈LinearMap.range (cutMap i j) := by
    change GradientMask.signBits (field x)∈_
    rw [correct]
    exact (rep x).mp active
  rw [PhysicalStarPatterns.cut_span pattern] at actual
  have impossible := zero actual
  change form edges (LowStarChart.star (field x))=0 at impossible
  rw [read,violation,if_pos rfl] at impossible
  exact one_ne_zero impossible

end Levine.PhysicalLeafWitness
