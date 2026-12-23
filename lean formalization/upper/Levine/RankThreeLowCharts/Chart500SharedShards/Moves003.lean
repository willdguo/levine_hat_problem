import Levine.RankThreeLowCharts.Chart500SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart500
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 79358 79390 :=
  @SpaceCensus.CensusTable.tile moveAndRange 79358 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 79390 79422 :=
  @SpaceCensus.CensusTable.tile moveAndRange 79390 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 79358 79422 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart500
