import Levine.RankThreeLowCharts.Chart1036SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1036
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 106079 106111 :=
  @SpaceCensus.CensusTable.tile moveAndRange 106079 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 106111 106143 :=
  @SpaceCensus.CensusTable.tile moveAndRange 106111 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 106079 106143 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart1036
