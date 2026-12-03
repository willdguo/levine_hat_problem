import Levine.RankSevenData.GlueRoster
import Levine.RankSevenData.GlueThreeEdges

/-! Reading a boundary on a single coordinate recovers the label of that
exterior edge. If the edge has just one old endpoint, its label determines
exactly which old hat it meets. -/

namespace Levine.RankSeven.GlueEndpoints

open Anchor Quotient GraphicMinor RankEight.Fourier SpaceCensus
open private distinct_labels from Levine.RankSevenData.GlueLabels

theorem single_bit {t : ℕ} (mask : Fin t → ℕ) (j : Fin t) :
    GlueEncoding.applyBits mask (2^j.val) = mask j := by
  have fold (l : List (Fin t)) (nd : l.Nodup) :
      (l.map (fun i => if j = i then mask i else 0)).foldr (· ^^^ ·) 0 =
        if j ∈ l then mask j else 0 := by
    induction l with
    | nil => simp
    | cons i l ih =>
      obtain ⟨absent, rest⟩ := List.nodup_cons.mp nd
      by_cases h : j = i
      · subst i
        simp [ih rest, absent]
      · simp [ih rest, h]
  simpa only [GlueEncoding.applyBits, List.ofFn_eq_map, Nat.testBit_two_pow,
    decide_eq_true_eq, ←Fin.ext_iff, List.mem_finRange, if_true] using
    fold (List.finRange t) (List.nodup_finRange _)

theorem old_endpoint {n t c : ℕ} (hat : Fin c ↪ Fin n) (root : Fin n)
    (apart : ∀ j, hat j ≠ root) (p q : Fin t → Fin n) (j : Fin t) (a : Fin n)
    (hr : a ∈ GluePhysical.oldSet hat root)
    (one : GlueParity.oldCount p q (GluePhysical.oldSet hat root) j = 1)
    (word : GlueLabels.label hat (p j) ^^^ GlueLabels.label hat (q j) = GlueLabels.label hat a) :
    ∃ b, GlueThreeEdges.Ends (p j) (q j) a b := by
  let O := GluePhysical.oldSet hat root
  have no (v : Fin n) (hv : v ∉ O) : GlueLabels.label hat v = 0 :=
    GlueLabels.absent hat v ((GluePhysical.outside_iff hat root v).mp hv).2
  by_cases left : p j ∈ O <;> by_cases right : q j ∈ O
  · change (if p j ∈ O then 1 else 0)+(if q j ∈ O then 1 else 0) = 1 at one
    simp [left, right] at one
  · have same : p j = a := by
      by_contra diff
      exact distinct_labels hat root apart left hr diff (by simpa only [no _ right, Nat.xor_zero] using word)
    exact ⟨q j, Or.inl (Prod.ext same rfl)⟩
  · have same : q j = a := by
      by_contra diff
      exact distinct_labels hat root apart right hr diff (by simpa only [no _ left, Nat.zero_xor] using word)
    exact ⟨p j, Or.inr (Prod.ext rfl same)⟩
  · change (if p j ∈ O then 1 else 0)+(if q j ∈ O then 1 else 0) = 1 at one
    simp [left, right] at one

end Levine.RankSeven.GlueEndpoints
