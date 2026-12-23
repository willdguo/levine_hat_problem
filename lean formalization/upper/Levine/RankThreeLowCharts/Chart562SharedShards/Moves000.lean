import Levine.RankThreeLowCharts.Chart562SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart562
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 84197 84229 :=
  @SpaceCensus.CensusTable.tile moveAndRange 84197 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 84229 84261 :=
  @SpaceCensus.CensusTable.tile moveAndRange 84229 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 84197 84261 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart562
