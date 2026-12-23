import Levine.RankThreeLowCharts.Chart434SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart434
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 69090 69122 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69090 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 69122 69154 :=
  @SpaceCensus.CensusTable.tile moveAndRange 69122 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 69090 69154 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart434
