import Levine.RankThreeLowCharts.Chart438SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart438
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 71750 71782 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71750 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 71782 71814 :=
  @SpaceCensus.CensusTable.tile moveAndRange 71782 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 71750 71814 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart438
