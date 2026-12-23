import Levine.RankThreeLowCharts.Chart483SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart483
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 77483 77515 :=
  @SpaceCensus.CensusTable.tile moveAndRange 77483 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 77515 77547 :=
  @SpaceCensus.CensusTable.tile moveAndRange 77515 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 77483 77547 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart483
