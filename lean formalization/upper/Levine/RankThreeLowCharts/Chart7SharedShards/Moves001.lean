import Levine.RankThreeLowCharts.Chart7SharedShards.Input

namespace Levine.RankThreeLowCharts.Chart7
open RankThreeLowData
open SpaceCensus.CensusTable
set_option maxRecDepth 65536
set_option maxHeartbeats 0
set_option exponentiation.threshold 65536
set_option Elab.async false

private theorem tile1_0 : Holds moveAndRange 11314 11346 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11314 32 (by kernel_check_true)

private theorem tile1_1 : Holds moveAndRange 11346 11378 :=
  @SpaceCensus.CensusTable.tile moveAndRange 11346 32 (by kernel_check_true)

theorem movesRange1 : Holds moveAndRange 11314 11378 :=
  (SpaceCensus.CensusTable.join tile1_0 tile1_1)

end Levine.RankThreeLowCharts.Chart7
