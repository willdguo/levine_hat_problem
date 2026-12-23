import Levine.RankThreeLowCharts.Chart115SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart115
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile12_0 : Holds moveAndRange 37205 37237 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37205 32 (by kernel_check_true)

private theorem tile12_1 : Holds moveAndRange 37237 37269 :=
  @SpaceCensus.CensusTable.tile moveAndRange 37237 32 (by kernel_check_true)

theorem movesRange12 : Holds moveAndRange 37205 37269 :=
  (SpaceCensus.CensusTable.join tile12_0 tile12_1)

end Levine.RankThreeLowCharts.Chart115
