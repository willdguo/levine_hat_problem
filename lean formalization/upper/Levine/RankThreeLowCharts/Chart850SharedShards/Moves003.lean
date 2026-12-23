import Levine.RankThreeLowCharts.Chart850SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart850
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 99187 99219 :=
  @SpaceCensus.CensusTable.tile moveAndRange 99187 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 99219 99251 :=
  @SpaceCensus.CensusTable.tile moveAndRange 99219 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 99187 99251 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart850
