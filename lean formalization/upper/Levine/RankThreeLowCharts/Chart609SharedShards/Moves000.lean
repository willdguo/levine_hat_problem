import Levine.RankThreeLowCharts.Chart609SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart609
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 86226 86258 :=
  @SpaceCensus.CensusTable.tile moveAndRange 86226 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 86258 86290 :=
  @SpaceCensus.CensusTable.tile moveAndRange 86258 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 86226 86290 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart609
