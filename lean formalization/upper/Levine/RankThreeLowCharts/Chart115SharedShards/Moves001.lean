import Levine.RankThreeLowCharts.Chart115SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart115
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 36501 36533 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36501 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 36533 36565 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36533 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 36501 36565 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart115
