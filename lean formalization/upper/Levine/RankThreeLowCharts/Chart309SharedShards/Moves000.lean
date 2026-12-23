import Levine.RankThreeLowCharts.Chart309SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart309
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 60637 60669 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60637 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 60669 60701 :=
  @SpaceCensus.CensusTable.tile moveAndRange 60669 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 60637 60701 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart309
