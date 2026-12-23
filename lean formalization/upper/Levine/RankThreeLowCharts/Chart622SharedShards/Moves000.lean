import Levine.RankThreeLowCharts.Chart622SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart622
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 86463 86495 :=
  @SpaceCensus.CensusTable.tile moveAndRange 86463 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 86495 86527 :=
  @SpaceCensus.CensusTable.tile moveAndRange 86495 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 86463 86527 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart622
