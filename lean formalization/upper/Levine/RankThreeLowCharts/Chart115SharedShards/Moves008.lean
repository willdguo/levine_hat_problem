import Levine.RankThreeLowCharts.Chart115SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart115
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile8_0 : Holds moveAndRange 36949 36981 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36949 32 (by kernel_check_true)

private theorem tile8_1 : Holds moveAndRange 36981 37013 :=
  @SpaceCensus.CensusTable.tile moveAndRange 36981 32 (by kernel_check_true)

theorem movesRange8 : Holds moveAndRange 36949 37013 :=
  (SpaceCensus.CensusTable.join tile8_0 tile8_1)

end Levine.RankThreeLowCharts.Chart115
