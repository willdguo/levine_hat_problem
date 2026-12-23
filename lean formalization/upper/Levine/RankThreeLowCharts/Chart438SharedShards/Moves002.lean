import Levine.RankThreeLowCharts.Chart438SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart438
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 71814 71846 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71814 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 71846 71878 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71846 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 71814 71878 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart438
