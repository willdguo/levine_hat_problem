import Levine.RankThreeLowCharts.Chart262SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart262
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile13_0 : Holds moveAndRange 53240 53272 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53240 32 (by kernel_check_true)

private theorem tile13_1 : Holds moveAndRange 53272 53304 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53272 32 (by kernel_check_true)

theorem movesRange13 : Holds moveAndRange 53240 53304 :=
  (SpaceCensus.CensusTable.join tile13_0 tile13_1)

end Levine.RankThreeLowCharts.Chart262
