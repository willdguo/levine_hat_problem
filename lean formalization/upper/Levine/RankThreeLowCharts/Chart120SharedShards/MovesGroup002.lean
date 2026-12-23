import Levine.RankThreeLowCharts.Chart120SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart120
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 38143 38161 :=
  @SpaceCensus.CensusTable.tile moveAndRange 38143 18 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 38143 38161 :=
  tile8_0

end Levine.RankThreeLowCharts.Chart120
