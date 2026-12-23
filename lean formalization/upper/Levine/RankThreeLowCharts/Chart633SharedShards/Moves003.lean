import Levine.RankThreeLowCharts.Chart633SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart633
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile3_0 : Holds moveAndRange 88523 88555 :=
  @SpaceCensus.CensusTable.tile moveAndRange 88523 32 (by kernel_check_true)

private theorem tile3_1 : Holds moveAndRange 88555 88587 :=
  @SpaceCensus.CensusTable.tile moveAndRange 88555 32 (by kernel_check_true)

theorem movesRange3 : Holds moveAndRange 88523 88587 :=
  (SpaceCensus.CensusTable.join tile3_0 tile3_1)

end Levine.RankThreeLowCharts.Chart633
