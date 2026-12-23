import Levine.RankThreeLowCharts.Chart266SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart266
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 55847 55879 :=
  @SpaceCensus.CensusTable.tile moveAndRange 55847 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 55879 55911 :=
  @SpaceCensus.CensusTable.tile moveAndRange 55879 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 55847 55911 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart266
