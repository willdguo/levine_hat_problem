import Levine.RankThreeLowCharts.Chart575SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart575
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 85458 85490 :=
  @SpaceCensus.CensusTable.tile moveAndRange 85458 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 85490 85522 :=
  @SpaceCensus.CensusTable.tile moveAndRange 85490 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 85458 85522 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart575
