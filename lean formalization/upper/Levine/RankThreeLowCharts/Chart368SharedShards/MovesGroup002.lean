import Levine.RankThreeLowCharts.Chart368SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart368
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 63293 63325 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63293 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 63325 63357 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63325 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 63293 63357 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

private theorem tile9_0 : Holds moveAndRange 63357 63382 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63357 25 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 63357 63382 :=
  tile9_0

end Levine.RankThreeLowCharts.Chart368
