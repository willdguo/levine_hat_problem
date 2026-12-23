import Levine.RankThreeLowCharts.Chart263SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart263
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds moveAndRange 54006 54038 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54006 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 54038 54070 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54038 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 54006 54070 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

end Levine.RankThreeLowCharts.Chart263
