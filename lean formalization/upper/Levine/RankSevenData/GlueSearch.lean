import Levine.RankSevenData.GlueRoster
import Levine.RankSevenData.GlueCost

/-! Once the search has the exact annihilator, a cut by its Fourier budget
pays for the chart. Every other physical realization reaches a terminal
boundary in the finite certificate. -/

namespace Levine.RankSeven.GlueSearch

open Anchor CutSpace Quotient QuotientBridge RankEight.Fourier SpaceCensus LowSigned
open SpaceCensus.Packed

theorem budget_or_terminal {n t c : ℕ} (d : Levine.Catalogue.Diagram n) (k : Fin 37)
    (image : LinearMap.range (projected d.first d.second) = decode (Archive.basis 7 k.val))
    (L : List ℕ) (single : ℕ) (ext : Fin t → ℕ) (old : Fin c → ℕ) (mask : Fin t → ℕ)
    (walk : GlueBoxes.Completes (GlueAssignments.choices c)
      (GlueAssignments.steps (GlueAssignments.capacity L single) (List.finRange t))
      (fun _ => 0) (GlueEncoding.applyBits mask))
    (q : List ℕ) (offset amount : ℕ) (B : GlueBoxes.Table) (finish : GlueBoxes.Boundary → Bool)
    (base : ∀ u z, value (GlueCost.positivePlanes q) (GlueEncoding.key ext old u z) ≤ B u 0 0 z)
    (one : ∀ u a b z, ∀ v ∈ GlueAssignments.choices c false,
      B u a b (z ^^^ v) ≤ B u (a+1) b z)
    (two : ∀ u a b z, ∀ v ∈ GlueAssignments.choices c true,
      B u a b (z ^^^ v) ≤ B u a (b+1) z)
    (checked : GlueBoxes.check B (GlueCost.limit offset amount L.length) L
      (GlueAssignments.choices c) finish
      (GlueAssignments.steps (GlueAssignments.capacity L single) (List.finRange t))
      (fun _ => 0) = true) :
    let read (u : ℕ) := GlueEncoding.key ext old u (GlueEncoding.applyBits mask u)
    LocalPrice.Exact d k (L.map read) →
      LocalPrice.Enough q offset amount (L.map read) ∨ finish (GlueEncoding.applyBits mask) = true := by
  intro read full
  let F u z := value (GlueCost.positivePlanes q) (GlueEncoding.key ext old u z)
  have permitted (w : Code) (hw : w ∈ L.map read) : FrequencyTree.startMask.testBit w.val = true := by
    have inside := (full w).mp hw
    simpa only [encoded_vector] using GlueCost.admissible
      (Ambient.covers d.first d.second image (Ambient.seven_rank k))
      (⟨vector w, inside⟩ : orthogonal (Frozen.physical d k))
  have positive (u : ℕ) (hu : u ∈ L) : 0 < F u (GlueEncoding.applyBits mask u) := by
    change 0 < value (GlueCost.positivePlanes q) (read u)
    rw [GlueCost.positive_at q _ (permitted _ (List.mem_map_of_mem hu))]
    exact Nat.zero_lt_succ _
  rcases GlueBoxes.sound L _ F B _ base one two finish walk positive checked with paid|later
  · apply Or.inl
    apply GlueCost.enough _ _ _ _ permitted
    simpa only [List.length_map, List.map_map, GlueBoxes.cost, Function.comp_apply, F, read] using paid
  · exact Or.inr later

end Levine.RankSeven.GlueSearch
