import Levine.RankThreeLowCharts.Chart1036SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1036
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile6_0 : Holds moveAndRange 105951 105983 :=
  @SpaceCensus.CensusTable.tile moveAndRange 105951 32 (by kernel_check_true)

private theorem tile6_1 : Holds moveAndRange 105983 106015 :=
  @SpaceCensus.CensusTable.tile moveAndRange 105983 32 (by kernel_check_true)

theorem movesRange6 : Holds moveAndRange 105951 106015 :=
  (SpaceCensus.CensusTable.join tile6_0 tile6_1)

end Levine.RankThreeLowCharts.Chart1036
