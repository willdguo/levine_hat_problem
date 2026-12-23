import Levine.RankThreeLowCharts.Chart1026SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1026
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 104350 104382 :=
  @SpaceCensus.CensusTable.tile moveAndRange 104350 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 104382 104414 :=
  @SpaceCensus.CensusTable.tile moveAndRange 104382 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 104350 104414 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart1026
