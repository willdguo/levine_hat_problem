import Levine.RankThreeLowCharts.Chart20SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart20
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 14218 14250 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14218 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 14250 14282 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14250 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 14218 14282 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart20
