import Levine.RankThreeLowCharts.Chart1036SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1036
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 105631 105663 :=
  @SpaceCensus.CensusTable.tile moveAndRange 105631 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 105663 105695 :=
  @SpaceCensus.CensusTable.tile moveAndRange 105663 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 105631 105695 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart1036
