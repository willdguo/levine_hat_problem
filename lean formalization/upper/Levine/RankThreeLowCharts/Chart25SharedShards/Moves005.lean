import Levine.RankThreeLowCharts.Chart25SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart25
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 17238 17270 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17238 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 17270 17302 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17270 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 17238 17302 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart25
