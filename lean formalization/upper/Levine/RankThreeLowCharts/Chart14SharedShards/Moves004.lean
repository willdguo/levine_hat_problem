import Levine.RankThreeLowCharts.Chart14SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart14
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 13252 13284 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13252 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 13284 13316 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13284 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 13252 13316 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart14
