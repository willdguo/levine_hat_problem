import Levine.RankThreeLowCharts.Chart720SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart720
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 92237 92269 :=
  @SpaceCensus.CensusTable.tile moveAndRange 92237 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 92269 92301 :=
  @SpaceCensus.CensusTable.tile moveAndRange 92269 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 92237 92301 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 92301 92333 :=
  @SpaceCensus.CensusTable.tile moveAndRange 92301 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 92333 92363 :=
  @SpaceCensus.CensusTable.tile moveAndRange 92333 30 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 92301 92363 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart720
