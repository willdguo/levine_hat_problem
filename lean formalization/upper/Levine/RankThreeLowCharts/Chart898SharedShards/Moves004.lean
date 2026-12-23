import Levine.RankThreeLowCharts.Chart898SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart898
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 101103 101135 :=
  @SpaceCensus.CensusTable.tile moveAndRange 101103 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 101135 101167 :=
  @SpaceCensus.CensusTable.tile moveAndRange 101135 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 101103 101167 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart898
