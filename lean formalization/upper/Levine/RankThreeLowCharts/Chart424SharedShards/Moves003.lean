import Levine.RankThreeLowCharts.Chart424SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart424
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 67795 67827 :=
  @SpaceCensus.CensusTable.tile moveAndRange 67795 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 67827 67859 :=
  @SpaceCensus.CensusTable.tile moveAndRange 67827 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 67795 67859 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart424
