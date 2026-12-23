import Levine.RankThreeLowCharts.Chart473SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart473
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile0_0 : Holds moveAndRange 76124 76156 :=
  @SpaceCensus.CensusTable.tile moveAndRange 76124 32 (by kernel_check_true)

private theorem tile0_1 : Holds moveAndRange 76156 76188 :=
  @SpaceCensus.CensusTable.tile moveAndRange 76156 32 (by kernel_check_true)

theorem movesRange0 : Holds moveAndRange 76124 76188 :=
  (SpaceCensus.CensusTable.join tile0_0 tile0_1)

end Levine.RankThreeLowCharts.Chart473
