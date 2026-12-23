import Levine.RankThreeLowCharts.Chart241SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart241
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 49218 49250 :=
  @SpaceCensus.CensusTable.tile moveAndRange 49218 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 49250 49282 :=
  @SpaceCensus.CensusTable.tile moveAndRange 49250 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 49218 49282 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart241
