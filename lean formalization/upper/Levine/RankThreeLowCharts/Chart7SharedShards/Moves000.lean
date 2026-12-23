import Levine.RankThreeLowCharts.Chart7SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart7
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 11250 11282 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11250 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 11282 11314 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11282 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 11250 11314 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart7
