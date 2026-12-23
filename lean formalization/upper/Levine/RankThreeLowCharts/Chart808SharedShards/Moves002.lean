import Levine.RankThreeLowCharts.Chart808SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart808
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 97760 97792 :=
  @SpaceCensus.CensusTable.tile moveAndRange 97760 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 97792 97824 :=
  @SpaceCensus.CensusTable.tile moveAndRange 97792 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 97760 97824 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart808
