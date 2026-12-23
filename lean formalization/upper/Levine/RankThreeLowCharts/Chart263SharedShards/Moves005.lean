import Levine.RankThreeLowCharts.Chart263SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart263
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 53750 53782 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53750 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 53782 53814 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53782 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 53750 53814 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart263
