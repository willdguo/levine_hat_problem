import Levine.RankThreeLowCharts.Chart766SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart766
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 94455 94487 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94455 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 94487 94519 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94487 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 94455 94519 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart766
