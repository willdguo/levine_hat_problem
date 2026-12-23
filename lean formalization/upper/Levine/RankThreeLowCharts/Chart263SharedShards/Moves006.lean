import Levine.RankThreeLowCharts.Chart263SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart263
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 53814 53846 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53814 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 53846 53878 :=
  @SpaceCensus.CensusTable.tile moveAndRange 53846 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 53814 53878 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart263
