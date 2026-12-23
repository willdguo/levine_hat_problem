import Levine.RankThreeLowCharts.Chart358SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart358
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 62388 62420 :=
  @SpaceCensus.CensusTable.tile moveAndRange 62388 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 62420 62452 :=
  @SpaceCensus.CensusTable.tile moveAndRange 62420 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 62388 62452 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart358
