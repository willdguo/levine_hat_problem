import Levine.RankThreeLowCharts.Chart20SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart20
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 14154 14186 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14154 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 14186 14218 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14186 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 14154 14218 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart20
