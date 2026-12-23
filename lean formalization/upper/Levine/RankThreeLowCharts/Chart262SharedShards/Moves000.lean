import Levine.RankThreeLowCharts.Chart262SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart262
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 52408 52440 :=
  @SpaceCensus.CensusTable.tile moveAndRange 52408 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 52440 52472 :=
  @SpaceCensus.CensusTable.tile moveAndRange 52440 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 52408 52472 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart262
