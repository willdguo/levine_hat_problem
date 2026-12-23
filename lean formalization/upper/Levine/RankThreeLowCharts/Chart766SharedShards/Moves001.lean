import Levine.RankThreeLowCharts.Chart766SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart766
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 94327 94359 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94327 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 94359 94391 :=
  @SpaceCensus.CensusTable.tile moveAndRange 94359 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 94327 94391 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart766
