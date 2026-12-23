import Levine.RankThreeLowCharts.Chart263SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart263
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile11_0 : Holds moveAndRange 54134 54166 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54134 32 (by kernel_check_true)

private theorem tile11_1 : Holds moveAndRange 54166 54198 :=
  @SpaceCensus.CensusTable.tile moveAndRange 54166 32 (by kernel_check_true)

theorem movesRange11 : Holds moveAndRange 54134 54198 :=
  (SpaceCensus.CensusTable.join tile11_0 tile11_1)

end Levine.RankThreeLowCharts.Chart263
