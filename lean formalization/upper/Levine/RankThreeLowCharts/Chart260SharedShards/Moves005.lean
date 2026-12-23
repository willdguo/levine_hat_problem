import Levine.RankThreeLowCharts.Chart260SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart260
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 51648 51680 :=
  @SpaceCensus.CensusTable.tile moveAndRange 51648 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 51680 51712 :=
  @SpaceCensus.CensusTable.tile moveAndRange 51680 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 51648 51712 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart260
