import Levine.RankThreeLowCharts.Chart811SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart811
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 98174 98206 :=
  @SpaceCensus.CensusTable.tile moveAndRange 98174 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 98206 98238 :=
  @SpaceCensus.CensusTable.tile moveAndRange 98206 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 98174 98238 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart811
