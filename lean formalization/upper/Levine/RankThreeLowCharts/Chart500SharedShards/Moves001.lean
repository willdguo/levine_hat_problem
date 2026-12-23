import Levine.RankThreeLowCharts.Chart500SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart500
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 79230 79262 :=
  @SpaceCensus.CensusTable.tile moveAndRange 79230 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 79262 79294 :=
  @SpaceCensus.CensusTable.tile moveAndRange 79262 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 79230 79294 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart500
