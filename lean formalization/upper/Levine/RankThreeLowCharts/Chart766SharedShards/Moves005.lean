import Levine.RankThreeLowCharts.Chart766SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart766
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 94583 94615 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94583 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 94615 94623 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94615 8 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 94583 94623 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart766
