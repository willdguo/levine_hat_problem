import Levine.RankThreeLowCharts.Chart100SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart100
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 33762 33794 :=
  @SpaceCensus.CensusTable.tile moveAndRange 33762 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 33794 33826 :=
  @SpaceCensus.CensusTable.tile moveAndRange 33794 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 33762 33826 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart100
