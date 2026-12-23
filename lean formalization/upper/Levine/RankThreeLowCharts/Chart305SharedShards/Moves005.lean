import Levine.RankThreeLowCharts.Chart305SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart305
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile5_0 : Holds moveAndRange 59623 59655 :=
  @SpaceCensus.CensusTable.tile moveAndRange 59623 32 (by kernel_check_true)

private theorem tile5_1 : Holds moveAndRange 59655 59687 :=
  @SpaceCensus.CensusTable.tile moveAndRange 59655 32 (by kernel_check_true)

theorem movesRange5 : Holds moveAndRange 59623 59687 :=
  (SpaceCensus.CensusTable.join tile5_0 tile5_1)

end Levine.RankThreeLowCharts.Chart305
