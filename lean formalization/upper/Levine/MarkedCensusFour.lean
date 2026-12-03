import Levine.UpperMarkedCensus
import Levine.CertifiedCensusCounts
import Levine.RankFourMarkedData.Range0
import Levine.RankFourMarkedData.Range744
import Levine.RankFourMarkedData.Range1488

/-! The three checked marked-edge ranges give an upper count on
the outstanding physical graphs in rank four. -/
namespace Levine.MarkedCensus
open SpaceCensus SpaceCensus.CensusTable

private def receivedFour (k : ℕ) := CertifiedCensus.afterReceipts 4 k &&
  !(decide (k<2232) && RankFourMarked.selected k)

private theorem passesFour {k : ℕ} (h : remaining 4 k = true) : receivedFour k = true := by
  obtain ⟨old, unpaid⟩ := Bool.and_eq_true_iff.mp h
  have received := CertifiedCensus.remaining_implies_afterReceipts old
  simp only [receivedFour, received, Bool.true_and, Bool.not_eq_true']
  by_cases early : k < 2232
  · have proofs := join RankFourMarked.markedFrom0 (join RankFourMarked.markedFrom744 RankFourMarked.markedFrom1488)
    have good := proofs k (Nat.zero_le _) early
    simpa [marked, choice, good, early] using unpaid
  · simp [early]

set_option maxRecDepth 65536 in
set_option maxHeartbeats 0 in
private theorem four_table : ((List.range (Archive.count 4)).filter receivedFour).length = 4609 := by
  decide +kernel

theorem four_count_le : ((List.range (Archive.count 4)).filter (remaining 4)).length ≤ 4609 := by
  let rows := List.range (Archive.count 4)
  have together : (rows.filter receivedFour).filter (remaining 4) = rows.filter (remaining 4) := by
    rw [List.filter_filter]
    apply List.filter_congr
    intro k _
    cases h : remaining 4 k with
    | false => rfl
    | true => simp [passesFour h]
  rw [← four_table]
  change (rows.filter (remaining 4)).length ≤ (rows.filter receivedFour).length
  rw [← together]
  exact List.length_filter_le ..

end Levine.MarkedCensus
