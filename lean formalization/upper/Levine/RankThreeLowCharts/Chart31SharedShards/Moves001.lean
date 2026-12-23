import Levine.RankThreeLowCharts.Chart31SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart31
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 18272 18304 :=
  @SpaceCensus.CensusTable.tile moveAndRange 18272 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 18304 18336 :=
  @SpaceCensus.CensusTable.tile moveAndRange 18304 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 18272 18336 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart31
