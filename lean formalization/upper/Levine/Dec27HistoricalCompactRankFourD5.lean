import Levine.Dec27HistoricalEarlierCompactD5
import Levine.Dec27HistoricalRankFourCompleteD5

namespace Levine.Dec27HistoricalCompactRankFourD5
open SpaceCensus PhysicalChartRanks

theorem mask_eq : Dec27HistoricalEarlierCompactD5.mask 4 = Dec27HistoricalRankFourCompleteD5.earlierMask := rfl

theorem checked (k : Fin (Archive.count 4)) (h : (Dec27HistoricalEarlierCompactD5.mask 4).testBit k.val = true) :
    Checked (Archive.basis 4 k.val) := by
  intro n
  have h' : (Dec27HistoricalRankFourCompleteD5.earlierMask).testBit k.val = true := by
    rw [← mask_eq]
    exact h
  exact @Dec27HistoricalRankFourCompleteD5.checked k h' n

end Levine.Dec27HistoricalCompactRankFourD5
