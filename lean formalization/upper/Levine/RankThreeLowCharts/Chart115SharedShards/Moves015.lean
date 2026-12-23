import Levine.RankThreeLowCharts.Chart115SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart115
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile15_0 : Holds moveAndRange 37397 37429 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37397 32 (by kernel_check_true)

private theorem tile15_1 : Holds moveAndRange 37429 37461 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37429 32 (by kernel_check_true)

theorem movesRange15 : Holds moveAndRange 37397 37461 :=
  (SpaceCensus.CensusTable.join tile15_0 tile15_1)

end Levine.RankThreeLowCharts.Chart115
