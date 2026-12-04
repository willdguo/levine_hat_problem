import Levine.RankThreeLowMoves
import Levine.RankThreeLowModel
import Levine.RankThreeLowCapChecks
import Levine.RankThreeTerminal
import Levine.LowSignedMatrixRecord
import Levine.PhysicalChartPredicate

/-! Each sorted physical layout is transported to an orbit representative.
Its uniform price handles all ordinary signs simultaneously. Every exceptional
sign has a checked price or a directed relabeling to the published census. -/
namespace Levine.RankThreeLowSigned

open Anchor CutSpace FiniteGame QuotientBridge PhysicalChartRanks
open RankThreeLowData RankThreeLowModel
open private compose from Levine.CensusPruning

abbrev stars := RankThreeLowData.stars

set_option maxRecDepth 65536 in
private theorem terminalLinks : links.all (fun u =>
    decide ((⟨u.2, RankThreeLowModel.stars u.1⟩ : Terminal.Signature) ∈ RankThreeTerminal.signatures)) = true :=
  by kernel_check_true

theorem listed_of_checks
    (moves : SpaceCensus.CensusTable.Holds RankThreeLowData.moveTest 0 116067)
    (targets : SpaceCensus.CensusTable.Holds RankThreeLowModel.test 0 50489)
    (k id : ℕ) {n : ℕ} {i j : Point → Fin n}
    (p : LowStarChart.Pattern i j (stars k id))
    (f : Word n → Four →ₗ[Bit] Bit) (high : GraphRelabel.High i j f) : VisibleCensus.Listed i j := by
  let a := address k id
  by_cases inside : a < 116067 ∧ a < RankThreeLowData.upper k
  · have hmove := moves a (Nat.zero_le _) inside.1
    let v := flat a
    have same : stars k id = unpackStars v := by
      change unpackStars (if a < 116067 ∧ a < RankThreeLowData.upper k then flat a else 0) = _
      rw [if_pos inside]
    have carried : GraphRankOne.Carries (unpackStars v) i j := same ▸ p.carries
    obtain ⟨bound, moveOK⟩ := Bool.and_eq_true_iff.mp hmove
    let q := RankThreeLowModel.row (target v)
    have tested := targets (target v) (Nat.zero_le _) (of_decide_eq_true bound)
    obtain ⟨shape, checks⟩ := Bool.and_eq_true_iff.mp tested
    have prices : q.matrixChecked RankThreeLowProfiles.profile cost links = true := by
      simp only [LowSigned.Row.matrixChecked, Bool.and_eq_true] 
      simp only [Bool.and_eq_true] at checks
      obtain ⟨⟨⟨reads, sparse⟩, individual⟩, terminal⟩ := checks
      exact ⟨⟨⟨reads, RankThreeSparse.sound q.layout RankThreeLowProfiles.profile q.tags
        (RankThreeSparse.mask (target v)) q.exception sparse
        (fun c hc => RankThreeLowModel.allCaps c (Nat.zero_le _) hc)⟩, individual⟩, terminal⟩
    obtain ⟨z, c, real⟩ := LowUnsigned.normalize_of_transport (PhysicalWideMoves.transport moveOK)
      q.layout (LowUnsigned.facts_of_check shape) i j carried
    have mem := q.terminal_of_matrix RankThreeLowProfiles.profile cost links prices z real (c.selector f)
      (GraphRelabel.high_change c i j f high)
    have hit := of_decide_eq_true (List.all_eq_true.mp terminalLinks _ mem)
    obtain ⟨s, hs, ⟨r⟩⟩ := RankThreeTerminal.published_of_mem hit
    obtain ⟨e, sameChange⟩ := compose c r.change
    exact ⟨s, hs, e, by rw [sameChange, sameChange]; exact r.realizes _ _ real⟩
  · have empty : stars k id = [] := by
      change unpackStars (if a < 116067 ∧ a < RankThreeLowData.upper k then flat a else 0) = []
      rw [if_neg inside]
      rfl
    have h := (p.ends (numbered 0)).1
    have noHats : p.hats = [] := List.map_eq_nil_iff.mp (p.names.trans empty)
    simp [noHats] at h

end Levine.RankThreeLowSigned
