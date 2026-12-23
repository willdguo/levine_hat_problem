import Levine.RankThreeLowCharts.Chart31SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart31
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds moveAndRange 18784 18816 :=
  @SpaceCensus.CensusTable.tile moveAndRange 18784 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 18816 18819 :=
  @SpaceCensus.CensusTable.tile moveAndRange 18816 3 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 18784 18819 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

end Levine.RankThreeLowCharts.Chart31
