import Levine.RankThreeLowCharts.Chart857SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart857
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 99531 99563 :=
  @SpaceCensus.CensusTable.tile moveAndRange 99531 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 99563 99595 :=
  @SpaceCensus.CensusTable.tile moveAndRange 99563 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 99531 99595 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart857
