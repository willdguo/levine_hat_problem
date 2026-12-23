import Levine.RankThreeLowCharts.Chart241SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart241
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 48770 48802 :=
  @SpaceCensus.CensusTable.tile moveAndRange 48770 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 48802 48834 :=
  @SpaceCensus.CensusTable.tile moveAndRange 48802 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 48770 48834 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart241
