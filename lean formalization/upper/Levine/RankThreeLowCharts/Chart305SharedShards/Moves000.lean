import Levine.RankThreeLowCharts.Chart305SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart305
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 59303 59335 :=
  @SpaceCensus.CensusTable.tile moveAndRange 59303 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 59335 59367 :=
  @SpaceCensus.CensusTable.tile moveAndRange 59335 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 59303 59367 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart305
