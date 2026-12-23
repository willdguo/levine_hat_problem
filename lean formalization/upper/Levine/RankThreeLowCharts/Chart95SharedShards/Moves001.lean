import Levine.RankThreeLowCharts.Chart95SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart95
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 32335 32367 :=
  @SpaceCensus.CensusTable.tile moveAndRange 32335 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 32367 32399 :=
  @SpaceCensus.CensusTable.tile moveAndRange 32367 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 32335 32399 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart95
