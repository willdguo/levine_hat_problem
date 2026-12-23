import Levine.RankThreeLowCharts.Chart707SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart707
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 91856 91888 :=
  @SpaceCensus.CensusTable.tile moveAndRange 91856 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 91888 91914 :=
  @SpaceCensus.CensusTable.tile moveAndRange 91888 26 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 91856 91914 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart707
