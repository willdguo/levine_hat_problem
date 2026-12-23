import Levine.RankThreeLowCharts.Chart30SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart30
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile10_0 : Holds moveAndRange 17966 17998 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17966 32 (by kernel_check_true)

private theorem tile10_1 : Holds moveAndRange 17998 18030 :=
  @SpaceCensus.CensusTable.tile moveAndRange 17998 32 (by kernel_check_true)

theorem movesRange10 : Holds moveAndRange 17966 18030 :=
  (SpaceCensus.CensusTable.join tile10_0 tile10_1)

end Levine.RankThreeLowCharts.Chart30
