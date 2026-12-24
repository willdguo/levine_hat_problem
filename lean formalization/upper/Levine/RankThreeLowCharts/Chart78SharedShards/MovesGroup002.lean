import Levine.RankThreeLowCharts.Chart78SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart78
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 29193 29218 :=
  @SpaceCensus.CensusTable.tile moveAndRange 29193 25 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 29193 29218 :=
  tile8_0

end Levine.RankThreeLowCharts.Chart78
