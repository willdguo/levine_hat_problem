import Levine.Dec27HistoricalEarlierCompactD5
import Levine.Dec27HistoricalRankFiveComplete

namespace Levine.Dec27HistoricalCompactRankFiveD5
open SpaceCensus PhysicalChartRanks

theorem mask_eq : Dec27HistoricalEarlierCompactD5.mask 5 = Dec27HistoricalDeltaD5.d5Earlier5 := rfl

theorem checked (k : Fin (Archive.count 5)) (h : (Dec27HistoricalEarlierCompactD5.mask 5).testBit k.val = true) :
    Checked (Archive.basis 5 k.val) := by
  intro n
  have h' : (Dec27HistoricalDeltaD5.d5Earlier5).testBit k.val = true := by
    rw [← mask_eq]
    exact h
  exact @Dec27HistoricalRankFiveComplete.checked k h' n

end Levine.Dec27HistoricalCompactRankFiveD5
