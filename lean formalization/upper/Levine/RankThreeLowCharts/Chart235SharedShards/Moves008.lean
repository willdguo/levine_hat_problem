import Levine.RankThreeLowCharts.Chart235SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart235
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 47807 47839 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47807 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 47839 47871 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47839 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 47807 47871 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart235
