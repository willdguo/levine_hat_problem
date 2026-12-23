import Levine.RankThreeLowCharts.Chart1026SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1026
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 104734 104766 :=
  @SpaceCensus.CensusTable.tile moveAndRange 104734 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 104766 104770 :=
  @SpaceCensus.CensusTable.tile moveAndRange 104766 4 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 104734 104770 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart1026
