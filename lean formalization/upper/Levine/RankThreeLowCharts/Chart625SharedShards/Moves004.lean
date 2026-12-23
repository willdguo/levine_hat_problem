import Levine.RankThreeLowCharts.Chart625SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart625
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 87477 87509 :=
  @SpaceCensus.CensusTable.tile moveAndRange 87477 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 87509 87541 :=
  @SpaceCensus.CensusTable.tile moveAndRange 87509 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 87477 87541 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart625
