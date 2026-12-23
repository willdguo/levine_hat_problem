import Levine.RankThreeLowCharts.Chart766SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart766
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 94263 94295 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94263 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 94295 94327 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94295 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 94263 94327 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart766
