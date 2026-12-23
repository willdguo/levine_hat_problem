import Levine.RankThreeLowCharts.Chart625SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart625
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 87285 87317 :=
  @SpaceCensus.CensusTable.tile moveAndRange 87285 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 87317 87349 :=
  @SpaceCensus.CensusTable.tile moveAndRange 87317 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 87285 87349 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart625
