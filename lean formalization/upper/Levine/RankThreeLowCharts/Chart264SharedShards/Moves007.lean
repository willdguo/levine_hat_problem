import Levine.RankThreeLowCharts.Chart264SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart264
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds moveAndRange 54660 54692 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54660 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 54692 54724 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54692 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 54660 54724 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart264
