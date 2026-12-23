import Levine.RankThreeLowCharts.Chart59SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart59
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 27031 27063 :=
  @SpaceCensus.CensusTable.tile moveAndRange 27031 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 27063 27095 :=
  @SpaceCensus.CensusTable.tile moveAndRange 27063 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 27031 27095 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart59
