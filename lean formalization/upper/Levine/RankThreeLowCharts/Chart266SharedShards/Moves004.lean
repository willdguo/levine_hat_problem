import Levine.RankThreeLowCharts.Chart266SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart266
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile4_0 : Holds moveAndRange 55975 56007 :=
  @SpaceCensus.CensusTable.tile moveAndRange 55975 32 (by kernel_check_true)

private theorem tile4_1 : Holds moveAndRange 56007 56039 :=
  @SpaceCensus.CensusTable.tile moveAndRange 56007 32 (by kernel_check_true)

theorem movesRange4 : Holds moveAndRange 55975 56039 :=
  (SpaceCensus.CensusTable.join tile4_0 tile4_1)

end Levine.RankThreeLowCharts.Chart266
