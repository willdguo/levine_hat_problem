import Levine.RankThreeLowCharts.Chart115SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart115
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 36437 36469 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36437 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 36469 36501 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36469 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 36437 36501 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart115
