import Levine.RankThreeLowCharts.Chart235SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart235
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile11_0 : Holds moveAndRange 47999 48031 :=
  @SpaceCensus.CensusTable.tile moveAndRange 47999 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 48031 48063 :=
  @SpaceCensus.CensusTable.tile moveAndRange 48031 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 47999 48063 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart235
