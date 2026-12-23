import Levine.RankThreeLowCharts.Chart631SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart631
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 88277 88309 :=
  @SpaceCensus.CensusTable.tile moveAndRange 88277 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 88309 88331 :=
  @SpaceCensus.CensusTable.tile moveAndRange 88309 22 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 88277 88331 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart631
