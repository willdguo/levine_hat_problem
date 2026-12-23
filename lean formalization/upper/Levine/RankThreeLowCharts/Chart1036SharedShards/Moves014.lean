import Levine.RankThreeLowCharts.Chart1036SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1036
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile14_0 : Holds moveAndRange 106463 106495 :=
  @SpaceCensus.CensusTable.tile moveAndRange 106463 32 (by kernel_check_true)

private theorem tile14_1 : Holds moveAndRange 106495 106527 :=
  @SpaceCensus.CensusTable.tile moveAndRange 106495 32 (by kernel_check_true)

theorem movesRange14 : Holds moveAndRange 106463 106527 :=
  (SpaceCensus.CensusTable.join tile14_0 tile14_1)

end Levine.RankThreeLowCharts.Chart1036
