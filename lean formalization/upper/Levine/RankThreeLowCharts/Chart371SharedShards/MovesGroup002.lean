import Levine.RankThreeLowCharts.Chart371SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart371
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 64333 64365 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64333 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 64365 64367 :=
  @SpaceCensus.CensusTable.tile moveAndRange 64365 2 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 64333 64367 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart371
