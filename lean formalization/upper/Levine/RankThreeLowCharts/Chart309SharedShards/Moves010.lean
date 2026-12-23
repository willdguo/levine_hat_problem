import Levine.RankThreeLowCharts.Chart309SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart309
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile10_0 : Holds moveAndRange 61277 61309 :=
  @SpaceCensus.CensusTable.tile moveAndRange 61277 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 61309 61341 :=
  @SpaceCensus.CensusTable.tile moveAndRange 61309 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 61277 61341 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

end Levine.RankThreeLowCharts.Chart309
