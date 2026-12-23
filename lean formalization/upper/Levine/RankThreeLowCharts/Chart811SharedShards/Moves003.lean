import Levine.RankThreeLowCharts.Chart811SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart811
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 98110 98142 :=
  @SpaceCensus.CensusTable.tile moveAndRange 98110 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 98142 98174 :=
  @SpaceCensus.CensusTable.tile moveAndRange 98142 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 98110 98174 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart811
