import Levine.RankThreeLowCharts.Chart369SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart369
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 63446 63478 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63446 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 63478 63510 :=
  @SpaceCensus.CensusTable.tile moveAndRange 63478 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 63446 63510 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart369
