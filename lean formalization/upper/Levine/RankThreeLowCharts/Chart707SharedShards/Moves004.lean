import Levine.RankThreeLowCharts.Chart707SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart707
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 91792 91824 :=
  @SpaceCensus.CensusTable.tile moveAndRange 91792 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 91824 91856 :=
  @SpaceCensus.CensusTable.tile moveAndRange 91824 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 91792 91856 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart707
