import Levine.RankThreeLowCharts.Chart114SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart114
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile32_0 : Holds moveAndRange 36397 36429 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36397 32 (by kernel_check_true)

private theorem tile32_1 : Holds moveAndRange 36429 36437 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36429 8 (by kernel_check_true)

theorem movesRange32 : Holds moveAndRange 36397 36437 :=
  (SpaceCensus.CensusTable.join tile32_0 tile32_1)

end Levine.RankThreeLowCharts.Chart114
