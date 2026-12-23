import Levine.RankThreeLowCharts.Chart414SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart414
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 67511 67543 :=
  @SpaceCensus.CensusTable.tile moveAndRange 67511 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 67543 67575 :=
  @SpaceCensus.CensusTable.tile moveAndRange 67543 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 67511 67575 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart414
