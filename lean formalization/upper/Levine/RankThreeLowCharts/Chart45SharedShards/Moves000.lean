import Levine.RankThreeLowCharts.Chart45SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart45
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 19812 19844 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19812 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 19844 19876 :=
  @SpaceCensus.CensusTable.tile moveAndRange 19844 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 19812 19876 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart45
