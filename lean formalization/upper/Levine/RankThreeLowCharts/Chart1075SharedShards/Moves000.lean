import Levine.RankThreeLowCharts.Chart1075SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1075
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 108335 108367 :=
  @SpaceCensus.CensusTable.tile moveAndRange 108335 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 108367 108399 :=
  @SpaceCensus.CensusTable.tile moveAndRange 108367 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 108335 108399 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart1075
