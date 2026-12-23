import Levine.RankThreeLowCharts.Chart1298SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1298
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 112795 112827 :=
  @SpaceCensus.CensusTable.tile moveAndRange 112795 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 112827 112859 :=
  @SpaceCensus.CensusTable.tile moveAndRange 112827 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 112795 112859 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart1298
