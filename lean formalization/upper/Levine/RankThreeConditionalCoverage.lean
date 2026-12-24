import Levine.RankThreeVerified
import Levine.RankThreePostIndex
import Levine.RankThreePublishedMask
import Levine.Quotient.CensusBoolean

/-! Exhaust the original rank-three predicate without importing the 111
published extra proof wrappers. A literal mask is used only for arithmetic;
soundness of those bits is supplied explicitly to the conditional theorem. -/
namespace Levine.RankThreeConditionalCoverage
open SpaceCensus PhysicalChartRanks MiddleRankIndex
open private applies selectedThree remaining_three from Levine.MarkedCensusThree
open private choices_in_order from Levine.RankThreeSingleCharts
open private packedChoices from Levine.RankThreeSingleMarks
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option Elab.async false

private def coverTest (entry : ℕ × ℕ) : Bool :=
  !applies entry ||
    (RankThreeVerified.index.bits.testBit entry.2 ||
      (RankThreePostIndex.mask.testBit entry.2 ||
       RankThreePublishedMask.mask.testBit entry.2))

private theorem table_complete :
    packedChoices.toList.zipIdx.all coverTest = true := by kernel_check_true

theorem coverage (k : Fin (Archive.count 3))
    (keep : MarkedCensus.remaining 3 k.val = true) :
    (RankThreeVerified.index.bits.testBit k.val ||
      (RankThreePostIndex.index.bits.testBit k.val ||
       RankThreePublishedMask.mask.testBit k.val)) = true := by
  have paired : (List.range (Archive.count 3)).map (fun k => (RankThreeMasks.choice k, k)) =
      packedChoices.toList.zipIdx := by
    rw [← choices_in_order]
    apply List.ext_getElem
    · simp
    · intro k _ _
      simp only [List.getElem_map, List.getElem_range, List.getElem_zipIdx, Nat.zero_add]
  have mem : (RankThreeMasks.choice k.val, k.val) ∈ packedChoices.toList.zipIdx := by
    rw [← paired]
    exact List.mem_map.mpr ⟨k.val, List.mem_range.mpr k.isLt, rfl⟩
  have hs : selectedThree k.val = true := (remaining_three k).symm.trans keep
  have ha : applies (RankThreeMasks.choice k.val, k.val) = true := by
    simpa only [applies, selectedThree] using hs
  have yes := List.all_eq_true.mp table_complete _ mem
  simpa only [coverTest, ha, Bool.not_true, Bool.false_or, RankThreePostIndex.bits_eq] using yes

theorem checked (published : Verified 3)
    (exactMask : published.bits = RankThreePublishedMask.mask)
    (k : Fin (Archive.count 3)) (keep : MarkedCensus.remaining 3 k.val = true) :
    Checked (Archive.basis 3 k.val) := by
  rcases Bool.or_eq_true_iff.mp (coverage k keep) with old | extra
  · exact RankThreeVerified.index.sound k old
  rcases Bool.or_eq_true_iff.mp extra with post | pub
  · exact RankThreePostIndex.index.sound k post
  · exact published.sound k (by simpa only [exactMask] using pub)

end Levine.RankThreeConditionalCoverage
