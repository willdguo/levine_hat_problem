import Levine.RankThreeLowCharts.Chart20SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart20
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds moveAndRange 14410 14442 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14410 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 14442 14474 :=
  @SpaceCensus.CensusTable.tile moveAndRange 14442 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 14410 14474 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart20
