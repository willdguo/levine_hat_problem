import Levine.RankThreeLowCharts.Chart850SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart850
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 99123 99155 :=
  @SpaceCensus.CensusTable.tile moveAndRange 99123 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 99155 99187 :=
  @SpaceCensus.CensusTable.tile moveAndRange 99155 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 99123 99187 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart850
