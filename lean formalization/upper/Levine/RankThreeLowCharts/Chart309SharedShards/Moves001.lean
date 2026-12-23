import Levine.RankThreeLowCharts.Chart309SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart309
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 60701 60733 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60701 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 60733 60765 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60733 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 60701 60765 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart309
