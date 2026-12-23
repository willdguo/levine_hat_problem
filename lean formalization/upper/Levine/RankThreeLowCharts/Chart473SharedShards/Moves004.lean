import Levine.RankThreeLowCharts.Chart473SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart473
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 76380 76412 :=
  @SpaceCensus.CensusTable.tile moveAndRange 76380 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 76412 76444 :=
  @SpaceCensus.CensusTable.tile moveAndRange 76412 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 76380 76444 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart473
