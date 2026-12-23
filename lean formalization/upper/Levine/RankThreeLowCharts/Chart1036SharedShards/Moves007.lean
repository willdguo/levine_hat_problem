import Levine.RankThreeLowCharts.Chart1036SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart1036
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile7_0 : Holds moveAndRange 106015 106047 :=
  @SpaceCensus.CensusTable.tile moveAndRange 106015 32 (by kernel_check_true)

private theorem tile7_1 : Holds moveAndRange 106047 106079 :=
  @SpaceCensus.CensusTable.tile moveAndRange 106047 32 (by kernel_check_true)

theorem movesRange7 : Holds moveAndRange 106015 106079 :=
  (SpaceCensus.CensusTable.join tile7_0 tile7_1)

end Levine.RankThreeLowCharts.Chart1036
