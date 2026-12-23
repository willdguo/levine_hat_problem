import Levine.RankThreeLowCharts.Chart264SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart264
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 54532 54564 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54532 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 54564 54596 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54564 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 54532 54596 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart264
