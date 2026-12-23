import Levine.RankThreeLowCharts.Chart434SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart434
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 69346 69378 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69346 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 69378 69410 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69378 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 69346 69410 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart434
