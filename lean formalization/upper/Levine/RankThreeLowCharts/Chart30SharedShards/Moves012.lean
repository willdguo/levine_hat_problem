import Levine.RankThreeLowCharts.Chart30SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart30
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 18094 18126 :=
  @SpaceCensus.CensusTable.tile moveAndRange 18094 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 18126 18158 :=
  @SpaceCensus.CensusTable.tile moveAndRange 18126 32 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 18094 18158 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

end Levine.RankThreeLowCharts.Chart30
