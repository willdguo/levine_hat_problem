import Levine.RankThreeLowCharts.Chart14SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart14
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds moveAndRange 13444 13476 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13444 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 13476 13508 :=
  @SpaceCensus.CensusTable.tile moveAndRange 13476 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 13444 13508 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart14
