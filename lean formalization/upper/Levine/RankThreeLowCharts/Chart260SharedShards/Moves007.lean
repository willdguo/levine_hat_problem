import Levine.RankThreeLowCharts.Chart260SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart260
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds moveAndRange 51776 51808 :=
  @SpaceCensus.CensusTable.tile moveAndRange 51776 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 51808 51840 :=
  @SpaceCensus.CensusTable.tile moveAndRange 51808 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 51776 51840 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart260
