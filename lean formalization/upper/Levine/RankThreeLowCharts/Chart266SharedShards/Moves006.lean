import Levine.RankThreeLowCharts.Chart266SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart266
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 56103 56135 :=
  @SpaceCensus.CensusTable.tile moveAndRange 56103 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 56135 56167 :=
  @SpaceCensus.CensusTable.tile moveAndRange 56135 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 56103 56167 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart266
