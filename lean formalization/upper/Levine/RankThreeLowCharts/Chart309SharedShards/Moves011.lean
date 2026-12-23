import Levine.RankThreeLowCharts.Chart309SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart309
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile11_0 : Holds moveAndRange 61341 61373 :=
  @SpaceCensus.CensusTable.tile moveAndRange 61341 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 61373 61399 :=
  @SpaceCensus.CensusTable.tile moveAndRange 61373 26 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 61341 61399 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart309
