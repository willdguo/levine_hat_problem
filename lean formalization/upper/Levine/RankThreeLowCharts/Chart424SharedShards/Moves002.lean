import Levine.RankThreeLowCharts.Chart424SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart424
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 67731 67763 :=
  @SpaceCensus.CensusTable.tile moveAndRange 67731 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 67763 67795 :=
  @SpaceCensus.CensusTable.tile moveAndRange 67763 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 67731 67795 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart424
