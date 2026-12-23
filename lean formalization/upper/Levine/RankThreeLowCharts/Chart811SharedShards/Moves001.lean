import Levine.RankThreeLowCharts.Chart811SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart811
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 97982 98014 :=
  @SpaceCensus.CensusTable.tile moveAndRange 97982 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 98014 98046 :=
  @SpaceCensus.CensusTable.tile moveAndRange 98014 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 97982 98046 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart811
