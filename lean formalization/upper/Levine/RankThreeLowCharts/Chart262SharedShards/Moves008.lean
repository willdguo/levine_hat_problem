import Levine.RankThreeLowCharts.Chart262SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart262
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 52920 52952 :=
  @SpaceCensus.CensusTable.tile moveAndRange 52920 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 52952 52984 :=
  @SpaceCensus.CensusTable.tile moveAndRange 52952 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 52920 52984 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart262
