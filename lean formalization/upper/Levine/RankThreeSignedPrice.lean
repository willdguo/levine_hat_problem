import Levine.RankThreeCutProfiles
import Levine.LowSignedUniform
import Levine.LowStarChart

/-! The uniform exterior price bounds all 1,024 orientations at once.
The physical hats can be part of an arbitrarily large ambient stack. -/
namespace Levine.RankThreeSigned

open Anchor CutSpace FiniteGame LowSigned QuotientBridge Terminal

structure Record where
  stars : List ℕ
  layout : Layout
  tags : Array ℕ

def Record.test (r : Record) :=
  decide (r.layout.Reads r.stars) && r.layout.uniformOK profileAt r.tags 0

abbrev Verified := {r : Record // r.test = true}

theorem rejects (r : Verified) {n : ℕ} {i j : Point → Fin n} (dist : ∀ v, i v ≠ j v)
    (pattern : LowStarChart.Pattern i j r.val.stars) (f : Word n → Four →ₗ[Bit] Bit) :
    ¬GraphRelabel.High i j f := by
  intro high
  obtain ⟨read, uniform⟩ := Bool.and_eq_true_iff.mp r.property
  obtain ⟨z, c, _, realization⟩ := CensusOrientation.signed_record i j
    (LinearEquiv.refl Bit Four) dist pattern.hats pattern.distinct pattern.tag
    pattern.reads pattern.ends
  rw [pattern.names] at realization
  have bound := r.val.layout.uniform_paid profileAt r.val.tags 0 uniform z (by simp)
  exact r.val.layout.rejects_signature (fun _ => 1) z ⟨0, by decide⟩ bound r.val.stars
    (of_decide_eq_true read) realization (c.selector f) (GraphRelabel.high_change c i j f high)

end Levine.RankThreeSigned
