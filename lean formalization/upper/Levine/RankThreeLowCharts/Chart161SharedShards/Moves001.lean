import Levine.RankThreeLowCharts.Chart161SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart161
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 40290 40322 :=
  @SpaceCensus.CensusTable.tile moveAndRange 40290 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 40322 40354 :=
  @SpaceCensus.CensusTable.tile moveAndRange 40322 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 40290 40354 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart161
