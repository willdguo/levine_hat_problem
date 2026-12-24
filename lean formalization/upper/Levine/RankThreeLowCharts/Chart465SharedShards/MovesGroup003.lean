import Levine.RankThreeLowCharts.Chart465SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart465
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 75061 75093 :=
  @SpaceCensus.CensusTable.tile moveAndRange 75061 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 75093 75117 :=
  @SpaceCensus.CensusTable.tile moveAndRange 75093 24 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 75061 75117 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

end Levine.RankThreeLowCharts.Chart465
