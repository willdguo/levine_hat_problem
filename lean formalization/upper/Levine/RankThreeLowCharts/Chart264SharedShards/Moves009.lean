import Levine.RankThreeLowCharts.Chart264SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart264
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds moveAndRange 54788 54820 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54788 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 54820 54852 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54820 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 54788 54852 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

end Levine.RankThreeLowCharts.Chart264
