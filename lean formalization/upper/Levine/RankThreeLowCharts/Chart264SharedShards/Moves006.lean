import Levine.RankThreeLowCharts.Chart264SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart264
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 54596 54628 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54596 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 54628 54660 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54628 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 54596 54660 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart264
