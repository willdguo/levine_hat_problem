import Levine.RankThreeLowCharts.Chart1036SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1036
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 105887 105919 :=
  @SpaceCensus.CensusTable.tile moveAndRange 105887 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 105919 105951 :=
  @SpaceCensus.CensusTable.tile moveAndRange 105919 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 105887 105951 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart1036
