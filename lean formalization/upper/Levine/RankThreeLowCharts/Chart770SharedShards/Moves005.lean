import Levine.RankThreeLowCharts.Chart770SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart770
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 94943 94975 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94943 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 94975 95007 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94975 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 94943 95007 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart770
