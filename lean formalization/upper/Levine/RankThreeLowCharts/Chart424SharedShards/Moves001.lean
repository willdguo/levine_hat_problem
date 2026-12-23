import Levine.RankThreeLowCharts.Chart424SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart424
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 67667 67699 :=
  @SpaceCensus.CensusTable.tile moveAndRange 67667 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 67699 67731 :=
  @SpaceCensus.CensusTable.tile moveAndRange 67699 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 67667 67731 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart424
