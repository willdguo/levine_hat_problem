import Levine.RankThreeLowCharts.Chart178SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart178
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 41715 41747 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41715 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 41747 41761 :=
  @SpaceCensus.CensusTable.tile moveAndRange 41747 14 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 41715 41761 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart178
