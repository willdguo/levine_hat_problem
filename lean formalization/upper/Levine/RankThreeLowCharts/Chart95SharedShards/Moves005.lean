import Levine.RankThreeLowCharts.Chart95SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart95
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 32591 32623 :=
  @SpaceCensus.CensusTable.tile moveAndRange 32591 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 32623 32655 :=
  @SpaceCensus.CensusTable.tile moveAndRange 32623 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 32591 32655 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart95
