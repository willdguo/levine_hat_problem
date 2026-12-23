import Levine.RankThreeLowCharts.Chart262SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart262
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 52472 52504 :=
  @SpaceCensus.CensusTable.tile moveAndRange 52472 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 52504 52536 :=
  @SpaceCensus.CensusTable.tile moveAndRange 52504 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 52472 52536 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart262
