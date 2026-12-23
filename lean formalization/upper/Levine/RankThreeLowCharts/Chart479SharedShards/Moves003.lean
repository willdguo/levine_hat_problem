import Levine.RankThreeLowCharts.Chart479SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart479
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 77009 77041 :=
  @SpaceCensus.CensusTable.tile moveAndRange 77009 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 77041 77073 :=
  @SpaceCensus.CensusTable.tile moveAndRange 77041 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 77009 77073 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart479
