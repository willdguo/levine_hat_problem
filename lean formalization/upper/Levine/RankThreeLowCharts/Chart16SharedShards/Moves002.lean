import Levine.RankThreeLowCharts.Chart16SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart16
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 13720 13752 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13720 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 13752 13784 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13752 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 13720 13784 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart16
