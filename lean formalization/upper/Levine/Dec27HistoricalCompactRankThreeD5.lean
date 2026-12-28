import Levine.Dec27HistoricalEarlierCompactD5
import Levine.RankThreeConditionalJoin

namespace Levine.Dec27HistoricalCompactRankThreeD5
open SpaceCensus PhysicalChartRanks

theorem checked (k : Fin (Archive.count 3)) (h : MarkedCensus.remaining 3 k.val = true) :
    Checked (Archive.basis 3 k.val) := by
  intro n
  exact @RankThreeConditionalCoverage.complete k h n

end Levine.Dec27HistoricalCompactRankThreeD5
