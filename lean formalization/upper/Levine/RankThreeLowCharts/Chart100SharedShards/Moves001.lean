import Levine.RankThreeLowCharts.Chart100SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart100
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 33698 33730 :=
  @SpaceCensus.CensusTable.tile moveAndRange 33698 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 33730 33762 :=
  @SpaceCensus.CensusTable.tile moveAndRange 33730 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 33698 33762 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart100
