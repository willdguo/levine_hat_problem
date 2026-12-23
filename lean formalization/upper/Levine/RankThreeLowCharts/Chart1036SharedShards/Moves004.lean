import Levine.RankThreeLowCharts.Chart1036SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1036
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 105823 105855 :=
  @SpaceCensus.CensusTable.tile moveAndRange 105823 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 105855 105887 :=
  @SpaceCensus.CensusTable.tile moveAndRange 105855 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 105823 105887 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart1036
