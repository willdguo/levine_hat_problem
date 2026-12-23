import Levine.RankThreeLowCharts.Chart414SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart414
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 67447 67479 :=
  @SpaceCensus.CensusTable.tile moveAndRange 67447 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 67479 67511 :=
  @SpaceCensus.CensusTable.tile moveAndRange 67479 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 67447 67511 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart414
