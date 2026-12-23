import Levine.RankThreeLowCharts.Chart25SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart25
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 17302 17326 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17302 24 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 17302 17326 :=
  tile6_0

end Levine.RankThreeLowCharts.Chart25
