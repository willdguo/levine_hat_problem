import Levine.RankThreeLowCharts.Chart1036SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1036
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile9_0 : Holds moveAndRange 106143 106175 :=
  @SpaceCensus.CensusTable.tile moveAndRange 106143 32 (by kernel_check_true)

private theorem tile9_1 : Holds moveAndRange 106175 106207 :=
  @SpaceCensus.CensusTable.tile moveAndRange 106175 32 (by kernel_check_true)

theorem movesRange9 : Holds moveAndRange 106143 106207 :=
  (SpaceCensus.CensusTable.join tile9_0 tile9_1)

end Levine.RankThreeLowCharts.Chart1036
