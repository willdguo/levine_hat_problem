import Levine.RankThreeLowCharts.Chart500SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart500
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 79422 79454 :=
  @SpaceCensus.CensusTable.tile moveAndRange 79422 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 79454 79486 :=
  @SpaceCensus.CensusTable.tile moveAndRange 79454 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 79422 79486 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart500
