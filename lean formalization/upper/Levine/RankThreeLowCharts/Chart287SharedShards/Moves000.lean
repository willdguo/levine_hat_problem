import Levine.RankThreeLowCharts.Chart287SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart287
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 57873 57905 :=
  @SpaceCensus.CensusTable.tile moveAndRange 57873 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 57905 57937 :=
  @SpaceCensus.CensusTable.tile moveAndRange 57905 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 57873 57937 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart287
