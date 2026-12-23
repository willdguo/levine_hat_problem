import Levine.RankThreeLowCharts.Chart986SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart986
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile2_0 : Holds moveAndRange 103044 103076 :=
  @SpaceCensus.CensusTable.tile moveAndRange 103044 32 (by kernel_check_true)

private theorem tile2_1 : Holds moveAndRange 103076 103108 :=
  @SpaceCensus.CensusTable.tile moveAndRange 103076 32 (by kernel_check_true)

theorem movesRange2 : Holds moveAndRange 103044 103108 :=
  (SpaceCensus.CensusTable.join tile2_0 tile2_1)

end Levine.RankThreeLowCharts.Chart986
