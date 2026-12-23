import Levine.RankThreeLowCharts.Chart99SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart99
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds moveAndRange 33536 33568 :=
  @SpaceCensus.CensusTable.tile moveAndRange 33536 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 33568 33600 :=
  @SpaceCensus.CensusTable.tile moveAndRange 33568 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 33536 33600 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart99
