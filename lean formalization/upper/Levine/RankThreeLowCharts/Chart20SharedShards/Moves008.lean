import Levine.RankThreeLowCharts.Chart20SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart20
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 14474 14506 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14474 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 14506 14538 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14506 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 14474 14538 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart20
