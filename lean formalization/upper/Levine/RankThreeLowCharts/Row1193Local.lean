import Levine.RankThreeLowCharts.Row1193LocalCaps
import Levine.RankThreeLowUniversal
import Levine.RankThreeLowCharts.Insert
import Levine.RankThreeLowCharts.Replay1193

namespace Levine.RankThreeLocal1193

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

theorem listed_of_local_checks (bank : ℕ → LowSigned.Profile)
    (caps : let q := RankThreeLowModel.row 46721
      ∀ x : Fin (2^q.layout.count), RankThreeSparse.capTest bank q.tags[x.val]! = true)
    (k : ℕ) (inputs : ∀ id : ℕ, address k id < 116067 → address k id < RankThreeLowData.upper k →
      RankThreeLowData.moveTest (address k id) = true ∧
      RankThreeLowModel.testWith bank (target (flat (address k id))) = true ∧
      target (flat (address k id)) = 46721)
    (id : ℕ) {n : ℕ} {i j : Point → Fin n}
    (p : LowStarChart.Pattern i j (stars k id))
    (f : Word n → Four →ₗ[Bit] Bit) (high : GraphRelabel.High i j f) : VisibleCensus.Listed i j := by
  let a := address k id
  by_cases inside : a < 116067 ∧ a < RankThreeLowData.upper k
  · obtain ⟨hmove, tested, htarget⟩ := inputs id inside.1 inside.2
    let v := flat a
    have same : stars k id = unpackStars v := by
      change unpackStars (if a < 116067 ∧ a < RankThreeLowData.upper k then flat a else 0) = _
      rw [if_pos inside]
    have carried : GraphRankOne.Carries (unpackStars v) i j := same ▸ p.carries
    rw [moveTest, PackedMoves.direct_eq] at hmove
    obtain ⟨bound, moveOK⟩ := Bool.and_eq_true_iff.mp hmove
    let q := RankThreeLowModel.row (target v)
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
      exact ⟨⟨⟨reads, RankThreeSparse.sound_local q.layout bank q.tags
        (RankThreeSparse.mask (target v)) q.exception (cut_word shapeFacts) checked
        (by
          change ∀ x : Fin (2^(RankThreeLowModel.row (target v)).layout.count),
            RankThreeSparse.capTest bank (RankThreeLowModel.row (target v)).tags[x.val]! = true
          have ht : target v = 46721 := htarget
          rw [ht]
          exact caps)⟩, individual⟩, terminal⟩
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


set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem start1193 : address 1193 0 = 110456 :=
  of_decide_eq_true (by kernel_check_true)
private theorem stop1193 : RankThreeLowData.upper 1193 = 110460 :=
  of_decide_eq_true (by kernel_check_true)
private theorem price : RankThreeLowModel.test 46721 = true := by kernel_check_true
private theorem checkMove0 : moveTest 110456 = true := by kernel_check_true
private theorem target0 : target (flat 110456) = 46721 :=
  of_decide_eq_true (by kernel_check_true)
private theorem checkMove1 : moveTest 110457 = true := by kernel_check_true
private theorem target1 : target (flat 110457) = 46721 :=
  of_decide_eq_true (by kernel_check_true)
private theorem checkMove2 : moveTest 110458 = true := by kernel_check_true
private theorem target2 : target (flat 110458) = 46721 :=
  of_decide_eq_true (by kernel_check_true)
private theorem checkMove3 : moveTest 110459 = true := by kernel_check_true
private theorem target3 : target (flat 110459) = 46721 :=
  of_decide_eq_true (by kernel_check_true)
private theorem localChecks (id : ℕ) (_ : address 1193 id < 116067)
    (h : address 1193 id < RankThreeLowData.upper 1193) :
    moveTest (address 1193 id) = true ∧
      RankThreeLowModel.testWith RankThreeLowProfiles.profile
        (target (flat (address 1193 id))) = true ∧
      target (flat (address 1193 id)) = 46721 := by
  have eq : address 1193 id = address 1193 0 + id := by simp only [address, Nat.add_zero]
  rw [eq, start1193, stop1193] at h
  have choice : id = 0 ∨ id = 1 ∨ id = 2 ∨ id = 3 := by omega
  rw [eq, start1193]
  rcases choice with rfl | rfl | rfl | rfl
  · change moveTest 110456 = true ∧
      RankThreeLowModel.testWith RankThreeLowProfiles.profile (target (flat 110456)) = true ∧
      target (flat 110456) = 46721
    rw [target0]
    exact ⟨checkMove0, price, rfl⟩
  · change moveTest 110457 = true ∧
      RankThreeLowModel.testWith RankThreeLowProfiles.profile (target (flat 110457)) = true ∧
      target (flat 110457) = 46721
    rw [target1]
    exact ⟨checkMove1, price, rfl⟩
  · change moveTest 110458 = true ∧
      RankThreeLowModel.testWith RankThreeLowProfiles.profile (target (flat 110458)) = true ∧
      target (flat 110458) = 46721
    rw [target2]
    exact ⟨checkMove2, price, rfl⟩
  · change moveTest 110459 = true ∧
      RankThreeLowModel.testWith RankThreeLowProfiles.profile (target (flat 110459)) = true ∧
      target (flat 110459) = 46721
    rw [target3]
    exact ⟨checkMove3, price, rfl⟩

theorem listed (id : ℕ) {n : ℕ} {i j : Point → Fin n}
    (p : LowStarChart.Pattern i j (stars 1193 id))
    (f : Word n → Four →ₗ[Bit] Bit) (high : GraphRelabel.High i j f) : VisibleCensus.Listed i j :=
  listed_of_local_checks RankThreeLowProfiles.profile
    RankThreeLowModel.local1193Caps 1193 localChecks id p f high

end Levine.RankThreeLocal1193

namespace Levine.RankThreeLowCharts
open SpaceCensus GraphCutSpan PhysicalChartRanks

theorem checked1193Local : Checked (Archive.basis 3 1193) := by
  intro n i j
  refine GraphCutSpan.chart (by decide : 3+4 ≤ 11) row1193.chart MarkedCutTable.all_words
    (Archive.dim_of_rank (Archive.dims3 1193 (Nat.zero_le _) (by decide)))
    (by kernel_check_true) terminal1193
    (row1193.sound (by decide) tags1193 terminal1193 replay1193) ?_ i j
  intro m s accepted n i j _ _ pattern f high
  have hit : index1193.hits (RankThreeLowData.stars 1193) s = true := by
    rw [← LayoutIndex.lookupStars_eq, ← findStars_eq]
    exact accepted
  obtain ⟨id, ⟨ordered⟩⟩ := index1193.found hit pattern
  exact RankThreeLocal1193.listed id ordered f high

#print axioms checked1193Local

end Levine.RankThreeLowCharts
