import Levine.RankThreeLowCharts.Chart309SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart309
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 60765 60797 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60765 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 60797 60829 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60797 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 60765 60829 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart309
