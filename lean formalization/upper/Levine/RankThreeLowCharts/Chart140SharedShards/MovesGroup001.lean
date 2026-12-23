import Levine.RankThreeLowCharts.Chart140SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart140
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 39334 39366 :=
  @SpaceCensus.CensusTable.tile moveAndRange 39334 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 39366 39398 :=
  @SpaceCensus.CensusTable.tile moveAndRange 39366 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 39334 39398 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

private theorem tile5_0 : Holds moveAndRange 39398 39411 :=
  @SpaceCensus.CensusTable.tile moveAndRange 39398 13 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 39398 39411 :=
  tile5_0

end Levine.RankThreeLowCharts.Chart140
