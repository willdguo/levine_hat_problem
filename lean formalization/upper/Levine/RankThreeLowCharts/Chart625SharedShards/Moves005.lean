import Levine.RankThreeLowCharts.Chart625SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart625
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 87541 87573 :=
  @SpaceCensus.CensusTable.tile moveAndRange 87541 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 87573 87595 :=
  @SpaceCensus.CensusTable.tile moveAndRange 87573 22 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 87541 87595 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart625
