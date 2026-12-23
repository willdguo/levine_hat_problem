import Levine.RankThreeLowCharts.Chart264SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart264
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile11_0 : Holds moveAndRange 54916 54948 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54916 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 54948 54980 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54948 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 54916 54980 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart264
