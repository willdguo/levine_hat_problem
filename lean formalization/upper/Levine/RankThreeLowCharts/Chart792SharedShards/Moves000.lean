import Levine.RankThreeLowCharts.Chart792SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart792
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 96873 96905 :=
  @SpaceCensus.CensusTable.tile moveAndRange 96873 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 96905 96937 :=
  @SpaceCensus.CensusTable.tile moveAndRange 96905 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 96873 96937 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart792
