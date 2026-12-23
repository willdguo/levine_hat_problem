import Levine.RankThreeLowCharts.Chart483SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart483
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 77547 77579 :=
  @SpaceCensus.CensusTable.tile moveAndRange 77547 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 77579 77611 :=
  @SpaceCensus.CensusTable.tile moveAndRange 77579 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 77547 77611 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart483
