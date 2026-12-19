import Levine.RankThreeLowMoves
import Levine.RankThreeLowTest
import Levine.LowUnsignedGeometry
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

private def linkSignature (u : ℕ × ℕ) : Terminal.Signature :=
  ⟨u.2, RankThreeLowModel.stars u.1⟩

/- The low table and the relabeling certificates list exactly the same
193 terminal signatures in the same order. -/
set_option maxRecDepth 65536 in
set_option exponentiation.threshold 4096 in
set_option maxHeartbeats 0 in
private theorem terminalLinks : links.map linkSignature = RankThreeTerminal.signatures := by
  rfl

theorem listed_of_profile (bank : ℕ → LowSigned.Profile)
    (caps : ∀ c < 32768, RankThreeSparse.capTest bank c = true)
    (moves : SpaceCensus.CensusTable.Holds RankThreeLowData.moveTest 0 116067)
    (targets : SpaceCensus.CensusTable.Holds (RankThreeLowModel.testWith bank) 0 50489)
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
    rw [moveTest, PackedMoves.direct_eq] at hmove
    obtain ⟨bound, moveOK⟩ := Bool.and_eq_true_iff.mp hmove
    let q := RankThreeLowModel.row (target v)
    have tested := targets (target v) (Nat.zero_le _) (of_decide_eq_true bound)
    obtain ⟨shape, checks⟩ := Bool.and_eq_true_iff.mp tested
    have shapeFacts : LowUnsigned.ShapeFacts q.layout q.stars := LowUnsigned.facts_of_check shape
    have prices : q.matrixChecked bank cost links = true := by
      simp only [LowSigned.Row.matrixChecked, Bool.and_eq_true]
      simp only [Bool.and_eq_true] at checks
      obtain ⟨⟨sparse, individual⟩, terminal⟩ := checks
      have reads := decide_eq_true (reads_of_shape shapeFacts)
      have size : q.tags.size = 2^q.layout.count :=
        (cuts_size q.stars).trans (congrArg (fun n => 2^n) shapeFacts.length)
      have checked := RankThreeSparse.paired_sound _ _ _ _ _ size sparse
      exact ⟨⟨⟨reads, RankThreeSparse.sound q.layout bank q.tags
        (RankThreeSparse.mask (target v)) q.exception (cut_word shapeFacts) checked
        caps⟩, individual⟩, terminal⟩
    obtain ⟨transport⟩ := PackedMoves.sound moveOK
    obtain ⟨z, c, real⟩ := LowUnsigned.normalize_of_transport transport
      q.layout shapeFacts i j carried
    have mem := q.terminal_of_matrix bank cost links prices z real (c.selector f)
      (GraphRelabel.high_change c i j f high)
    have hit : linkSignature (q.number, z.val) ∈ RankThreeTerminal.signatures := by
      rw [← terminalLinks]
      exact List.mem_map_of_mem mem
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
