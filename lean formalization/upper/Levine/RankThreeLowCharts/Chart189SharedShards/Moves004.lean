import Levine.RankThreeLowCharts.Chart189SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart189
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 43434 43466 :=
  @SpaceCensus.CensusTable.tile moveAndRange 43434 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 43466 43498 :=
  @SpaceCensus.CensusTable.tile moveAndRange 43466 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 43434 43498 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart189
