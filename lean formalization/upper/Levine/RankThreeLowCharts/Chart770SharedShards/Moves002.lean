import Levine.RankThreeLowCharts.Chart770SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart770
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 94751 94783 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94751 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 94783 94815 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94783 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 94751 94815 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart770
