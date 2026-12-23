import Levine.RankThreeLowCharts.Chart898SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart898
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 100847 100879 :=
  @SpaceCensus.CensusTable.tile moveAndRange 100847 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 100879 100911 :=
  @SpaceCensus.CensusTable.tile moveAndRange 100879 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 100847 100911 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart898
