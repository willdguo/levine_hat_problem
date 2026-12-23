import Levine.RankThreeLowCharts.Chart305SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart305
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 59687 59698 :=
  @SpaceCensus.CensusTable.tile moveAndRange 59687 11 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 59687 59698 :=
  tile6_0

end Levine.RankThreeLowCharts.Chart305
