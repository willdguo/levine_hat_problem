import Levine.RankThreeLowCharts.Chart478SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart478
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 76771 76803 :=
  @SpaceCensus.CensusTable.tile moveAndRange 76771 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 76803 76817 :=
  @SpaceCensus.CensusTable.tile moveAndRange 76803 14 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 76771 76817 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart478
