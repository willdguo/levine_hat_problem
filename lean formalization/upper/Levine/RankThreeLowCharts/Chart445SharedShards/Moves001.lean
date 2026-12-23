import Levine.RankThreeLowCharts.Chart445SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart445
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 73043 73075 :=
  @SpaceCensus.CensusTable.tile moveAndRange 73043 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 73075 73107 :=
  @SpaceCensus.CensusTable.tile moveAndRange 73075 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 73043 73107 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart445
