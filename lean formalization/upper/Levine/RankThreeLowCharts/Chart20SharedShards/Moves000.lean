import Levine.RankThreeLowCharts.Chart20SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart20
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 13962 13994 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13962 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 13994 14026 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13994 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 13962 14026 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart20
