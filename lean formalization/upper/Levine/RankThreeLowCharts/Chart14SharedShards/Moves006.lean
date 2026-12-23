import Levine.RankThreeLowCharts.Chart14SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart14
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 13380 13412 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13380 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 13412 13444 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13412 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 13380 13444 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart14
