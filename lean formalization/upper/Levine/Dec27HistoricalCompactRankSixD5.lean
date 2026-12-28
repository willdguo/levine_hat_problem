import Levine.Dec27HistoricalEarlierCompactD5
import Levine.Dec27HistoricalRankSixCompleteD5

namespace Levine.Dec27HistoricalCompactRankSixD5
open SpaceCensus PhysicalChartRanks

theorem mask_eq : Dec27HistoricalEarlierCompactD5.mask 6 = Dec27HistoricalRankSixCompleteD5.earlierMask := rfl

theorem checked (k : Fin (Archive.count 6)) (h : (Dec27HistoricalEarlierCompactD5.mask 6).testBit k.val = true) :
    Checked (Archive.basis 6 k.val) := by
  intro n
  have h' : (Dec27HistoricalRankSixCompleteD5.earlierMask).testBit k.val = true := by
    rw [← mask_eq]
    exact h
  exact @Dec27HistoricalRankSixCompleteD5.checked k h' n

end Levine.Dec27HistoricalCompactRankSixD5
