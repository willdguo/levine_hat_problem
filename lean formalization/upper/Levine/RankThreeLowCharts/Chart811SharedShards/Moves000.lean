import Levine.RankThreeLowCharts.Chart811SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart811
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 97918 97950 :=
  @SpaceCensus.CensusTable.tile moveAndRange 97918 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 97950 97982 :=
  @SpaceCensus.CensusTable.tile moveAndRange 97950 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 97918 97982 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart811
