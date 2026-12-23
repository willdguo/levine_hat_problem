import Levine.RankThreeLowCharts.Chart14SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart14
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 12996 13028 :=
  @SpaceCensus.CensusTable.tile moveAndRange 12996 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 13028 13060 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13028 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 12996 13060 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart14
