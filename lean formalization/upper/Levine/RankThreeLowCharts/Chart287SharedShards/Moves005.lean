import Levine.RankThreeLowCharts.Chart287SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart287
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 58193 58209 :=
  @SpaceCensus.CensusTable.tile moveAndRange 58193 16 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 58193 58209 :=
  tile5_0

end Levine.RankThreeLowCharts.Chart287
