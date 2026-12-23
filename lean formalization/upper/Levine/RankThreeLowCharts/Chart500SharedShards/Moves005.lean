import Levine.RankThreeLowCharts.Chart500SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart500
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 79486 79518 :=
  @SpaceCensus.CensusTable.tile moveAndRange 79486 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 79518 79550 :=
  @SpaceCensus.CensusTable.tile moveAndRange 79518 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 79486 79550 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart500
