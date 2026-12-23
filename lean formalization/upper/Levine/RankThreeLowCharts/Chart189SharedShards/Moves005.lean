import Levine.RankThreeLowCharts.Chart189SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart189
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 43498 43530 :=
  @SpaceCensus.CensusTable.tile moveAndRange 43498 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 43530 43562 :=
  @SpaceCensus.CensusTable.tile moveAndRange 43530 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 43498 43562 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart189
