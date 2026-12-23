import Levine.RankThreeLowCharts.Chart161SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart161
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 40354 40386 :=
  @SpaceCensus.CensusTable.tile moveAndRange 40354 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 40386 40409 :=
  @SpaceCensus.CensusTable.tile moveAndRange 40386 23 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 40354 40409 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart161
