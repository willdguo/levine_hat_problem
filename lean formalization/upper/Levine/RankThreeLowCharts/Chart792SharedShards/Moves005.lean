import Levine.RankThreeLowCharts.Chart792SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart792
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 97193 97225 :=
  @SpaceCensus.CensusTable.tile moveAndRange 97193 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 97225 97257 :=
  @SpaceCensus.CensusTable.tile moveAndRange 97225 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 97193 97257 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart792
