import Levine.RankThreeLowCharts.Chart260SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart260
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 51712 51744 :=
  @SpaceCensus.CensusTable.tile moveAndRange 51712 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 51744 51776 :=
  @SpaceCensus.CensusTable.tile moveAndRange 51744 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 51712 51776 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart260
