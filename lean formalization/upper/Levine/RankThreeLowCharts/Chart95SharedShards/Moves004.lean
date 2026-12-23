import Levine.RankThreeLowCharts.Chart95SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart95
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 32527 32559 :=
  @SpaceCensus.CensusTable.tile moveAndRange 32527 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 32559 32591 :=
  @SpaceCensus.CensusTable.tile moveAndRange 32559 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 32527 32591 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart95
